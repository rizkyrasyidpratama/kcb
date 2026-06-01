import 'package:flutter/material.dart';

import '../../widgets/info_card.dart';
import '../../widgets/simple_page.dart';

class VisionMissionScreen extends StatelessWidget {
  const VisionMissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: 'Visi - Misi',
      children: [
        InfoCard(
          title: 'Visi',
          description:
              'Terwujudnya desa cerdas, mandiri, transparan, dan '
              'responsif terhadap kebutuhan masyarakat.',
          icon: Icons.visibility_outlined,
        ),
        InfoCard(
          title: 'Misi',
          description:
              'Meningkatkan layanan digital, memperkuat data desa, '
              'mendukung ekonomi warga, dan membuka akses informasi publik.',
          icon: Icons.flag_outlined,
        ),
      ],
    );
  }
}
