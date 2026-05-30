part of '../main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showAuthSnack(context, 'Email and password required.');
      return;
    }

    setState(() => loading = true);
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = credential.user;
      if (user != null) {
        await FirestoreService.saveCurrentUserIfPossible(updateLogin: true);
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
      title: 'Welcome back',
      subtitle: 'Login with your Aura Fashion email.',
      actionText: 'Login',
      footerText: 'New to Aura Fashion?',
      footerAction: 'Create account',
      onAction: login,
      onFooter: () => Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const RegisterScreen())),
      loading: loading,
      children: [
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
