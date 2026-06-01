import '../models/backend_models.dart';
import '../repositories/json_backend_store.dart';

class SmartVillageBackend {
  SmartVillageBackend._();

  static final SmartVillageBackend instance = SmartVillageBackend._();

  AppUser? _currentUser;

  AppUser? get currentUser => _currentUser;

  Future<AppUser> login({
    required String account,
    required String password,
  }) async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    final users = List<Map<String, dynamic>>.from(data['users'] as List);
    final normalizedAccount = account.trim().toLowerCase();

    final rawUser = users.cast<Map<String, dynamic>?>().firstWhere((user) {
      final accountMatches =
          (user?['account'] as String? ?? '').toLowerCase() ==
          normalizedAccount;
      final nikMatches =
          (user?['identityNumber'] as String? ?? '') == account.trim();
      final passwordMatches = user?['password'] == password;
      return (accountMatches || nikMatches) && passwordMatches;
    }, orElse: () => null);

    if (rawUser == null) {
      throw BackendException(
        'Isi login salah. Pastikan ID dan kata sandi benar.',
      );
    }

    _currentUser = AppUser.fromJson(rawUser);
    return _currentUser!;
  }

  Future<AppUser> register({
    required String identityNumber,
    required String name,
    required String phoneNumber,
    required String password,
  }) async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    final users = List<Map<String, dynamic>>.from(data['users'] as List);
    final user = AppUser(
      id: _newId('user'),
      name: name.trim().isEmpty ? 'Warga Baru' : name.trim(),
      identityNumber: identityNumber.trim(),
      phoneNumber: phoneNumber.trim(),
      account: identityNumber.trim(),
      role: UserRole.citizen,
    );
    users.add(
      user.toJson(password: password.trim().isEmpty ? '123456' : password),
    );
    data['users'] = users;
    await JsonBackendStore.instance.write(data);
    _currentUser = user;
    return user;
  }

  Future<void> requestPasswordReset(String destination) async {
    await _fakeLatency();
  }

  Future<List<AppUser>> fetchUsers() async {
    final data = await JsonBackendStore.instance.read();
    return List<Map<String, dynamic>>.from(
      data['users'] as List,
    ).map(AppUser.fromJson).toList();
  }

  Future<List<ServiceStatistic>> fetchServiceStatistics() async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    return List<Map<String, dynamic>>.from(
      data['serviceStats'] as List,
    ).map(ServiceStatistic.fromJson).toList();
  }

  Future<PopulationSummary> fetchPopulationSummary() async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    return PopulationSummary.fromJson(
      data['population'] as Map<String, dynamic>,
    );
  }

  Future<void> updatePopulation(PopulationSummary summary) async {
    final data = await JsonBackendStore.instance.read();
    data['population'] = summary.toJson();
    await JsonBackendStore.instance.write(data);
  }

  Future<List<AdministrationInfo>> fetchAdministrationInfo() async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    return List<Map<String, dynamic>>.from(
      data['administration'] as List,
    ).map(AdministrationInfo.fromJson).toList();
  }

  Future<List<VillageService>> fetchServiceCatalog() async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    return List<Map<String, dynamic>>.from(
      data['serviceCatalog'] as List,
    ).map(VillageService.fromJson).toList();
  }

  Future<void> addService(String title) async {
    final data = await JsonBackendStore.instance.read();
    final services = List<Map<String, dynamic>>.from(
      data['serviceCatalog'] as List,
    );
    services.add({
      'id': _newId('srv'),
      'title': title,
      'iconKey': 'document',
      'colorHex': '0xFF0F8B8D',
    });
    data['serviceCatalog'] = services;
    await JsonBackendStore.instance.write(data);
  }

  Future<void> deleteService(String id) async {
    final data = await JsonBackendStore.instance.read();
    final services = List<Map<String, dynamic>>.from(
      data['serviceCatalog'] as List,
    );
    services.removeWhere((service) => service['id'] == id);
    data['serviceCatalog'] = services;
    await JsonBackendStore.instance.write(data);
  }

  Future<List<VillageOfficial>> fetchVillageOfficials() async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    return List<Map<String, dynamic>>.from(
      data['officials'] as List,
    ).map(VillageOfficial.fromJson).toList();
  }

  Future<void> addOfficial({required String name, required String role}) async {
    final data = await JsonBackendStore.instance.read();
    final officials = List<Map<String, dynamic>>.from(
      data['officials'] as List,
    );
    officials.add({'id': _newId('off'), 'name': name, 'role': role});
    data['officials'] = officials;
    await JsonBackendStore.instance.write(data);
  }

  Future<void> deleteOfficial(String id) async {
    final data = await JsonBackendStore.instance.read();
    final officials = List<Map<String, dynamic>>.from(
      data['officials'] as List,
    );
    officials.removeWhere((official) => official['id'] == id);
    data['officials'] = officials;
    await JsonBackendStore.instance.write(data);
  }

  Future<List<Announcement>> fetchAnnouncements() async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    return List<Map<String, dynamic>>.from(
      data['announcements'] as List,
    ).map(Announcement.fromJson).toList();
  }

  Future<void> addAnnouncement({
    required String title,
    required String description,
  }) async {
    final data = await JsonBackendStore.instance.read();
    final announcements = List<Map<String, dynamic>>.from(
      data['announcements'] as List,
    );
    announcements.add({
      'id': _newId('ann'),
      'title': title,
      'description': description,
    });
    data['announcements'] = announcements;
    await JsonBackendStore.instance.write(data);
  }

  Future<void> deleteAnnouncement(String id) async {
    final data = await JsonBackendStore.instance.read();
    final announcements = List<Map<String, dynamic>>.from(
      data['announcements'] as List,
    );
    announcements.removeWhere((announcement) => announcement['id'] == id);
    data['announcements'] = announcements;
    await JsonBackendStore.instance.write(data);
  }

  Future<String> submitComplaint({
    required String title,
    required String body,
    required String location,
  }) async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    final complaints = List<Map<String, dynamic>>.from(
      data['complaints'] as List,
    );
    final ticket = _newId('PGD');
    complaints.add({
      'id': ticket,
      'title': title,
      'body': body,
      'location': location,
      'status': 'Baru',
    });
    data['complaints'] = complaints;
    await JsonBackendStore.instance.write(data);
    return ticket;
  }

  Future<List<ComplaintRecord>> fetchComplaints() async {
    final data = await JsonBackendStore.instance.read();
    return List<Map<String, dynamic>>.from(
      data['complaints'] as List,
    ).map(ComplaintRecord.fromJson).toList();
  }

  Future<void> updateComplaintStatus(String id, String status) async {
    final data = await JsonBackendStore.instance.read();
    final complaints = List<Map<String, dynamic>>.from(
      data['complaints'] as List,
    );
    for (final complaint in complaints) {
      if (complaint['id'] == id) complaint['status'] = status;
    }
    data['complaints'] = complaints;
    await JsonBackendStore.instance.write(data);
  }

  Future<void> submitSurvey({
    required double rating,
    required String feedback,
  }) async {
    await _fakeLatency();
    final data = await JsonBackendStore.instance.read();
    final surveys = List<Map<String, dynamic>>.from(data['surveys'] as List);
    surveys.add({'id': _newId('srvy'), 'rating': rating, 'feedback': feedback});
    data['surveys'] = surveys;
    await JsonBackendStore.instance.write(data);
  }

  Future<List<SurveyRecord>> fetchSurveys() async {
    final data = await JsonBackendStore.instance.read();
    return List<Map<String, dynamic>>.from(
      data['surveys'] as List,
    ).map(SurveyRecord.fromJson).toList();
  }

  Future<void> resetDemoData() async {
    await JsonBackendStore.instance.reset();
  }

  Future<void> logout() async {
    await _fakeLatency();
    _currentUser = null;
  }

  String _newId(String prefix) {
    return '$prefix-${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<void> _fakeLatency() {
    return Future<void>.delayed(const Duration(milliseconds: 350));
  }
}

class BackendException implements Exception {
  const BackendException(this.message);

  final String message;

  @override
  String toString() => message;
}
