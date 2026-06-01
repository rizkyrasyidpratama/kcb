import 'package:flutter/material.dart';

import 'package:smart_village_backend/models/backend_models.dart';
import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../widgets/icon_mapper.dart';
import '../../widgets/info_card.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/section_title.dart';
import '../../widgets/simple_page.dart';
import 'administration_detail_screen.dart';

class AdministrationScreen extends StatelessWidget {
  const AdministrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SimplePage(
      title: 'Administrasi',
      children: [
        const SectionTitle(title: 'Layanan'),
        const SizedBox(height: 10),
        FutureBuilder<List<AdministrationInfo>>(
          future: SmartVillageBackend.instance.fetchAdministrationInfo(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(height: 180, child: LoadingView());
            }

            return Column(
              children: [
                for (final item in snapshot.data!)
                  InfoCard(
                    title: item.title,
                    description: item.description,
                    icon: IconMapper.fromKey(item.iconKey),
                    action: Align(
                      alignment: Alignment.centerLeft,
                      child: FilledButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AdministrationDetailScreen(info: item),
                            ),
                          );
                        },
                        icon: const Icon(Icons.open_in_new),
                        label: const Text('Buka'),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
