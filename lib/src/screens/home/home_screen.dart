import 'package:flutter/material.dart';

import 'package:smart_village_backend/models/backend_models.dart';
import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../theme/app_theme.dart';
import '../../widgets/compact_menu_grid.dart';
import '../../widgets/icon_mapper.dart';
import '../../widgets/info_card.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/section_title.dart';
import '../../widgets/service_grid.dart';
import '../../widgets/stat_card.dart';
import '../administration/administration_screen.dart';
import '../complaint/complaint_screen.dart';
import '../population/population_screen.dart';
import '../survey/survey_screen.dart';
import '../village/village_map_screen.dart';
import '../village/village_profile_screen.dart';
import '../village/village_service_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        const _WelcomeBanner(),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _ShortcutCard(
                title: 'Profil Desa',
                subtitle: 'Kenali wilayah',
                icon: Icons.account_balance_outlined,
                color: AppTheme.primary,
                onTap: () => _open(context, const VillageProfileScreen()),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ShortcutCard(
                title: 'Peta Desa',
                subtitle: 'Buka Maps',
                icon: Icons.map_outlined,
                color: const Color(0xFF2563EB),
                onTap: () => _open(context, const VillageMapScreen()),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const SectionTitle(title: 'Layanan Utama'),
        const SizedBox(height: 10),
        ServiceMenuPanel(
          child: ServiceGrid(
            services: [
              ServiceMenu(
                title: 'Administrasi',
                icon: Icons.assignment_outlined,
                color: AppTheme.primary,
                routeBuilder: (_) => const AdministrationScreen(),
              ),
              ServiceMenu(
                title: 'Kependudukan',
                icon: Icons.groups_outlined,
                color: const Color(0xFF2563EB),
                routeBuilder: (_) => const PopulationScreen(),
              ),
              ServiceMenu(
                title: 'Pengaduan',
                icon: Icons.campaign_outlined,
                color: const Color(0xFFDC2626),
                routeBuilder: (_) => const ComplaintScreen(),
              ),
              ServiceMenu(
                title: 'Survey',
                icon: Icons.fact_check_outlined,
                color: const Color(0xFF7C3AED),
                routeBuilder: (_) => const SurveyScreen(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'Banyak Layanan Desa'),
        const SizedBox(height: 10),
        FutureBuilder<List<VillageService>>(
          future: SmartVillageBackend.instance.fetchServiceCatalog(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(height: 64, child: LoadingView());
            }

            return ServiceMenuPanel(
              child: CompactMenuGrid(
                items: [
                  for (final service in snapshot.data!)
                    CompactMenuItem(
                      icon: IconMapper.fromKey(service.iconKey),
                      label: service.title,
                      color: IconMapper.colorFromHex(service.colorHex),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                VillageServiceDetailScreen(service: service),
                          ),
                        );
                      },
                    ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'Ringkasan Layanan'),
        const SizedBox(height: 10),
        FutureBuilder<List<ServiceStatistic>>(
          future: SmartVillageBackend.instance.fetchServiceStatistics(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(height: 96, child: LoadingView());
            }

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: snapshot.data!.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.9,
              ),
              itemBuilder: (context, index) {
                final statistic = snapshot.data![index];
                return StatCard(label: statistic.label, value: statistic.value);
              },
            );
          },
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'Info Terbaru'),
        const SizedBox(height: 10),
        FutureBuilder<List<Announcement>>(
          future: SmartVillageBackend.instance.fetchAnnouncements(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(height: 96, child: LoadingView());
            }

            return Column(
              children: [
                for (final announcement in snapshot.data!)
                  InfoCard(
                    title: announcement.title,
                    description: announcement.description,
                    icon: Icons.schedule,
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  static void _open(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F8B8D), Color(0xFF13A37B)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x240F8B8D),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 27,
                backgroundColor: Colors.white,
                child: Icon(Icons.location_city, color: AppTheme.primary),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Kabupaten Pringsewu',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              Icon(Icons.verified, color: Colors.white),
            ],
          ),
          SizedBox(height: 18),
          Text(
            'Pelayanan desa dalam satu genggaman',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
              height: 1.15,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ajukan layanan, cek data, kirim pengaduan, dan hubungi AI desa dengan cepat.',
            style: TextStyle(color: Colors.white, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppTheme.border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F101828),
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withAlpha(28),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
