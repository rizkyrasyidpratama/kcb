import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({required this.services, super.key});

  final List<ServiceMenu> services;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 14,
        crossAxisSpacing: 10,
        childAspectRatio: 0.82,
      ),
      itemBuilder: (context, index) {
        final service = services[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: service.routeBuilder),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: service.color.withAlpha(28),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: service.color.withAlpha(42)),
                ),
                child: Icon(service.icon, color: service.color, size: 30),
              ),
              const SizedBox(height: 9),
              Text(
                service.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.textDark,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                  height: 1.15,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ServiceMenuPanel extends StatelessWidget {
  const ServiceMenuPanel({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F101828),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class ServiceMenu {
  const ServiceMenu({
    required this.title,
    required this.icon,
    required this.color,
    required this.routeBuilder,
  });

  final String title;
  final IconData icon;
  final Color color;
  final WidgetBuilder routeBuilder;
}
