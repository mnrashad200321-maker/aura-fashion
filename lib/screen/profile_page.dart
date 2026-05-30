part of '../main.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.openMenu});

  final VoidCallback openMenu;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = FirebaseAuth.instance.currentUser;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
      children: [
        AppHeader(
          title: 'Profile',
          subtitle: 'Account and preferences',
          onMenu: openMenu,
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            ClipOval(
              child: Image.network(
                state.profilePhoto,
                width: 76,
                height: 76,
                fit: BoxFit.cover,
                errorBuilder: fashionImageFallback,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    authDisplayName(user),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    authEmail(user),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton.filledTonal(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                showDragHandle: true,
                builder: (_) => AppScope(
                  notifier: state,
                  child: const ProfilePhotoPicker(),
                ),
              ),
              icon: const Icon(Icons.edit),
            ),
          ],
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            showDragHandle: true,
            builder: (_) =>
                AppScope(notifier: state, child: const ProfilePhotoPicker()),
          ),
          icon: const Icon(Icons.photo_camera_outlined),
          label: const Text('Edit profile photo'),
          style: FilledButton.styleFrom(
            backgroundColor: _ink,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        const SizedBox(height: 24),
        const ProfileTile(icon: Icons.inventory_2_outlined, title: 'My orders'),
        const ProfileTile(icon: Icons.straighten, title: 'Size profile'),
        const ProfileTile(
          icon: Icons.notifications_outlined,
          title: 'Notifications',
        ),
        const ProfileTile(icon: Icons.support_agent, title: 'Customer support'),
        ProfileTile(
          icon: Icons.logout,
          title: 'Logout',
          onTap: () => signOutAndOpenLogin(context),
        ),
      ],
    );
  }
}

class ProfilePhotoPicker extends StatelessWidget {
  const ProfilePhotoPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Choose profile photo',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(profilePhotos.length, (index) {
              final selected = index == state.profilePhotoIndex;
              return GestureDetector(
                onTap: () {
                  state.selectProfilePhoto(index);
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? _rose : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      profilePhotos[index],
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      errorBuilder: fashionImageFallback,
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class ProfileTile extends StatelessWidget {
  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: _rose),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
