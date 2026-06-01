import 'package:flutter/material.dart';

import '../../widgets/info_card.dart';
import '../../widgets/simple_page.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: 'Tentang Aplikasi',
      children: [
        InfoCard(
          title: 'Smart Village - Kabupaten Pringsewu',
          description:
              'Aplikasi pelayanan desa untuk login warga, pengajuan '
              'administrasi, pengaduan, survey, kependudukan, dan informasi '
              'desa dalam satu pintu digital.',
          icon: Icons.apps_outlined,
        ),
        InfoCard(
          title: 'Versi Aplikasi',
          description: 'Versi 1.0.0',
          icon: Icons.verified_outlined,
        ),
      ],
    );
  }
}
