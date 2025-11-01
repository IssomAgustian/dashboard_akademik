class MataKuliah {
  final String kode;
  final String nama;
  final int sks;
  final String dosen;
  final String hpDosen;
  final String hari;
  final String jamMulai;
  final String jamSelesai;
  final String ruang;
  final String kelas;
  final int hadir;
  final int absen;
  final int izin;
  final int sakit;

  MataKuliah({
    required this.kode,
    required this.nama,
    required this.sks,
    required this.dosen,
    required this.hpDosen,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.ruang,
    required this.kelas,
    this.hadir = 0,
    this.absen = 0,
    this.izin = 0,
    this.sakit = 0,
  });

  String get waktu => '$jamMulai - $jamSelesai';
  String get lokasiLengkap => '$ruang, Kampus 2 Jl. Raya Gelam No. 250 Candi - Sidoarjo';
  int get totalPertemuan => hadir + absen + izin + sakit;
  double get persentaseKehadiran => totalPertemuan > 0 ? (hadir / totalPertemuan) * 100 : 0;
}

// Data dummy mata kuliah semester 7
final List<MataKuliah> mataKuliahSemester7 = [
  MataKuliah(
    kode: 'INF23751',
    nama: 'DESAIN DAN APLIKASI MULTIMEDIA',
    sks: 3,
    dosen: 'Cindy Taurusta, S.ST, MT.',
    hpDosen: '628563357629',
    hari: 'KAMIS',
    jamMulai: '07:00',
    jamSelesai: '09:20',
    ruang: 'GKB 5.403 Ruang Kelas',
    kelas: 'A1',
    hadir: 3,
    absen: 1,
    izin: 0,
    sakit: 0,
  ),
  MataKuliah(
    kode: 'INF23748',
    nama: 'WEB DAN TEXT MINING',
    sks: 3,
    dosen: 'Yulian Findawati, ST., M.MT.',
    hpDosen: '6288103639057',
    hari: 'SENIN',
    jamMulai: '10:20',
    jamSelesai: '12:50',
    ruang: 'GKB 5.403 Ruang Kelas',
    kelas: 'A1',
    hadir: 4,
    absen: 1,
    izin: 0,
    sakit: 0,
  ),
  MataKuliah(
    kode: 'INF23749',
    nama: 'ETICHAL HACKING',
    sks: 3,
    dosen: 'Azmuri Wahyu Azinar, ST., M.Comp.',
    hpDosen: '628585011995',
    hari: 'KAMIS',
    jamMulai: '10:20',
    jamSelesai: '12:50',
    ruang: 'GKB 5.404 Ruang Kelas',
    kelas: 'A2',
    hadir: 4,
    absen: 0,
    izin: 0,
    sakit: 0,
  ),
  MataKuliah(
    kode: 'INF23634',
    nama: 'PENGOLAHAN CITRA DIGITAL',
    sks: 3,
    dosen: 'Suhandro Busono, S.ST., M.Kom.',
    hpDosen: '628923099901',
    hari: 'KAMIS',
    jamMulai: '14:50',
    jamSelesai: '17:10',
    ruang: 'GKB 5.404 Ruang Kelas',
    kelas: 'A2',
    hadir: 5,
    absen: 0,
    izin: 0,
    sakit: 0,
  ),
  MataKuliah(
    kode: 'INF23531',
    nama: 'PEMROGRAMAN MOBILE',
    sks: 3,
    dosen: 'Moch. Fauzan, S.Kom., M.Kom',
    hpDosen: '628579082357',
    hari: 'SENIN',
    jamMulai: '14:50',
    jamSelesai: '17:10',
    ruang: 'Lab. Sistem Cerdas, Laboratorium Conter K2',
    kelas: 'A2',
    hadir: 4,
    absen: 0,
    izin: 0,
    sakit: 0,
  ),
  MataKuliah(
    kode: 'INF23852',
    nama: 'SKRIPSI',
    sks: 6,
    dosen: 'Tim Dosen Pembimbing',
    hpDosen: '-',
    hari: 'Fleksibel',
    jamMulai: '-',
    jamSelesai: '-',
    ruang: 'Sesuai Jadwal Bimbingan',
    kelas: '-',
    hadir: 0,
    absen: 0,
    izin: 0,
    sakit: 0,
  ),
];