part of '../main.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.openMenu, required this.onShop});

  final VoidCallback openMenu;
  final VoidCallback onShop;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: AppHeader(
            title: 'Aura Fashion',
            subtitle: 'Hi ${authDisplayName(user)}, glow today',
            onMenu: openMenu,
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              PromoBanner(onTap: onShop),
              const SizedBox(height: 26),
              SectionTitle(
                title: 'New arrivals',
                action: 'View all',
                onTap: onShop,
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: products.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 14),
                  itemBuilder: (context, i) =>
                      ProductCard(product: products[i], width: 178),
                ),
              ),
              const SizedBox(height: 28),
              const SectionTitle(title: 'Shop by mood'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  MoodChip(label: 'Office'),
                  MoodChip(label: 'Party'),
                  MoodChip(label: 'Travel'),
                  MoodChip(label: 'Minimal'),
                  MoodChip(label: 'Wedding'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 186,
        decoration: BoxDecoration(
          color: _ink,
          borderRadius: BorderRadius.circular(28),
          image: const DecorationImage(
            image: NetworkImage(
              'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1100&q=80',
            ),
            fit: BoxFit.cover,
            opacity: 0.48,
          ),
        ),
        padding: const EdgeInsets.all(22),
        alignment: Alignment.bottomLeft,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: _gold,
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text('30% OFF', style: TextStyle(fontSize: 12)),
            ),
            const SizedBox(height: 10),
            const Text(
              'Spring edit is live',
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
