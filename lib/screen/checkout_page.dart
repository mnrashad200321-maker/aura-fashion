part of '../main.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key, required this.onOrderPlaced});

  final VoidCallback onOrderPlaced;

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final notesController = TextEditingController();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    nameController.text = authDisplayName(user);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    notesController.dispose();
    super.dispose();
  }

  Future<void> confirmOrder() async {
    final state = AppScope.of(context);
    if (state.cart.isEmpty) {
      showAuthSnack(context, 'Your cart is empty.');
      return;
    }

    if (!formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      showAuthSnack(context, 'Please login again before ordering.');
      return;
    }

    setState(() => loading = true);
    final orderId =
        'AF-${DateTime.now().millisecondsSinceEpoch.remainder(900000) + 100000}';
    final customerName = nameController.text.trim();
    final phone = phoneController.text.trim();
    final address = addressController.text.trim();
    final city = cityController.text.trim();
    final notes = notesController.text.trim();

    try {
      await FirestoreService.placeOrder(
        user: user,
        orderNumber: orderId,
        cart: List<CartLine>.from(state.cart),
        subtotal: state.subtotal,
        customerName: customerName,
        phone: phone,
        address: address,
        city: city,
        notes: notes,
      );
    } catch (_) {
      if (mounted) {
        setState(() => loading = false);
        showAuthSnack(context, 'Could not save order to Firestore.');
      }
      return;
    }

    final order = state.placeOrder(
      id: orderId,
      customerName: customerName,
      phone: phone,
      address: address,
      city: city,
      notes: notes,
    );

    if (!mounted) return;
    setState(() => loading = false);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Order success'),
        content: Text(
          '${order.id} confirmed. You can track it from the Orders page.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('View orders'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    Navigator.of(context).pop();
    widget.onOrderPlaced();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: state.cart.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const EmptyState(
                    icon: Icons.shopping_bag_outlined,
                    title: 'Cart is empty',
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: FilledButton.styleFrom(
                      backgroundColor: _ink,
                      minimumSize: const Size.fromHeight(54),
                    ),
                    child: const Text('Back to cart'),
                  ),
                ],
              ),
            )
          : Form(
              key: formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  CheckoutSection(
                    title: 'Delivery details',
                    children: [
                      CheckoutField(
                        label: 'Full name',
                        icon: Icons.person_outline,
                        controller: nameController,
                      ),
                      const SizedBox(height: 12),
                      CheckoutField(
                        label: 'Phone number',
                        icon: Icons.call_outlined,
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 12),
                      CheckoutField(
                        label: 'Delivery address',
                        icon: Icons.location_on_outlined,
                        controller: addressController,
                      ),
                      const SizedBox(height: 12),
                      CheckoutField(
                        label: 'City',
                        icon: Icons.location_city_outlined,
                        controller: cityController,
                      ),
                      const SizedBox(height: 12),
                      CheckoutField(
                        label: 'Order note (optional)',
                        icon: Icons.notes_outlined,
                        controller: notesController,
                        requiredField: false,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  CheckoutSection(
                    title: 'Order items',
                    children: state.cart
                        .map((line) => CheckoutLineItem(line: line))
                        .toList(growable: false),
                  ),
                  const SizedBox(height: 16),
                  OrderSummary(subtotal: state.subtotal),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: loading ? null : confirmOrder,
                    icon: const Icon(Icons.check_circle_outline),
                    label: Text(
                      loading ? 'Saving order...' : 'Confirm your order',
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: _rose,
                      minimumSize: const Size.fromHeight(58),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class CheckoutSection extends StatelessWidget {
  const CheckoutSection({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }
}

class CheckoutField extends StatelessWidget {
  const CheckoutField({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    this.keyboardType,
    this.requiredField = true,
  });

  final String label;
  final IconData icon;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool requiredField;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
      validator: (value) {
        if (!requiredField) return null;
        if (value == null || value.trim().isEmpty) {
          return '$label required';
        }
        return null;
      },
    );
  }
}

class CheckoutLineItem extends StatelessWidget {
  const CheckoutLineItem({super.key, required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(
              line.product.image,
              width: 52,
              height: 58,
              fit: BoxFit.cover,
              errorBuilder: fashionImageFallback,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                Text(
                  '${line.quantity} x \$${line.product.price.toStringAsFixed(0)}',
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          Text(
            '\$${(line.product.price * line.quantity).toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key, required this.subtotal});

  final double subtotal;

  @override
  Widget build(BuildContext context) {
    const shipping = 8.0;
    final total = subtotal + shipping;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _ink,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          SummaryRow(label: 'Subtotal', value: subtotal),
          const SizedBox(height: 10),
          const SummaryRow(label: 'Shipping', value: shipping),
          const Divider(color: Colors.white24, height: 26),
          SummaryRow(label: 'Total', value: total, strong: true),
        ],
      ),
    );
  }
}

class SummaryRow extends StatelessWidget {
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.strong = false,
  });

  final String label;
  final double value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.white70, fontSize: strong ? 18 : 14),
        ),
        Text(
          '\$${value.toStringAsFixed(2)}',
          style: TextStyle(
            color: Colors.white,
            fontSize: strong ? 22 : 15,
            fontWeight: strong ? FontWeight.w900 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
