import 'package:flutter/material.dart';

import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../widgets/app_snack.dart';
import '../../widgets/auth_scaffold.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _destinationController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _destinationController.dispose();
    super.dispose();
  }

  Future<void> _sendResetLink() async {
    setState(() => _isLoading = true);
    await SmartVillageBackend.instance.requestPasswordReset(
      _destinationController.text,
    );
    if (!mounted) return;
    setState(() => _isLoading = false);
    showAppSnack(context, 'Link reset password dikirim.');
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Lupa Password',
      subtitle: 'Masukkan email atau nomor WhatsApp untuk reset password.',
      showBack: true,
      children: [
        TextField(
          controller: _destinationController,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.alternate_email),
            labelText: 'Email atau WhatsApp',
          ),
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: _isLoading ? null : _sendResetLink,
          icon: const Icon(Icons.mark_email_read_outlined),
          label: Text(_isLoading ? 'Mengirim...' : 'Kirim Link Reset'),
        ),
      ],
    );
  }
}
