part of '../main.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final state = ShopState();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  int index = 0;

  void openMenu() => scaffoldKey.currentState?.openDrawer();

  void goToPage(int value) {
    setState(() => index = value);
    scaffoldKey.currentState?.closeDrawer();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(openMenu: openMenu, onShop: () => goToPage(1)),
      ShopPage(openMenu: openMenu),
      CartPage(openMenu: openMenu, onOrders: () => goToPage(3)),
      OrderPage(openMenu: openMenu),
      ProfilePage(openMenu: openMenu),
    ];

    return AppScope(
      notifier: state,
      child: Scaffold(
        key: scaffoldKey,
        drawer: AppDrawer(currentIndex: index, onSelect: goToPage),
        body: SafeArea(child: pages[index]),
        bottomNavigationBar: AppBottomNavigation(
          index: index,
          onSelect: goToPage,
        ),
      ),
    );
  }
}

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    super.key,
    required this.index,
    required this.onSelect,
  });

  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return NavigationBar(
      selectedIndex: index > 4 ? 0 : index,
      onDestinationSelected: onSelect,
      indicatorColor: _linen,
      destinations: [
        const NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        const NavigationDestination(
          icon: Icon(Icons.storefront_outlined),
          selectedIcon: Icon(Icons.storefront),
          label: 'Shop',
        ),
        NavigationDestination(
          icon: CountBadgeIcon(
            icon: Icons.shopping_bag_outlined,
            count: state.cartCount,
          ),
          selectedIcon: CountBadgeIcon(
            icon: Icons.shopping_bag,
            count: state.cartCount,
            selected: true,
          ),
          label: 'Cart',
        ),
        const NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          selectedIcon: Icon(Icons.receipt_long),
          label: 'Orders',
        ),
        const NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = FirebaseAuth.instance.currentUser;

    return Drawer(
      backgroundColor: _cream,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _ink,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  ClipOval(
                    child: Image.network(
                      state.profilePhoto,
                      width: 58,
                      height: 58,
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
                          authDisplayName(user),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          authEmail(user),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            DrawerLink(
              icon: Icons.home_outlined,
              title: 'Home',
              selected: currentIndex == 0,
              onTap: () => onSelect(0),
            ),
            DrawerLink(
              icon: Icons.storefront_outlined,
              title: 'Shop',
              selected: currentIndex == 1,
              onTap: () => onSelect(1),
            ),
            DrawerLink(
              icon: Icons.receipt_long_outlined,
              title: 'Orders',
              count: state.orders.length,
              selected: currentIndex == 3,
              onTap: () => onSelect(3),
            ),
            DrawerLink(
              icon: Icons.person_outline,
              title: 'Profile',
              selected: currentIndex == 4,
              onTap: () => onSelect(4),
            ),
            const Divider(height: 28),
            DrawerLink(
              icon: Icons.logout,
              title: 'Log out',
              selected: false,
              onTap: () => signOutAndOpenLogin(context),
            ),
          ],
        ),
      ),
    );
  }
}

class DrawerLink extends StatelessWidget {
  const DrawerLink({
    super.key,
    required this.icon,
    required this.title,
    required this.selected,
    required this.onTap,
    this.count = 0,
  });

  final IconData icon;
  final String title;
  final bool selected;
  final VoidCallback onTap;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: selected ? _linen : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: selected ? _rose : _ink),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        trailing: count > 0
            ? Badge(
                label: Text('$count'),
                backgroundColor: _rose,
                textColor: Colors.white,
              )
            : null,
      ),
    );
  }
}
