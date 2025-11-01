class Mahasiswa {
  final String nama;
  final String nim;
  final String prodi;
  final String fakultas;
  final String tahunAkademik;
  final int semester;
  final String status;
  final int totalSks;
  final double ipk;
  final String email;
  final String noHp;
  final String? fotoProfil;

  Mahasiswa({
    required this.nama,
    required this.nim,
    required this.prodi,
    required this.fakultas,
    required this.tahunAkademik,
    required this.semester,
    required this.status,
    required this.totalSks,
    required this.ipk,
    required this.email,
    required this.noHp,
    this.fotoProfil,
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(
      nama: json['nama'],
      nim: json['nim'],
      prodi: json['prodi'],
      fakultas: json['fakultas'],
      tahunAkademik: json['tahunAkademik'],
      semester: json['semester'],
      status: json['status'],
      totalSks: json['totalSks'],
      ipk: json['ipk'],
      email: json['email'],
      noHp: json['noHp'],
      fotoProfil: json['fotoProfil'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'nim': nim,
      'prodi': prodi,
      'fakultas': fakultas,
      'tahunAkademik': tahunAkademik,
      'semester': semester,
      'status': status,
      'totalSks': totalSks,
      'ipk': ipk,
      'email': email,
      'noHp': noHp,
      'fotoProfil': fotoProfil,
    };
  }
}

// Data dummy mahasiswa
final mahasiswaDummy = Mahasiswa(
  nama: 'Safira Saputri Septian',
  nim: '21892669008',
  prodi: 'Teknik Informatika',
  fakultas: 'SAINS DAN TEKNOLOGI',
  tahunAkademik: '2022 - 2026',
  semester: 7,
  status: 'Aktif',
  totalSks: 125,
  ipk: 3.86,
  email: 'safira.septian@gmail.umsida.ac.id',
  noHp: '081234567890',
  fotoProfil: 'assets/images/profile.jpg',
);

class MataKuliahTranskrip {
  final String kode;
  final String nama;
  final int sks;
  final String nilai;

  MataKuliahTranskrip({
    required this.kode,
    required this.nama,
    required this.sks,
    required this.nilai,
  });
}

// Data transkrip lengkap sesuai gambar
final List<MataKuliahTranskrip> dataTranskrip = [
  MataKuliahTranskrip(kode: 'INF19101', nama: 'PANCASILA', sks: 2, nilai: 'A-'),
  MataKuliahTranskrip(
    kode: 'INF19102',
    nama: 'BAHASA INGGRIS',
    sks: 2,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19103',
    nama: 'KEMAHASISAAN DAN KEIMANAN',
    sks: 2,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19104',
    nama: 'PENGANTAR TEKNOLOGI INFORMASI',
    sks: 3,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(kode: 'INF19105', nama: 'KALKULUS', sks: 3, nilai: 'A-'),
  MataKuliahTranskrip(
    kode: 'INF19106',
    nama: 'ALGORITMA DAN PEMROGRAMAN',
    sks: 4,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19107',
    nama: 'SISTEM DIGITAL',
    sks: 4,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19208',
    nama: 'IBADAH, AKHLAK DAN MUAMALAH',
    sks: 2,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19209',
    nama: 'BAHASA INDONESIA',
    sks: 2,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19210',
    nama: 'ALGORITMA DAN STRUKTUR DATA',
    sks: 4,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19211',
    nama: 'ARSITEKTUR DAN ORGANISASI KOMPUTER',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19212',
    nama: 'MATEMATIKA DISKRIT',
    sks: 3,
    nilai: 'B',
  ),
  MataKuliahTranskrip(kode: 'INF19213', nama: 'BASIS DATA', sks: 4, nilai: 'A'),
  MataKuliahTranskrip(
    kode: 'INF19214',
    nama: 'BAHASA INGGRIS TEKNIK',
    sks: 2,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19315',
    nama: 'KEWARGANEGARAAN',
    sks: 2,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19316',
    nama: 'KEMUHAMMADIYAHAN',
    sks: 2,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19317',
    nama: 'PEMROGRAMAN BERBASIS WEB',
    sks: 4,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19318',
    nama: 'ALJABAR LINEAR',
    sks: 3,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19319',
    nama: 'TEORI BAHASA DAN AUTOMATA',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19320',
    nama: 'SISTEM OPERASI',
    sks: 4,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(kode: 'INF19321', nama: 'AKUNTANSI', sks: 2, nilai: 'A'),
  MataKuliahTranskrip(
    kode: 'INF19422',
    nama: 'SAINS DAN TEKNOLOGI ISLAM',
    sks: 2,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19423',
    nama: 'METODE NUMERIK',
    sks: 3,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19424',
    nama: 'STATISTIKA DAN PROBABILITAS',
    sks: 3,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19425',
    nama: 'JARINGAN KOMPUTER',
    sks: 4,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19426',
    nama: 'SISTEM INFORMASI',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19427',
    nama: 'AUDIT SISTEM',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19528',
    nama: 'METODE PENELITIAN',
    sks: 3,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19529',
    nama: 'INTERAKSI MANUSIA DAN KOMPUTER',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19530',
    nama: 'TEKNIK OPTIMASI',
    sks: 3,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19531',
    nama: 'PEMROGRAMAN BERBASIS OBJEK',
    sks: 4,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19532',
    nama: 'REKAYASA PERANGKAT LUNAK',
    sks: 4,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19533',
    nama: 'MAGANG INDUSTRI',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19634',
    nama: 'GRAFIKA KOMPUTER',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19635',
    nama: 'KECERDASAN BUATAN',
    sks: 3,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19637',
    nama: 'FORENSIK DIGITAL',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19638',
    nama: 'PEMROGRAMAN TERDISTRIBUSI',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19644',
    nama: 'MANAJEMEN PROYEK TEKNOLOGI INFORMASI',
    sks: 3,
    nilai: 'A-',
  ),
  MataKuliahTranskrip(
    kode: 'INF19649',
    nama: 'KULIAH KERJA NYATA',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19751',
    nama: 'PENGEMBANGAN APLIKASI BERBASIS WEB',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19752',
    nama: 'TECHNOPRENEURSHIP',
    sks: 3,
    nilai: 'A',
  ),
  MataKuliahTranskrip(
    kode: 'INF19865',
    nama: 'ETIKA PROFESI',
    sks: 3,
    nilai: 'A-',
  ),
];
