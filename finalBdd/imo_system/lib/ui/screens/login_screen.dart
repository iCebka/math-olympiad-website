import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../providers/auth_provider.dart';
import '../../core/constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _user = TextEditingController(text: 'admin');
  final _pass = TextEditingController(text: 'admin123');

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.school, size: 56, color: Colors.indigo),
                    const SizedBox(height: 8),
                    const Text('IMO System', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text('Olimpiada Matemática Ecuatoriana'),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _user,
                      decoration: const InputDecoration(labelText: 'Usuario', prefixIcon: Icon(Icons.person)),
                      validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _pass,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Contraseña', prefixIcon: Icon(Icons.lock)),
                      validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 8),
                    Text('API: ${AppConstants.apiBaseUrl}',
                        style: const TextStyle(fontSize: 11, color: Colors.grey)),
                    if (auth.errorMessage != null) ...[
                      const SizedBox(height: 8),
                      Text(auth.errorMessage!, style: const TextStyle(color: Colors.red)),
                    ],
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        icon: auth.status == AuthStatus.authenticating
                            ? const SizedBox(
                                width: 16, height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                            : const Icon(Icons.login),
                        label: const Text('Iniciar sesión'),
                        onPressed: auth.status == AuthStatus.authenticating
                            ? null
                            : () async {
                                if (!_formKey.currentState!.validate()) return;
                                final ok = await context
                                    .read<AuthProvider>()
                                    .login(_user.text.trim(), _pass.text);
                                if (ok && context.mounted) context.go('/');
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
