import 'package:flutter/material.dart';

import 'package:smart_village_backend/models/backend_models.dart';
import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_snack.dart';
import '../../widgets/icon_mapper.dart';
import '../../widgets/info_card.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/official_tile.dart';
import '../../widgets/stat_card.dart';
import '../auth/login_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _serviceController = TextEditingController();
  final _officialNameController = TextEditingController();
  final _officialRoleController = TextEditingController();
  final _announcementTitleController = TextEditingController();
  final _announcementDescriptionController = TextEditingController();
  final _maleController = TextEditingController();
  final _femaleController = TextEditingController();
  final _familyController = TextEditingController();
  int _refreshToken = 0;

  @override
  void dispose() {
    _serviceController.dispose();
    _officialNameController.dispose();
    _officialRoleController.dispose();
    _announcementTitleController.dispose();
    _announcementDescriptionController.dispose();
    _maleController.dispose();
    _femaleController.dispose();
    _familyController.dispose();
    super.dispose();
  }

  void _refresh() => setState(() => _refreshToken++);

  Future<void> _addService() async {
    final title = _serviceController.text.trim();
    if (title.isEmpty) return;
    await SmartVillageBackend.instance.addService(title);
    _serviceController.clear();
    _refresh();
  }

  Future<void> _addOfficial() async {
    final name = _officialNameController.text.trim();
    final role = _officialRoleController.text.trim();
    if (name.isEmpty || role.isEmpty) return;
    await SmartVillageBackend.instance.addOfficial(name: name, role: role);
    _officialNameController.clear();
    _officialRoleController.clear();
    _refresh();
  }

  Future<void> _addAnnouncement() async {
    final title = _announcementTitleController.text.trim();
    final description = _announcementDescriptionController.text.trim();
    if (title.isEmpty || description.isEmpty) return;
    await SmartVillageBackend.instance.addAnnouncement(
      title: title,
      description: description,
    );
    _announcementTitleController.clear();
    _announcementDescriptionController.clear();
    _refresh();
  }

  Future<void> _savePopulation() async {
    await SmartVillageBackend.instance.updatePopulation(
      PopulationSummary(
        male: int.tryParse(_maleController.text) ?? 0,
        female: int.tryParse(_femaleController.text) ?? 0,
        family: int.tryParse(_familyController.text) ?? 0,
      ),
    );
    if (!mounted) return;
    showAppSnack(context, 'Data kependudukan diperbarui.');
    _refresh();
  }

  Future<void> _logout() async {
    await SmartVillageBackend.instance.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Dashboard Admin'),
          actions: [
            IconButton(
              tooltip: 'Reset data demo',
              onPressed: () async {
                await SmartVillageBackend.instance.resetDemoData();
                _refresh();
              },
              icon: const Icon(Icons.restart_alt),
            ),
            IconButton(
              tooltip: 'Keluar',
              onPressed: _logout,
              icon: const Icon(Icons.logout),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.dashboard_outlined), text: 'Overview'),
              Tab(icon: Icon(Icons.design_services_outlined), text: 'Layanan'),
              Tab(icon: Icon(Icons.people_outline), text: 'Aparatur'),
              Tab(icon: Icon(Icons.campaign_outlined), text: 'Info'),
              Tab(icon: Icon(Icons.groups_outlined), text: 'Warga'),
              Tab(icon: Icon(Icons.report_outlined), text: 'Laporan'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _OverviewTab(refreshToken: _refreshToken),
            _ServicesTab(
              refreshToken: _refreshToken,
              controller: _serviceController,
              onAdd: _addService,
              onRefresh: _refresh,
            ),
            _OfficialsTab(
              refreshToken: _refreshToken,
              nameController: _officialNameController,
              roleController: _officialRoleController,
              onAdd: _addOfficial,
              onRefresh: _refresh,
            ),
            _AnnouncementsTab(
              refreshToken: _refreshToken,
              titleController: _announcementTitleController,
              descriptionController: _announcementDescriptionController,
              onAdd: _addAnnouncement,
              onRefresh: _refresh,
            ),
            _PopulationTab(
              refreshToken: _refreshToken,
              maleController: _maleController,
              femaleController: _femaleController,
              familyController: _familyController,
              onSave: _savePopulation,
            ),
            _ReportsTab(refreshToken: _refreshToken, onRefresh: _refresh),
          ],
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({required this.refreshToken});

  final int refreshToken;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      key: ValueKey(refreshToken),
      future: Future.wait([
        SmartVillageBackend.instance.fetchUsers(),
        SmartVillageBackend.instance.fetchServiceCatalog(),
        SmartVillageBackend.instance.fetchComplaints(),
        SmartVillageBackend.instance.fetchSurveys(),
      ]),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const LoadingView();
        final data = snapshot.data!;
        final users = data[0] as List<AppUser>;
        final services = data[1] as List<VillageService>;
        final complaints = data[2] as List<ComplaintRecord>;
        final surveys = data[3] as List<SurveyRecord>;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _AdminHero(),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: StatCard(label: 'User', value: '${users.length}'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    label: 'Layanan',
                    value: '${services.length}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    label: 'Pengaduan',
                    value: '${complaints.length}',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(label: 'Survey', value: '${surveys.length}'),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _AdminHero extends StatelessWidget {
  const _AdminHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.admin_panel_settings, color: AppTheme.primary),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              'Kelola data desa, layanan, warga, aparatur, pengaduan, dan survey dari satu dashboard.',
              style: TextStyle(color: Colors.white, height: 1.35),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServicesTab extends StatelessWidget {
  const _ServicesTab({
    required this.refreshToken,
    required this.controller,
    required this.onAdd,
    required this.onRefresh,
  });

  final int refreshToken;
  final TextEditingController controller;
  final VoidCallback onAdd;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InlineForm(
          controller: controller,
          label: 'Nama layanan baru',
          buttonLabel: 'Tambah Layanan',
          onSubmit: onAdd,
        ),
        const SizedBox(height: 16),
        FutureBuilder<List<VillageService>>(
          key: ValueKey(refreshToken),
          future: SmartVillageBackend.instance.fetchServiceCatalog(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const LoadingView();
            return Column(
              children: [
                for (final service in snapshot.data!)
                  InfoCard(
                    title: service.title,
                    description: 'ID: ${service.id}',
                    icon: IconMapper.fromKey(service.iconKey),
                    action: Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () async {
                          await SmartVillageBackend.instance.deleteService(
                            service.id,
                          );
                          onRefresh();
                        },
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Hapus'),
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

class _OfficialsTab extends StatelessWidget {
  const _OfficialsTab({
    required this.refreshToken,
    required this.nameController,
    required this.roleController,
    required this.onAdd,
    required this.onRefresh,
  });

  final int refreshToken;
  final TextEditingController nameController;
  final TextEditingController roleController;
  final VoidCallback onAdd;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'Nama aparatur'),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: roleController,
          decoration: const InputDecoration(labelText: 'Jabatan'),
        ),
        const SizedBox(height: 10),
        FilledButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add),
          label: const Text('Tambah Aparatur'),
        ),
        const SizedBox(height: 16),
        FutureBuilder<List<VillageOfficial>>(
          key: ValueKey(refreshToken),
          future: SmartVillageBackend.instance.fetchVillageOfficials(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const LoadingView();
            return Column(
              children: [
                for (final official in snapshot.data!)
                  Column(
                    children: [
                      OfficialTile(name: official.name, role: official.role),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () async {
                            await SmartVillageBackend.instance.deleteOfficial(
                              official.id,
                            );
                            onRefresh();
                          },
                          icon: const Icon(Icons.delete_outline),
                          label: const Text('Hapus'),
                        ),
                      ),
                    ],
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _AnnouncementsTab extends StatelessWidget {
  const _AnnouncementsTab({
    required this.refreshToken,
    required this.titleController,
    required this.descriptionController,
    required this.onAdd,
    required this.onRefresh,
  });

  final int refreshToken;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final VoidCallback onAdd;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: titleController,
          decoration: const InputDecoration(labelText: 'Judul info'),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: descriptionController,
          maxLines: 3,
          decoration: const InputDecoration(labelText: 'Isi info'),
        ),
        const SizedBox(height: 10),
        FilledButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add),
          label: const Text('Tambah Info'),
        ),
        const SizedBox(height: 16),
        FutureBuilder<List<Announcement>>(
          key: ValueKey(refreshToken),
          future: SmartVillageBackend.instance.fetchAnnouncements(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const LoadingView();
            return Column(
              children: [
                for (final item in snapshot.data!)
                  InfoCard(
                    title: item.title,
                    description: item.description,
                    icon: Icons.campaign_outlined,
                    action: Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () async {
                          await SmartVillageBackend.instance.deleteAnnouncement(
                            item.id,
                          );
                          onRefresh();
                        },
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Hapus'),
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

class _PopulationTab extends StatelessWidget {
  const _PopulationTab({
    required this.refreshToken,
    required this.maleController,
    required this.femaleController,
    required this.familyController,
    required this.onSave,
  });

  final int refreshToken;
  final TextEditingController maleController;
  final TextEditingController femaleController;
  final TextEditingController familyController;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PopulationSummary>(
      key: ValueKey(refreshToken),
      future: SmartVillageBackend.instance.fetchPopulationSummary(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const LoadingView();
        final data = snapshot.data!;
        maleController.text = '${data.male}';
        femaleController.text = '${data.female}';
        familyController.text = '${data.family}';
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: StatCard(label: 'Pria', value: '${data.male}'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(label: 'Wanita', value: '${data.female}'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            StatCard(label: 'Keluarga', value: '${data.family}'),
            const SizedBox(height: 16),
            TextField(
              controller: maleController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Jumlah pria'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: femaleController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Jumlah wanita'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: familyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Jumlah keluarga'),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: onSave,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Simpan Data'),
            ),
          ],
        );
      },
    );
  }
}

class _ReportsTab extends StatelessWidget {
  const _ReportsTab({required this.refreshToken, required this.onRefresh});

  final int refreshToken;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      key: ValueKey(refreshToken),
      future: Future.wait([
        SmartVillageBackend.instance.fetchComplaints(),
        SmartVillageBackend.instance.fetchSurveys(),
        SmartVillageBackend.instance.fetchUsers(),
      ]),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const LoadingView();
        final complaints = snapshot.data![0] as List<ComplaintRecord>;
        final surveys = snapshot.data![1] as List<SurveyRecord>;
        final users = snapshot.data![2] as List<AppUser>;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Pengaduan Masuk',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            if (complaints.isEmpty)
              const InfoCard(
                title: 'Belum ada pengaduan',
                description: 'Pengaduan warga akan tampil di sini.',
                icon: Icons.inbox_outlined,
              ),
            for (final complaint in complaints)
              InfoCard(
                title: complaint.title,
                description:
                    '${complaint.body}\nLokasi: ${complaint.location}\nStatus: ${complaint.status}',
                icon: Icons.report_outlined,
                action: Wrap(
                  spacing: 8,
                  children: [
                    for (final status in ['Baru', 'Diproses', 'Selesai'])
                      ActionChip(
                        label: Text(status),
                        onPressed: () async {
                          await SmartVillageBackend.instance
                              .updateComplaintStatus(complaint.id, status);
                          onRefresh();
                        },
                      ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            const Text(
              'Survey Layanan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            for (final survey in surveys)
              InfoCard(
                title: 'Rating ${survey.rating.toStringAsFixed(0)}/5',
                description: survey.feedback.isEmpty
                    ? 'Tidak ada catatan tambahan.'
                    : survey.feedback,
                icon: Icons.rate_review_outlined,
              ),
            const SizedBox(height: 16),
            const Text(
              'User Terdaftar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            for (final user in users)
              ListTile(
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                leading: Icon(
                  user.isAdmin ? Icons.admin_panel_settings : Icons.person,
                ),
                title: Text(user.name),
                subtitle: Text('${user.account} - ${user.role.name}'),
              ),
          ],
        );
      },
    );
  }
}

class _InlineForm extends StatelessWidget {
  const _InlineForm({
    required this.controller,
    required this.label,
    required this.buttonLabel,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final String label;
  final String buttonLabel;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(labelText: label),
        ),
        const SizedBox(height: 10),
        FilledButton.icon(
          onPressed: onSubmit,
          icon: const Icon(Icons.add),
          label: Text(buttonLabel),
        ),
      ],
    );
  }
}
