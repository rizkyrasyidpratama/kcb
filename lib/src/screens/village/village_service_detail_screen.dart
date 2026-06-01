import 'package:flutter/material.dart';

import 'package:smart_village_backend/models/backend_models.dart';

import '../../data/service_details.dart';
import '../../theme/app_theme.dart';
import '../../widgets/icon_mapper.dart';
import '../../widgets/simple_page.dart';

class VillageServiceDetailScreen extends StatelessWidget {
  const VillageServiceDetailScreen({required this.service, super.key});

  final VillageService service;

  @override
  Widget build(BuildContext context) {
    final detail = serviceDetails[service.id];
    final serviceColor = IconMapper.colorFromHex(service.colorHex);

    return SimplePage(
      title: service.title,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppTheme.border),
            boxShadow: const [
              BoxShadow(
                color: Color(0x120F8B8D),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: serviceColor.withAlpha(31),
                child: Icon(
                  IconMapper.fromKey(service.iconKey),
                  size: 32,
                  color: serviceColor,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      detail?.summary ??
                          '${service.title} — Informasi layanan desa.',
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        if (detail != null) ...[
          if (detail.what.isNotEmpty)
            _DetailSection(
              title: 'Apa yang disediakan',
              child: _BulletList(items: detail.what),
            ),
          if (detail.requirements.isNotEmpty)
            _DetailSection(
              title: 'Syarat & Dokumen',
              child: _BulletList(items: detail.requirements),
            ),
          if (detail.process.isNotEmpty)
            _DetailSection(
              title: 'Proses',
              child: Text(
                detail.process,
                style: const TextStyle(height: 1.6, color: AppTheme.textMuted),
              ),
            ),
          if (detail.contact.isNotEmpty)
            _DetailSection(
              title: 'Kontak',
              child: Text(
                detail.contact,
                style: const TextStyle(height: 1.6, color: AppTheme.textMuted),
              ),
            ),
          if (detail.faq.isNotEmpty)
            _DetailSection(
              title: 'FAQ singkat',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final qa in detail.faq)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            qa['Q'] ?? '',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textDark,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            qa['A'] ?? '',
                            style: const TextStyle(
                              height: 1.6,
                              color: AppTheme.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '• ',
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.5,
                    color: AppTheme.primary,
                  ),
                ),
                Expanded(
                  child: Text(
                    item,
                    style: const TextStyle(
                      height: 1.6,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
