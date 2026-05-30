part of '../main.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key, required this.openMenu});

  final VoidCallback openMenu;

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  String selected = 'All';
  final categories = [
    'All',
    'Dresses',
    'Blazers',
    'Tops',
    'Bottoms',
    'Bags',
    'Jewelry',
    'Jackets',
    'Shoes',
    'Accessories',
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = selected == 'All'
        ? products
        : products.where((product) => product.category == selected).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 8),
          child: AppHeader(
            title: 'Shop',
            subtitle: 'Curated premium pieces',
            onMenu: widget.openMenu,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search dresses, bags, jewelry...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: const Icon(Icons.tune),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 58,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final item = categories[i];
              final active = selected == item;
              return ChoiceChip(
                label: Text(item),
                selected: active,
                selectedColor: _ink,
                labelStyle: TextStyle(color: active ? Colors.white : _ink),
                onSelected: (_) => setState(() => selected = item),
              );
            },
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.62,
              crossAxisSpacing: 14,
              mainAxisSpacing: 16,
            ),
            itemCount: filtered.length,
            itemBuilder: (context, i) => ProductCard(product: filtered[i]),
          ),
        ),
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.width});

  final Product product;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final wished = state.wishlist.contains(product.id);

    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AppScope(
            notifier: state,
            child: ProductDetailsPage(product: product),
          ),
        ),
      ),
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Hero(
                    tag: 'product-${product.id}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.network(
                        product.image,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: fashionImageFallback,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: IconButton.filledTonal(
                      onPressed: () => state.toggleWish(product),
                      icon: Icon(
                        wished ? Icons.favorite : Icons.favorite_border,
                        color: wished ? _rose : _ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('\$${product.price.toStringAsFixed(0)}'),
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: _gold),
                    Text(product.rating.toString()),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
