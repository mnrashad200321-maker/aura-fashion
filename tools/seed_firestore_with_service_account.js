const crypto = require('crypto');
const fs = require('fs');
const https = require('https');
const path = require('path');

const root = path.resolve(__dirname, '..');
const serviceAccountPath = path.join(
  root,
  'aura-fashion1-firebase-adminsdk-fbsvc-01083cf36d.json',
);
const shopDataPath = path.join(root, 'lib', 'screen', 'shop_data.dart');
const firestoreRulesPath = path.join(root, 'firestore.rules');

function base64Url(input) {
  return Buffer.from(input)
    .toString('base64')
    .replace(/\+/g, '-')
    .replace(/\//g, '_')
    .replace(/=+$/g, '');
}

function requestJson(url, options, body) {
  return new Promise((resolve, reject) => {
    const req = https.request(url, options, (res) => {
      let data = '';
      res.on('data', (chunk) => {
        data += chunk;
      });
      res.on('end', () => {
        let parsed;
        try {
          parsed = data ? JSON.parse(data) : {};
        } catch (error) {
          reject(new Error(`Invalid JSON response: ${data}`));
          return;
        }

        if (res.statusCode < 200 || res.statusCode >= 300) {
          reject(
            new Error(
              `HTTP ${res.statusCode}: ${JSON.stringify(parsed, null, 2)}`,
            ),
          );
          return;
        }

        resolve(parsed);
      });
    });

    req.on('error', reject);
    if (body) req.write(body);
    req.end();
  });
}

async function getAccessToken(serviceAccount) {
  const now = Math.floor(Date.now() / 1000);
  const header = { alg: 'RS256', typ: 'JWT' };
  const claim = {
    iss: serviceAccount.client_email,
    scope:
      'https://www.googleapis.com/auth/datastore https://www.googleapis.com/auth/cloud-platform https://www.googleapis.com/auth/firebase',
    aud: 'https://oauth2.googleapis.com/token',
    exp: now + 3600,
    iat: now,
  };

  const unsigned = `${base64Url(JSON.stringify(header))}.${base64Url(
    JSON.stringify(claim),
  )}`;
  const signature = crypto
    .createSign('RSA-SHA256')
    .update(unsigned)
    .sign(serviceAccount.private_key);
  const assertion = `${unsigned}.${base64Url(signature)}`;

  const body = new URLSearchParams({
    grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
    assertion,
  }).toString();

  const response = await requestJson(
    'https://oauth2.googleapis.com/token',
    {
      method: 'POST',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Content-Length': Buffer.byteLength(body),
      },
    },
    body,
  );

  return response.access_token;
}

function extractValue(block, key) {
  const match = block.match(new RegExp(`${key}:\\s*(?:'([^']*)'|([0-9.]+))`));
  return match ? match[1] ?? match[2] : '';
}

function parseProducts() {
  const source = fs.readFileSync(shopDataPath, 'utf8');
  const productBlocks = source.match(/Product\([\s\S]*?\n  \),/g) || [];

  return productBlocks.map((block) => ({
    id: Number(extractValue(block, 'id')),
    name: extractValue(block, 'name'),
    category: extractValue(block, 'category'),
    price: Number(extractValue(block, 'price')),
    rating: Number(extractValue(block, 'rating')),
    image: extractValue(block, 'image'),
    description: extractValue(block, 'description'),
  }));
}

function firestoreValue(value) {
  if (typeof value === 'number') {
    return Number.isInteger(value)
      ? { integerValue: value }
      : { doubleValue: value };
  }
  return { stringValue: String(value) };
}

