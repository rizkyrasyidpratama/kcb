import 'package:flutter/material.dart';

import 'package:smart_village_backend/models/backend_models.dart';

import '../../widgets/icon_mapper.dart';
import '../../widgets/simple_page.dart';

class AdministrationDetailScreen extends StatelessWidget {
  const AdministrationDetailScreen({required this.info, super.key});

  final AdministrationInfo info;

  @override
  Widget build(BuildContext context) {
    return SimplePage(
      title: info.title,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: IconMapper.colorFromHex('0xFFE0F2F1'),
              child: Icon(
                IconMapper.fromKey(info.iconKey),
                size: 30,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                info.description,
                style: const TextStyle(fontSize: 16, height: 1.4),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back),
          label: const Text('Kembali'),
        ),
      ],
    );
  }
}
