import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../logic/gaji.dart';
import '../services/auth_service.dart';

class HalamanLogin extends StatefulWidget {
  const HalamanLogin({super.key});

  @override
  State<HalamanLogin> createState() => _HalamanLoginState();
}

class _HalamanLoginState extends State<HalamanLogin> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _sandi = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _sandi.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await context
          .read<AuthService>()
          .masuk(email: _email.text, password: _sandi.text);
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/karyawan');
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.pesan);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HR System')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email Karyawan'),
                validator: validasiEmail,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _sandi,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Kata Sandi'),
                validator: (v) => (v == null || v.length < 6)
                    ? 'Kata sandi minimal 6 karakter'
                    : null,
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: Colors.red)),
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : FilledButton(
                        onPressed: _masuk,
                        child: const Text('Masuk'),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}