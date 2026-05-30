part of '../main.dart';

class AuthFrame extends StatelessWidget {
  const AuthFrame({
    super.key,
    required this.title,
    required this.subtitle,
    required this.actionText,
    required this.footerText,
    required this.footerAction,
    required this.onAction,
    required this.onFooter,
    required this.children,
    this.loading = false,
  });

  final String title;
  final String subtitle;
  final String actionText;
  final String footerText;
  final String footerAction;
  final VoidCallback onAction;
  final VoidCallback onFooter;
  final List<Widget> children;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Image.network(
                'https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=1000&q=80',
                height: 240,
                fit: BoxFit.cover,
                errorBuilder: fashionImageFallback,
              ),
            ),
            const SizedBox(height: 30),
            Text(title, style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            Text(subtitle, style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 24),
            ...children,
            const SizedBox(height: 24),
            FilledButton(
              onPressed: loading ? null : onAction,
              style: FilledButton.styleFrom(
                backgroundColor: _ink,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: loading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white,
                      ),
                    )
                  : Text(actionText),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(footerText),
                TextButton(onPressed: onFooter, child: Text(footerAction)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.icon,
    this.controller,
    this.keyboardType,
    this.obscure = false,
  });

  final String label;
  final IconData icon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscure;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
    );
  }
}

String authMessage(Object error) {
  if (error is! FirebaseAuthException) {
    return 'Something went wrong. Please try again.';
  }

  switch (error.code) {
    case 'invalid-email':
      return 'Enter a valid email address.';
    case 'user-not-found':
    case 'wrong-password':
    case 'invalid-credential':
      return 'Email or password is incorrect.';
    case 'email-already-in-use':
      return 'This email already has an Aura account.';
    case 'weak-password':
      return 'Password should be at least 6 characters.';
    case 'network-request-failed':
      return 'Check your internet connection.';
    case 'operation-not-allowed':
      return 'Enable Email/Password sign-in in Firebase Console.';
    case 'too-many-requests':
      return 'Too many attempts. Please try again later.';
    default:
      return error.message ?? 'Authentication failed.';
  }
}

void showAuthSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

String authDisplayName(User? user) {
  final name = user?.displayName?.trim();
  if (name != null && name.isNotEmpty) return name;

  final email = user?.email?.trim();
  if (email != null && email.isNotEmpty) return email.split('@').first;

  return 'Aura Member';
}

String authEmail(User? user) {
  final email = user?.email?.trim();
  if (email != null && email.isNotEmpty) return email;
  return 'No email connected';
}

Future<void> signOutAndOpenLogin(BuildContext context) async {
  await FirebaseAuth.instance.signOut();
  if (!context.mounted) return;

  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const LoginScreen()),
    (_) => false,
  );
}
