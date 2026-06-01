import 'package:flutter/material.dart';

import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_snack.dart';
import '../../widgets/auth_scaffold.dart';
import '../../widgets/compact_menu_grid.dart';
import '../admin/admin_dashboard_screen.dart';
import '../main/main_shell.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _accountController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _accountController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() => _isLoading = true);
    try {
      final user = await SmartVillageBackend.instance.login(
        account: _accountController.text,
        password: _passwordController.text,
      );
      if (!mounted) return;
      setState(() => _isLoading = false);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              user.isAdmin ? const AdminDashboardScreen() : const MainShell(),
        ),
      );
    } on BackendException catch (error) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      showAppSnack(context, error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Masuk Akun',
      subtitle: 'Gunakan layanan desa digital Kabupaten Pringsewu.',
      children: [
        TextField(
          controller: _accountController,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.person_outline),
            labelText: 'NIK atau Email',
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.lock_outline),
            labelText: 'Password',
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
              );
            },
            child: const Text('Lupa password?'),
          ),
        ),
        FilledButton.icon(
          onPressed: _isLoading ? null : _login,
          icon: _isLoading
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.login),
          label: Text(_isLoading ? 'Memproses...' : 'Login'),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: _isLoading
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  );
                },
          child: const Text('Daftar Akun Baru'),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: () =>
              showAppSnack(context, 'ID atau kata sandi salah. Coba lagi'),
          icon: const Icon(Icons.cloud_done_outlined),
          label: const Text(''),
        ),
        const SizedBox(height: 18),
        const Text(
          'Menu Layanan',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        CompactMenuGrid(
          items: [
            CompactMenuItem(
              label: 'Administrasi',
              icon: Icons.assignment_outlined,
              color: AppTheme.primary,
              onTap: () => showAppSnack(context, 'Login dulu untuk membuka.'),
            ),
            CompactMenuItem(
              label: 'Pengaduan',
              icon: Icons.campaign_outlined,
              color: const Color(0xFFDC2626),
              onTap: () => showAppSnack(context, 'Login dulu untuk membuka.'),
            ),
            CompactMenuItem(
              label: 'Kependudukan',
              icon: Icons.groups_outlined,
              color: const Color(0xFF2563EB),
              onTap: () => showAppSnack(context, 'Login dulu untuk membuka.'),
            ),
            CompactMenuItem(
              label: 'Chat AI',
              icon: Icons.smart_toy_outlined,
              color: const Color(0xFF7C3AED),
              onTap: () => showAppSnack(context, 'Login dulu untuk membuka.'),
            ),
          ],
        ),
      ],
    );
  }
}
