import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../../widgets/info_card.dart';
import '../../widgets/section_title.dart';

class VillageProfileScreen extends StatelessWidget {
  const VillageProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Desa')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: const [
          _ProfileHero(),
          SizedBox(height: 16),
          _ProfileStats(),
          SizedBox(height: 22),
          SectionTitle(title: 'Tentang Desa'),
          SizedBox(height: 10),
          InfoCard(
            title: 'Desa Digital Pringsewu',
            description:
                'Pusat layanan desa yang menghubungkan warga dengan '
                'administrasi, informasi publik, pengaduan, survey, dan data '
                'kependudukan secara cepat dan transparan.',
            icon: Icons.account_balance_outlined,
          ),
          InfoCard(
            title: 'Fokus Pelayanan',
            description:
                'Mempercepat proses surat, membuka akses informasi, '
                'menguatkan data warga, dan meningkatkan respons aparatur desa.',
            icon: Icons.handshake_outlined,
          ),
          SizedBox(height: 10),
          SectionTitle(title: 'Potensi Desa'),
          SizedBox(height: 10),
          _PotentialGrid(),
          SizedBox(height: 22),
          SectionTitle(title: 'Informasi Wilayah'),
          SizedBox(height: 10),
          InfoCard(
            title: 'Kabupaten Pringsewu, Lampung',
            description:
                'Wilayah dengan potensi pertanian, UMKM, pendidikan, '
                'dan kegiatan masyarakat yang terus didukung lewat layanan '
                'berbasis data.',
            icon: Icons.place_outlined,
          ),
        ],
      ),
    );
  }
}

class _ProfileHero extends StatelessWidget {
  const _ProfileHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x240F8B8D),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(Icons.location_city, color: AppTheme.primary, size: 32),
          ),
          SizedBox(height: 16),
          Text(
            'Smart Village Pringsewu',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w900,
              height: 1.1,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Profil desa, layanan publik, potensi wilayah, dan data dasar dalam satu kanal resmi.',
            style: TextStyle(color: Colors.white, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _ProfileStats extends StatelessWidget {
  const _ProfileStats();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _MiniStat(value: '3.450', label: 'Penduduk'),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _MiniStat(value: '1.120', label: 'Keluarga'),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _MiniStat(value: '8', label: 'Layanan'),
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _PotentialGrid extends StatelessWidget {
  const _PotentialGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.45,
      children: const [
        _PotentialTile(icon: Icons.eco_outlined, title: 'Pertanian'),
        _PotentialTile(icon: Icons.storefront, title: 'UMKM'),
        _PotentialTile(icon: Icons.school_outlined, title: 'Pendidikan'),
        _PotentialTile(icon: Icons.groups_outlined, title: 'Komunitas'),
      ],
    );
  }
}

class _PotentialTile extends StatelessWidget {
  const _PotentialTile({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFE0F2F1),
            child: Icon(icon, color: AppTheme.primary),
          ),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textDark,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
