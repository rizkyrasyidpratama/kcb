import 'package:flutter/material.dart';

import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/administration/administration_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/population/population_screen.dart';
import '../screens/survey/survey_screen.dart';
import '../screens/village/village_map_screen.dart';
import '../screens/village/village_officials_screen.dart';
import '../screens/village/village_profile_screen.dart';
import '../theme/app_theme.dart';

class VillageDrawer extends StatelessWidget {
  const VillageDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final user = SmartVillageBackend.instance.currentUser;

    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              color: AppTheme.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.location_city, color: AppTheme.primary),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Smart Village',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    user?.name ?? 'Kabupaten Pringsewu',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            _DrawerItem(
              icon: Icons.account_balance_outlined,
              title: 'Profil Desa',
              page: const VillageProfileScreen(),
            ),
            _DrawerItem(
              icon: Icons.map_outlined,
              title: 'Peta Desa',
              page: const VillageMapScreen(),
            ),
            _DrawerItem(
              icon: Icons.people_alt_outlined,
              title: 'Aparatur Desa',
              page: const VillageOfficialsScreen(),
            ),
            const Divider(),
            _DrawerItem(
              icon: Icons.folder_copy_outlined,
              title: 'Kategori Administrasi',
              page: const AdministrationScreen(),
            ),
            _DrawerItem(
              icon: Icons.groups_outlined,
              title: 'Kategori Kependudukan',
              page: const PopulationScreen(),
            ),
            _DrawerItem(
              icon: Icons.fact_check_outlined,
              title: 'Kategori Survey',
              page: const SurveyScreen(),
            ),
            if (user?.isAdmin ?? false)
              _DrawerItem(
                icon: Icons.admin_panel_settings_outlined,
                title: 'Dashboard Admin',
                page: const AdminDashboardScreen(),
              ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Keluar'),
              onTap: () async {
                await SmartVillageBackend.instance.logout();
                if (!context.mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (_) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.page,
  });

  final IconData icon;
  final String title;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }
}
