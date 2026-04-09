import 'package:flutter/material.dart';

import '../services/local_storage_service.dart';
import 'home_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLogin = true;
  bool loading = false;

  final nameController = TextEditingController();
  final raController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    raController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> doRegister() async {
    final name = nameController.text.trim();
    final ra = raController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    if (name.isEmpty || ra.isEmpty || email.isEmpty || password.isEmpty) {
      showMessage('Preencha todos os campos do cadastro.');
      return;
    }

    if (!email.contains('@')) {
      showMessage('Digite um e-mail válido.');
      return;
    }

    if (password.length < 4) {
      showMessage('A senha precisa ter pelo menos 4 caracteres.');
      return;
    }

    if (password != confirm) {
      showMessage('As senhas não conferem.');
      return;
    }

    setState(() {
      loading = true;
    });

    await LocalStorageService.saveUser(
      name: name,
      ra: ra,
      email: email,
      password: password,
    );

    await LocalStorageService.login(email: email, password: password);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  Future<void> doLogin() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showMessage('Preencha e-mail e senha.');
      return;
    }

    setState(() {
      loading = true;
    });

    final success = await LocalStorageService.login(
      email: email,
      password: password,
    );

    if (!mounted) return;

    setState(() {
      loading = false;
    });

    if (!success) {
      showMessage('Login inválido. Cadastre-se antes ou confira os dados.');
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF2A1458),
                  Color(0xFF6A11CB),
                  Color(0xFFFF4D8D),
                ],
              ),
            ),
          ),
          Positioned(
            top: -80,
            left: -40,
            child: bubble(const Color(0x55FFFFFF), 210),
          ),
          Positioned(
            top: 120,
            right: -50,
            child: bubble(const Color(0x33FFFFFF), 170),
          ),
          Positioned(
            bottom: -60,
            left: 30,
            child: bubble(const Color(0x22FFFFFF), 230),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 440),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(34),
                    border: Border.all(color: Colors.white.withOpacity(0.20)),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 25,
                        offset: Offset(0, 16),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 4),
                      Center(
                        child: Container(
                          height: 84,
                          width: 84,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(28),
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFFA8E8), Color(0xFFB388FF)],
                            ),
                          ),
                          child: const Icon(
                            Icons.task_alt_rounded,
                            size: 46,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'ColorBurst Agenda',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isLogin
                            ? 'Entre com sua conta local e continue suas tarefas.'
                            : 'Crie seu usuário local para começar o projeto.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.90),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 22),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: choiceButton(
                                selected: isLogin,
                                label: 'Login',
                                onTap: () {
                                  setState(() {
                                    isLogin = true;
                                  });
                                },
                              ),
                            ),
                            Expanded(
                              child: choiceButton(
                                selected: !isLogin,
                                label: 'Cadastro',
                                onTap: () {
                                  setState(() {
                                    isLogin = false;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: isLogin ? buildLogin() : buildRegister(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLogin() {
    return Column(
      key: const ValueKey('login'),
      children: [
        customField(
          controller: emailController,
          label: 'E-mail',
          icon: Icons.mail_outline_rounded,
        ),
        const SizedBox(height: 14),
        customField(
          controller: passwordController,
          label: 'Senha',
          icon: Icons.lock_outline_rounded,
          obscure: true,
        ),
        const SizedBox(height: 18),
        submitButton(
          text: 'Entrar',
          onTap: loading ? null : doLogin,
        ),
      ],
    );
  }

  Widget buildRegister() {
    return Column(
      key: const ValueKey('register'),
      children: [
        customField(
          controller: nameController,
          label: 'Nome',
          icon: Icons.person_outline_rounded,
        ),
        const SizedBox(height: 14),
        customField(
          controller: raController,
          label: 'RA',
          icon: Icons.badge_outlined,
        ),
        const SizedBox(height: 14),
        customField(
          controller: emailController,
          label: 'E-mail',
          icon: Icons.mail_outline_rounded,
        ),
        const SizedBox(height: 14),
        customField(
          controller: passwordController,
          label: 'Senha',
          icon: Icons.lock_outline_rounded,
          obscure: true,
        ),
        const SizedBox(height: 14),
        customField(
          controller: confirmPasswordController,
          label: 'Confirmar senha',
          icon: Icons.verified_user_outlined,
          obscure: true,
        ),
        const SizedBox(height: 18),
        submitButton(
          text: 'Cadastrar',
          onTap: loading ? null : doRegister,
        ),
      ],
    );
  }

  Widget customField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white),
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.18)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.white, width: 1.4),
        ),
      ),
    );
  }

  Widget submitButton({required String text, required VoidCallback? onTap}) {
    return SizedBox(
      height: 54,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: const Color(0xFF1A103F),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: loading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget choiceButton({
    required bool selected,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: selected ? Colors.white : Colors.transparent,
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? const Color(0xFF4A148C) : Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  Widget bubble(Color color, double size) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
