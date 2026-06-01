import 'package:flutter/material.dart';

class IconMapper {
  const IconMapper._();

  static IconData fromKey(String key) {
    return switch (key) {
      'chart' => Icons.bar_chart,
      'contact' => Icons.contact_phone_outlined,
      'family' => Icons.family_restroom,
      'favorite' => Icons.favorite,
      'store' => Icons.storefront,
      'health' => Icons.health_and_safety,
      'school' => Icons.school,
      'support' => Icons.volunteer_activism,
      'event' => Icons.event,
      'info' => Icons.info_outline,
      _ => Icons.description_outlined,
    };
  }

  static Color colorFromHex(String value) {
    return Color(int.tryParse(value) ?? 0xFF0F8B8D);
  }
}
