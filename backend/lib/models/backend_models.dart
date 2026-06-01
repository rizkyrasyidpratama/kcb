enum UserRole { citizen, admin }

class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.identityNumber,
    required this.phoneNumber,
    required this.account,
    required this.role,
  });

  final String id;
  final String name;
  final String identityNumber;
  final String phoneNumber;
  final String account;
  final UserRole role;

  bool get isAdmin => role == UserRole.admin;

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] as String,
      name: json['name'] as String,
      identityNumber: json['identityNumber'] as String,
      phoneNumber: json['phoneNumber'] as String,
      account: json['account'] as String,
      role: _roleFromString(json['role'] as String? ?? 'citizen'),
    );
  }

  Map<String, dynamic> toJson({String? password}) {
    final json = {
      'id': id,
      'name': name,
      'identityNumber': identityNumber,
      'phoneNumber': phoneNumber,
      'account': account,
      'role': role.name,
    };
    if (password != null) {
      json['password'] = password;
    }
    return json;
  }

  static UserRole _roleFromString(String value) {
    return value == 'admin' ? UserRole.admin : UserRole.citizen;
  }
}

class ServiceStatistic {
  const ServiceStatistic({required this.label, required this.value});

  final String label;
  final String value;

  factory ServiceStatistic.fromJson(Map<String, dynamic> json) {
    return ServiceStatistic(
      label: json['label'] as String,
      value: json['value'] as String,
    );
  }
}

class PopulationSummary {
  const PopulationSummary({
    required this.male,
    required this.female,
    required this.family,
  });

  final int male;
  final int female;
  final int family;

  int get total => male + female;

  factory PopulationSummary.fromJson(Map<String, dynamic> json) {
    return PopulationSummary(
      male: json['male'] as int,
      female: json['female'] as int,
      family: json['family'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {'male': male, 'female': female, 'family': family};
  }
}

class VillageOfficial {
  const VillageOfficial({
    required this.id,
    required this.name,
    required this.role,
  });

  final String id;
  final String name;
  final String role;

  factory VillageOfficial.fromJson(Map<String, dynamic> json) {
    return VillageOfficial(
      id: json['id'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'role': role};
  }
}

class AdministrationInfo {
  const AdministrationInfo({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
  });

  final String id;
  final String title;
  final String description;
  final String iconKey;

  factory AdministrationInfo.fromJson(Map<String, dynamic> json) {
    return AdministrationInfo(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      iconKey: json['iconKey'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'iconKey': iconKey,
    };
  }
}

class VillageService {
  const VillageService({
    required this.id,
    required this.title,
    required this.iconKey,
    required this.colorHex,
  });

  final String id;
  final String title;
  final String iconKey;
  final String colorHex;

  factory VillageService.fromJson(Map<String, dynamic> json) {
    return VillageService(
      id: json['id'] as String,
      title: json['title'] as String,
      iconKey: json['iconKey'] as String,
      colorHex: json['colorHex'] as String? ?? '0xFF0F8B8D',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'iconKey': iconKey, 'colorHex': colorHex};
  }
}

class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.description,
  });

  final String id;
  final String title;
  final String description;

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'description': description};
  }
}

class ComplaintRecord {
  const ComplaintRecord({
    required this.id,
    required this.title,
    required this.body,
    required this.location,
    required this.status,
  });

  final String id;
  final String title;
  final String body;
  final String location;
  final String status;

  factory ComplaintRecord.fromJson(Map<String, dynamic> json) {
    return ComplaintRecord(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      location: json['location'] as String,
      status: json['status'] as String? ?? 'Baru',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'location': location,
      'status': status,
    };
  }
}

class SurveyRecord {
  const SurveyRecord({
    required this.id,
    required this.rating,
    required this.feedback,
  });

  final String id;
  final double rating;
  final String feedback;

  factory SurveyRecord.fromJson(Map<String, dynamic> json) {
    return SurveyRecord(
      id: json['id'] as String,
      rating: (json['rating'] as num).toDouble(),
      feedback: json['feedback'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'rating': rating, 'feedback': feedback};
  }
}
