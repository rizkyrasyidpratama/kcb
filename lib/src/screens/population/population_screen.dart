import 'package:flutter/material.dart';

import 'package:smart_village_backend/models/backend_models.dart';
import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../widgets/info_card.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/section_title.dart';
import '../../widgets/simple_page.dart';
import '../../widgets/stat_card.dart';

class PopulationScreen extends StatelessWidget {
  const PopulationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SimplePage(
      title: 'Kependudukan',
      children: [
        const SectionTitle(title: 'Informasi Gender'),
        const SizedBox(height: 10),
        FutureBuilder<PopulationSummary>(
          future: SmartVillageBackend.instance.fetchPopulationSummary(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(height: 96, child: LoadingView());
            }

            final data = snapshot.data!;
            return Row(
              children: [
                Expanded(
                  child: StatCard(label: 'Pria', value: _format(data.male)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(label: 'Wanita', value: _format(data.female)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    label: 'Keluarga',
                    value: _format(data.family),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        const SectionTitle(title: 'Lihat Data'),
        const SizedBox(height: 10),
        const InfoCard(
          title: 'Data Penduduk',
          description: 'Total warga 3.450 jiwa dari 1.120 keluarga.',
          icon: Icons.table_view_outlined,
        ),
        const InfoCard(
          title: 'Data Keluarga',
          description: 'Daftar keluarga berdasarkan dusun, RT, dan RW.',
          icon: Icons.home_work_outlined,
        ),
      ],
    );
  }

  static String _format(int value) {
    return value.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );
  }
}
