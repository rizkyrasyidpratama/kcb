import 'package:flutter/material.dart';

import 'package:smart_village_backend/services/maps_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_snack.dart';
import '../../widgets/info_card.dart';
import '../../widgets/simple_page.dart';

class VillageMapScreen extends StatelessWidget {
  const VillageMapScreen({super.key});

  Future<void> _openMaps(BuildContext context) async {
    final opened = await MapsService.openVillageLocation();
    if (!context.mounted) return;
    if (!opened) {
      showAppSnack(context, 'Tidak dapat membuka Google Maps.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SimplePage(
      title: 'Peta Desa',
      children: [
        Container(
          height: 240,
          decoration: BoxDecoration(
            color: const Color(0xFFE0F2F1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFB2DFDB)),
          ),
          child: const Stack(
            children: [
              Positioned(
                left: 30,
                top: 40,
                child: Icon(Icons.terrain, size: 72, color: AppTheme.primary),
              ),
              Positioned(
                right: 36,
                top: 70,
                child: Icon(Icons.location_on, size: 62, color: Colors.red),
              ),
              Positioned(
                left: 70,
                bottom: 48,
                child: Icon(Icons.route, size: 90, color: Color(0xFF2563EB)),
              ),
              Center(
                child: Text(
                  'Peta Wilayah Desa',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        InfoCard(
          title: 'Lokasi Desa',
          description:
              'Buka lokasi Kabupaten Pringsewu di Google Maps untuk '
              'melihat rute dan area sekitar desa.',
          icon: Icons.map_outlined,
          action: Align(
            alignment: Alignment.centerLeft,
            child: FilledButton.icon(
              onPressed: () => _openMaps(context),
              icon: const Icon(Icons.near_me_outlined),
              label: const Text('Buka Google Maps'),
            ),
          ),
        ),
        const InfoCard(
          title: 'Batas Wilayah',
          description:
              'Utara: Pekon A, Selatan: Pekon B, Timur: jalan '
              'kabupaten, Barat: area pertanian warga.',
          icon: Icons.explore_outlined,
        ),
      ],
    );
  }
}
