class AiChatService {
  const AiChatService();

  Future<String> answer(String message) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final normalized = _normalize(message);

    if (normalized.isEmpty) {
      return 'Silakan ketik pertanyaan Anda tentang layanan desa, pengaduan, kependudukan, survey, atau akun.';
    }

    if (_containsAny(normalized, [
      'halo',
      'hai',
      'hi',
      'selamat pagi',
      'selamat siang',
      'selamat sore',
    ])) {
      return 'Halo! Saya asisten AI Smart Village. Apa yang ingin Anda ketahui hari ini? Misalnya, layanan administrasi, pengaduan, atau data kependudukan.';
    }

    if (_containsAny(normalized, ['terima kasih', 'makasih', 'thanks'])) {
      return 'Sama-sama! Jika masih ada yang ingin ditanyakan, silakan lanjutkan.';
    }

    if (_containsAny(normalized, ['surat domisili', 'domisili'])) {
      return 'Surat Domisili membantu mengurus keterangan tempat tinggal untuk keperluan administrasi. Siapkan KTP, KK, dan formulir permohonan. Biasanya proses selesai dalam 3–5 hari kerja.';
    }

    if (_containsAny(normalized, [
      'kartu keluarga',
      'kk',
      'kartu keluarga baru',
      'ubah kk',
    ])) {
      return 'Untuk Kartu Keluarga, desa melayani pembuatan baru serta perubahan anggota keluarga. Bawa fotokopi KTP kepala keluarga dan dokumen pendukung seperti akta kelahiran atau surat nikah.';
    }

    if (_containsAny(normalized, ['surat nikah', 'nikah', 'pernikahan'])) {
      return 'Layanan Surat Nikah membantu mempersiapkan dokumen pernikahan. Umumnya diperlukan surat pengantar RT/RW dan fotokopi KTP kedua mempelai.';
    }

    if (_containsAny(normalized, [
      'umkm',
      'usaha desa',
      'usaha',
      'wirausaha',
    ])) {
      return 'UMKM Desa memberikan informasi pendaftaran usaha desa dan dukungan promosi. Siapkan data usaha dan identitas pelaku usaha untuk pencatatan resmi.';
    }

    if (_containsAny(normalized, [
      'kesehatan',
      'puskesmas',
      'posyandu',
      'imunisasi',
    ])) {
      return 'Layanan Kesehatan mencakup informasi imunisasi, rujukan puskesmas, dan layanan kesehatan dasar. Hubungi petugas kesehatan desa untuk jadwal dan persyaratan.';
    }

    if (_containsAny(normalized, [
      'pendidikan',
      'sekolah',
      'beasiswa',
      'pelajar',
    ])) {
      return 'Layanan Pendidikan menyediakan informasi pendaftaran sekolah dan program beasiswa lokal. Biasanya diperlukan akta kelahiran dan KTP orangtua.';
    }

    if (_containsAny(normalized, ['bantuan sosial', 'bansos', 'sosial'])) {
      return 'Bantuan Sosial desa mencakup pendaftaran program bantuan dan verifikasi kelayakan keluarga. Siapkan data keluarga dan dokumen pendapatan untuk proses verifikasi.';
    }

    if (_containsAny(normalized, [
      'agenda desa',
      'agenda',
      'musyawarah',
      'kegiatan desa',
    ])) {
      return 'Agenda Desa menampilkan jadwal kegiatan, musyawarah, dan pengumuman penting. Periksa menu Agenda Desa untuk melihat kegiatan terbaru.';
    }

    if (_containsAny(normalized, [
      'pengaduan',
      'lapor',
      'jalan rusak',
      'sampah',
      'pohon tumbang',
      'banjir',
    ])) {
      return 'Untuk pengaduan, buka menu Pengaduan Masyarakat dan isi judul serta kronologi secara jelas. Sertakan lokasi agar petugas dapat menindaklanjuti dengan lebih cepat.';
    }

    if (_containsAny(normalized, [
      'password',
      'login',
      'akun',
      'lupa password',
    ])) {
      return 'Jika mengalami masalah akun, gunakan fitur Lupa Password di halaman login. Untuk demo, akun admin/admin123 dan warga/warga123 tersedia.';
    }

    if (_containsAny(normalized, [
      'peta',
      'lokasi',
      'maps',
      'alamat',
      'rute',
    ])) {
      return 'Informasi lokasi desa berada di menu Peta Desa. Gunakan fitur peta untuk melihat arah dan rute menuju kantor desa atau fasilitas penting.';
    }

    if (_containsAny(normalized, [
      'penduduk',
      'warga',
      'keluarga',
      'statistik',
    ])) {
      return 'Data kependudukan bisa dilihat di menu Kependudukan, termasuk jumlah pria, wanita, dan keluarga.';
    }

    if (_containsAny(normalized, [
      'survey',
      'kepuasan',
      'evaluasi',
      'kuesioner',
    ])) {
      return 'Survey desa ada di menu Survey. Jawaban Anda akan membantu desa meningkatkan pelayanan dan merencanakan program baru.';
    }

    final suggestions = [
      'Coba tanya: Bagaimana cara membuat pengaduan?',
      'atau: Bagaimana mengurus KK?',
      'atau: Apa saja layanan UMKM desa?',
    ].join(' ');

    return 'Saya asisten Smart Village. Saya bisa membantu soal administrasi, pengaduan, kependudukan, survey, akun, dan lokasi desa. $suggestions';
  }

  String _normalize(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  bool _containsAny(String source, List<String> keywords) {
    return keywords.any(source.contains);
  }
}
