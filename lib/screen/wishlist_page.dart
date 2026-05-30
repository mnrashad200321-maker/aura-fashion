part of '../main.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key, required this.openMenu});

  final VoidCallback openMenu;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = products
        .where((product) => state.wishlist.contains(product.id))
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
      children: [
        AppHeader(
          title: 'Wishlist',
          subtitle: 'Your saved favorites',
          onMenu: openMenu,
        ),
        const SizedBox(height: 18),
        if (items.isEmpty)
          const EmptyState(icon: Icons.favorite_border, title: 'No favorites')
        else
          ...items.map((product) => HorizontalProduct(product: product)),
      ],
    );
  }
}

class HorizontalProduct extends StatelessWidget {
  const HorizontalProduct({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              product.image,
              width: 92,
              height: 104,
              fit: BoxFit.cover,
              errorBuilder: fashionImageFallback,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                Text(
                  product.category,
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 10),
                Text('\$${product.price.toStringAsFixed(0)}'),
              ],
            ),
          ),
          IconButton.filled(
            onPressed: () => state.addToCart(product),
            icon: const Icon(Icons.add_shopping_cart),
          ),
        ],
      ),
    );
  }
}
