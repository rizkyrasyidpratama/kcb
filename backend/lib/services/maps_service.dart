import 'package:url_launcher/url_launcher.dart';

class MapsService {
  const MapsService._();

  static final Uri pringsewuVillageMapsUrl = Uri.parse(
    'https://www.google.com/maps/search/?api=1&query=Kabupaten+Pringsewu+Lampung',
  );

  static Future<bool> openVillageLocation() {
    return launchUrl(
      pringsewuVillageMapsUrl,
      mode: LaunchMode.externalApplication,
    );
  }
}
