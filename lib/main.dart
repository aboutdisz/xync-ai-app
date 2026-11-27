
import 'package:flutter/material.dart';

void main() {
  runApp(const XyncApp());
}

class XyncApp extends StatelessWidget {
  const XyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'XYNC AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090914),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8657FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final username = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              const Icon(Icons.auto_awesome,
                  size: 70, color: Color(0xFF9B76FF)),
              const SizedBox(height: 18),
              const Text('XYNC AI',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold)),
              const Text('Your AI assistant',
                  style: TextStyle(color: Colors.white54)),
              const SizedBox(height: 38),
              TextField(
                controller: username,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Login backend belum disambungkan.',
                        ),
                      ),
                    );
                  },
                  child: const Text('LOGIN'),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Belum punya akses? Beli akun melalui website XYNC.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
