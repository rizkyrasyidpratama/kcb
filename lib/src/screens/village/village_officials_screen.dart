import 'package:flutter/material.dart';

import 'package:smart_village_backend/models/backend_models.dart';
import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/official_tile.dart';
import '../../widgets/simple_page.dart';

class VillageOfficialsScreen extends StatelessWidget {
  const VillageOfficialsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SimplePage(
      title: 'Aparatur Desa',
      children: [
        FutureBuilder<List<VillageOfficial>>(
          future: SmartVillageBackend.instance.fetchVillageOfficials(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(height: 180, child: LoadingView());
            }

            return Column(
              children: [
                for (final official in snapshot.data!)
                  OfficialTile(name: official.name, role: official.role),
              ],
            );
          },
        ),
      ],
    );
  }
}
