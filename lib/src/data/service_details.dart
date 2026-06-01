class ServiceDetail {
  const ServiceDetail({
    required this.summary,
    this.what = const [],
    this.requirements = const [],
    this.process = '',
    this.contact = '',
    this.faq = const [],
    this.links = const [],
  });

  final String summary;
  final List<String> what;
  final List<String> requirements;
  final String process;
  final String contact;
  final List<Map<String, String>> faq;
  final List<Map<String, String>> links;
}

const Map<String, ServiceDetail> serviceDetails = {
  'srv-001': ServiceDetail(
    summary:
        'Surat Domisili untuk keperluan administrasi seperti pendaftaran, legalitas usaha, dan kepentingan resmi lainnya.',
    what: [
      'Menerbitkan surat keterangan domisili',
      'Digunakan untuk pendaftaran alamat dan keperluan perizinan',
    ],
    requirements: ['Fotokopi KTP', 'Fotokopi KK', 'Formulir permohonan'],
    process:
        'Ajukan permohonan online atau ke kantor desa → Verifikasi berkas oleh aparatur → Cetak dan serahkan surat.',
    contact: 'Kasi Pelayanan - Kantor Desa, WA: 0812-3456-7890',
    faq: [
      {'Q': 'Berapa lama prosesnya?', 'A': 'Biasanya 3–5 hari kerja.'},
      {
        'Q': 'Biaya?',
        'A': 'Layanan ini umumnya gratis kecuali biaya administrasi cetak.',
      },
    ],
    links: [
      {'Panduan': '#'},
    ],
  ),
  'srv-002': ServiceDetail(
    summary:
        'Pembuatan dan pembaruan Kartu Keluarga (KK) untuk pencatatan keluarga.',
    what: ['Pembuatan KK baru', 'Perubahan data anggota keluarga'],
    requirements: [
      'Fotokopi KTP kepala keluarga',
      'Fotokopi KK lama (jika perubahan)',
    ],
    process: 'Kumpulkan dokumen → Verifikasi → Cetak KK baru.',
    contact: 'Kaur Kependudukan - Kantor Desa',
    faq: [
      {
        'Q': 'Perubahan harus ke kantor?',
        'A':
            'Beberapa perubahan dapat diajukan online, tapi verifikasi fisik tetap diperlukan.',
      },
    ],
    links: [],
  ),
  'srv-003': ServiceDetail(
    summary:
        'Pelayanan administrasi terkait pernikahan seperti akta nikah atau surat keterangan.',
    what: ['Penerbitan surat nikah', 'Informasi persyaratan pernikahan'],
    requirements: ['Surat pengantar RT/RW', 'Fotokopi KTP kedua mempelai'],
    process: 'Daftar → Verifikasi dokumen → Penerbitan surat.',
    contact: 'Kantor Urusan Agama / Kantor Desa',
    faq: [],
    links: [],
  ),
  'srv-004': ServiceDetail(
    summary:
        'Informasi dan dukungan untuk pelaku UMKM desa, termasuk pendaftaran dan promosi produk lokal.',
    what: ['Pendaftaran UMKM', 'Pelatihan dan bantuan akses pasar'],
    requirements: ['Identitas pelaku usaha', 'Deskripsi usaha'],
    process: 'Registrasi → Pendampingan → Pencatatan di database desa.',
    contact: 'Bidang UMKM - Kantor Desa',
    faq: [],
    links: [],
  ),
  'srv-005': ServiceDetail(
    summary:
        'Layanan kesehatan dasar yang bekerja sama dengan puskesmas setempat.',
    what: ['Informasi imunisasi', 'Rujukan ke puskesmas'],
    requirements: ['Kartu Identitas'],
    process: 'Konsultasi → Rujukan bila perlu.',
    contact: 'Petugas Kesehatan Desa / Puskesmas',
    faq: [],
    links: [],
  ),
  'srv-006': ServiceDetail(
    summary:
        'Layanan pendidikan desa: informasi sekolah, beasiswa, dan administrasi pendidikan.',
    what: ['Informasi pendaftaran sekolah', 'Informasi beasiswa lokal'],
    requirements: ['Akte kelahiran / KTP orangtua'],
    process:
        'Permohonan → Verifikasi → Tindak lanjut sesuai kebijakan sekolah.',
    contact: 'Bidang Pendidikan - Kantor Desa',
    faq: [],
    links: [],
  ),
  'srv-007': ServiceDetail(
    summary:
        'Bantuan sosial untuk keluarga yang memenuhi kriteria, termasuk informasi program dan cara mengajukan.',
    what: ['Pendaftaran bantuan', 'Verifikasi kelayakan'],
    requirements: ['Data keluarga', 'Dokumen pendukung pendapatan'],
    process: 'Daftar → Verifikasi tim kelurahan → Pendistribusian bantuan.',
    contact: 'Kaur Kesejahteraan - Kantor Desa',
    faq: [],
    links: [],
  ),
  'srv-008': ServiceDetail(
    summary:
        'Agenda desa: jadwal kegiatan, musyawarah, dan pengumuman penting.',
    what: ['Jadwal kegiatan', 'Informasi rapat terbuka'],
    requirements: [],
    process: 'Pengumuman oleh kantor desa → Partisipasi warga.',
    contact: 'Sekretaris Desa',
    faq: [],
    links: [],
  ),
};
