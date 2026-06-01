import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CompactMenuGrid extends StatelessWidget {
  const CompactMenuGrid({
    required this.items,
    this.crossAxisCount = 4,
    super.key,
  });

  final List<CompactMenuItem> items;
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 14,
        crossAxisSpacing: 10,
        childAspectRatio: 0.82,
      ),
      itemBuilder: (context, index) => _CompactMenuTile(item: items[index]),
    );
  }
}

class CompactMenuItem {
  const CompactMenuItem({
    required this.label,
    required this.icon,
    required this.color,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
}

class _CompactMenuTile extends StatelessWidget {
  const _CompactMenuTile({required this.item});

  final CompactMenuItem item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: item.color.withAlpha(28),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: item.color.withAlpha(42)),
            ),
            child: Icon(item.icon, color: item.color, size: 29),
          ),
          const SizedBox(height: 9),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              item.label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textDark,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
