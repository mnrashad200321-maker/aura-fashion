part of '../main.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key, required this.openMenu});

  final VoidCallback openMenu;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirestoreService.ordersForCurrentUser(),
      builder: (context, snapshot) {
        final docs = [...?snapshot.data?.docs];
        docs.sort((a, b) {
          final aDate = a.data()['createdAt'];
          final bDate = b.data()['createdAt'];
          final aMillis = aDate is Timestamp ? aDate.millisecondsSinceEpoch : 0;
          final bMillis = bDate is Timestamp ? bDate.millisecondsSinceEpoch : 0;
          return bMillis.compareTo(aMillis);
        });

        final subtitle = docs.isEmpty
            ? 'Your confirmed orders will appear here'
            : '${docs.length} confirmed order${docs.length == 1 ? '' : 's'}';

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          children: [
            AppHeader(title: 'Orders', subtitle: subtitle, onMenu: openMenu),
            const SizedBox(height: 18),
            if (snapshot.connectionState == ConnectionState.waiting)
              const Center(child: CircularProgressIndicator())
            else if (snapshot.hasError)
              const EmptyState(
                icon: Icons.cloud_off_outlined,
                title: 'Orders could not load',
              )
            else if (docs.isEmpty)
              const EmptyState(
                icon: Icons.receipt_long_outlined,
                title: 'No orders yet',
              )
            else
              ...docs.map((doc) => OrderStatusCard(data: doc.data())),
          ],
        );
      },
    );
  }
}

class OrderStatusCard extends StatelessWidget {
  const OrderStatusCard({super.key, required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final items = (data['items'] as List<dynamic>? ?? [])
        .whereType<Map<dynamic, dynamic>>()
        .map((item) => '${item['quantity']}x ${item['name']}')
        .join(', ');
    final itemCount = data['itemCount'] as int? ?? 0;
    final total = (data['total'] as num?)?.toDouble() ?? 0;
    final city = data['city'] as String? ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: _rose, size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['orderNumber'] as String? ?? 'Aura order',
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(
                  '${data['status'] ?? 'Confirmed'} - $itemCount item${itemCount == 1 ? '' : 's'}',
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  '${orderDateText(data['createdAt'])}${city.isEmpty ? '' : '  |  $city'}',
                  style: const TextStyle(color: Colors.black45),
                ),
                if (items.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    items,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '\$${total.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
