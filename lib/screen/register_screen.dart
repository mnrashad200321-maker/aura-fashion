part of '../main.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> register() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      showAuthSnack(context, 'Name, email, and password required.');
      return;
    }

    if (password.length < 6) {
      showAuthSnack(context, 'Password should be at least 6 characters.');
      return;
    }

    setState(() => loading = true);
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await credential.user?.updateDisplayName(name);
      await credential.user?.reload();
      final user = FirebaseAuth.instance.currentUser ?? credential.user;
      if (user != null) {
        await FirestoreService.saveCurrentUserIfPossible(name: name);
        unawaited(FirestoreService.seedProducts().catchError((_) {}));
      }
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainApp()),
        (_) => false,
      );
    } catch (error) {
      if (mounted) showAuthSnack(context, authMessage(error));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthFrame(
      title: 'Create account',
      subtitle: 'Register with Firebase Email Authentication.',
      actionText: 'Register',
      footerText: 'Already have an account?',
      footerAction: 'Login',
      onAction: register,
      onFooter: () => Navigator.of(context).pop(),
      loading: loading,
      children: [
        AuthField(
          label: 'Full name',
          icon: Icons.person_outline,
          controller: nameController,
        ),
        const SizedBox(height: 14),
        AuthField(
          label: 'Email',
          icon: Icons.mail_outline,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        AuthField(
          label: 'Password',
          icon: Icons.lock_outline,
          controller: passwordController,
          obscure: true,
        ),
      ],
    );
  }
}
