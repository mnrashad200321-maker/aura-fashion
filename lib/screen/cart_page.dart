part of '../main.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key, required this.openMenu, required this.onOrders});

  final VoidCallback openMenu;
  final VoidCallback onOrders;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
      children: [
        AppHeader(
          title: 'Cart',
          subtitle: 'Review before checkout',
          onMenu: openMenu,
        ),
        const SizedBox(height: 18),
        if (state.cart.isEmpty)
          const EmptyState(
            icon: Icons.shopping_bag_outlined,
            title: 'Cart is empty',
          )
        else
          ...state.cart.map((line) => CartTile(line: line)),
        if (state.cart.isNotEmpty) ...[
          const SizedBox(height: 18),
          OrderSummary(subtotal: state.subtotal),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => AppScope(
                  notifier: state,
                  child: CheckoutPage(onOrderPlaced: onOrders),
                ),
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: _ink,
              minimumSize: const Size.fromHeight(56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: const Text('Checkout'),
          ),
        ],
      ],
    );
  }
}

class CartTile extends StatelessWidget {
  const CartTile({super.key, required this.line});

  final CartLine line;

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
              line.product.image,
              width: 82,
              height: 92,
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
                  line.product.name,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                Text('\$${line.product.price.toStringAsFixed(0)}'),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () => state.changeQty(line.product, -1),
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text(
                '${line.quantity}',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              IconButton(
                onPressed: () => state.changeQty(line.product, 1),
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
