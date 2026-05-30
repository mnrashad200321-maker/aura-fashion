part of '../main.dart';

class FirestoreService {
  FirestoreService._();

  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static CollectionReference<Map<String, dynamic>> get users =>
      _db.collection('users');

  static CollectionReference<Map<String, dynamic>> get productsCollection =>
      _db.collection('products');

  static CollectionReference<Map<String, dynamic>> get orders =>
      _db.collection('orders');

  static Future<void> saveUser(User user, {required String name}) {
    final cleanName = name.trim();
    final cleanEmail = user.email?.trim() ?? '';

    return users.doc(user.uid).set({
      'uid': user.uid,
      'name': cleanName.isNotEmpty ? cleanName : authDisplayName(user),
      'email': cleanEmail,
      'photoURL': user.photoURL,
      'provider': 'email',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<void> saveCurrentUserIfPossible({
    String? name,
    bool updateLogin = false,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    if (name != null && name.trim().isNotEmpty) {
      await saveUser(user, name: name);
      return;
    }

    if (updateLogin) {
      await ensureUserDocument(user);
    }
  }

  static Future<void> ensureUserDocument(User user) {
    return users.doc(user.uid).set({
      'uid': user.uid,
      'name': authDisplayName(user),
      'email': user.email?.trim() ?? '',
      'photoURL': user.photoURL,
      'provider': 'email',
      'lastLoginAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<void> seedProducts() async {
    final batch = _db.batch();

    for (final product in products) {
      batch.set(
        productsCollection.doc(product.id.toString()),
        product.toFirestore(),
        SetOptions(merge: true),
      );
    }

    await batch.commit();
  }

  static Future<void> placeOrder({
    required User user,
    required String orderNumber,
    required List<CartLine> cart,
    required double subtotal,
    required String customerName,
    required String phone,
    required String address,
    required String city,
    required String notes,
  }) async {
    final shipping = subtotal > 0 ? 8.0 : 0.0;
    final total = subtotal + shipping;
    final items = cart.map((line) => line.toFirestore()).toList();

    await orders.doc(orderNumber).set({
      'orderNumber': orderNumber,
      'userId': user.uid,
      'userEmail': user.email?.trim() ?? '',
      'userName': customerName,
      'phone': phone,
      'address': address,
      'city': city,
      'notes': notes,
      'items': items,
      'itemCount': cart.fold<int>(0, (total, line) => total + line.quantity),
      'subtotal': subtotal,
      'shipping': shipping,
      'total': total,
      'status': 'Confirmed',
      'payment': 'Cash on delivery',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> ordersForCurrentUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const Stream.empty();
    return orders.where('userId', isEqualTo: user.uid).snapshots();
  }
}

extension ProductFirestore on Product {
  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'rating': rating,
      'image': image,
      'description': description,
      'colors': colors.map((color) => color.toARGB32()).toList(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}

extension CartLineFirestore on CartLine {
  Map<String, dynamic> toFirestore() {
    return {
      'productId': product.id,
      'name': product.name,
      'category': product.category,
      'price': product.price,
      'image': product.image,
      'quantity': quantity,
      'lineTotal': product.price * quantity,
    };
  }
}

String orderDateText(Object? value) {
  DateTime? date;
  if (value is Timestamp) {
    date = value.toDate();
  } else if (value is DateTime) {
    date = value;
  }

  if (date == null) return 'Just now';

  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}