async function batchWriteProducts(projectId, accessToken, products) {
  const writes = products.map((product) => ({
    update: {
      name: `projects/${projectId}/databases/(default)/documents/products/${product.id}`,
      fields: {
        id: firestoreValue(product.id),
        name: firestoreValue(product.name),
        category: firestoreValue(product.category),
        price: firestoreValue(product.price),
        rating: firestoreValue(product.rating),
        image: firestoreValue(product.image),
        description: firestoreValue(product.description),
        updatedBy: firestoreValue('service-account-seed'),
        updatedAt: { timestampValue: new Date().toISOString() },
      },
    },
  }));

  const body = JSON.stringify({ writes });
  await requestJson(
    `https://firestore.googleapis.com/v1/projects/${projectId}/databases/(default)/documents:batchWrite`,
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${accessToken}`,
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(body),
      },
    },
    body,
  );
}

async function deployFirestoreRules(projectId, accessToken) {
  const rules = fs.readFileSync(firestoreRulesPath, 'utf8');
  const createRulesetBody = JSON.stringify({
    source: {
      files: [
        {
          name: 'firestore.rules',
          fingerprint: '',
          content: rules,
        },
      ],
    },
  });

  const ruleset = await requestJson(
    `https://firebaserules.googleapis.com/v1/projects/${projectId}/rulesets`,
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${accessToken}`,
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(createRulesetBody),
      },
    },
    createRulesetBody,
  );

  const release = {
    name: `projects/${projectId}/releases/cloud.firestore`,
    rulesetName: ruleset.name,
  };
  const releaseBody = JSON.stringify({
    release,
    updateMask: 'rulesetName',
  });
  const createReleaseBody = JSON.stringify(release);

  try {
    await requestJson(
      `https://firebaserules.googleapis.com/v1/projects/${projectId}/releases/cloud.firestore`,
      {
        method: 'PATCH',
        headers: {
          Authorization: `Bearer ${accessToken}`,
          'Content-Type': 'application/json',
          'Content-Length': Buffer.byteLength(releaseBody),
        },
      },
      releaseBody,
    );
  } catch (error) {
    if (!error.message.includes('HTTP 404')) throw error;

    await requestJson(
      `https://firebaserules.googleapis.com/v1/projects/${projectId}/releases`,
      {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${accessToken}`,
          'Content-Type': 'application/json',
          'Content-Length': Buffer.byteLength(createReleaseBody),
        },
      },
      createReleaseBody,
    );
  }
}

async function countCollection(projectId, accessToken, collection) {
  let count = 0;
  let pageToken = '';

  do {
    const response = await requestJson(
      `https://firestore.googleapis.com/v1/projects/${projectId}/databases/(default)/documents/${collection}?pageSize=300${pageToken ? `&pageToken=${pageToken}` : ''}`,
      {
        method: 'GET',
        headers: {
          Authorization: `Bearer ${accessToken}`,
        },
      },
    );

    count += response.documents?.length ?? 0;
    pageToken = response.nextPageToken ?? '';
  } while (pageToken);

  return count;
}

async function main() {
  const serviceAccount = JSON.parse(fs.readFileSync(serviceAccountPath, 'utf8'));
  const products = parseProducts();

  if (products.length === 0) {
    throw new Error('No products found in lib/screen/shop_data.dart');
  }

  const accessToken = await getAccessToken(serviceAccount);
  await deployFirestoreRules(serviceAccount.project_id, accessToken);
  await batchWriteProducts(serviceAccount.project_id, accessToken, products);

  console.log(
    `Seeded ${products.length} products to Firestore project ${serviceAccount.project_id}.`,
  );
  console.log('Deployed Firestore rules for users, products, and orders.');
  console.log(
    `Collections ready: users=${await countCollection(
      serviceAccount.project_id,
      accessToken,
      'users',
    )}, products=${await countCollection(
      serviceAccount.project_id,
      accessToken,
      'products',
    )}, orders=${await countCollection(
      serviceAccount.project_id,
      accessToken,
      'orders',
    )}.`,
  );
  console.log('Users are written when a user registers or logs in.');
  console.log('Orders are written when checkout confirms an order.');
}

main().catch((error) => {
  console.error(error.message);
  process.exit(1);
});
