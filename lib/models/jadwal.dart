class DataSemester {
  final int semester;
  final double ips;
  final double ipk;
  final bool isNaik;

  DataSemester({
    required this.semester,
    required this.ips,
    required this.ipk,
    required this.isNaik,
  });
}

// Data laporan akademik per semester
final List<DataSemester> laporanAkademik = [
  DataSemester(semester: 1, ips: 3.87, ipk: 3.87, isNaik: true),
  DataSemester(semester: 2, ips: 3.82, ipk: 3.84, isNaik: false),
  DataSemester(semester: 3, ips: 3.87, ipk: 3.85, isNaik: true),
  DataSemester(semester: 4, ips: 3.88, ipk: 3.86, isNaik: true),
  DataSemester(semester: 5, ips: 3.86, ipk: 3.86, isNaik: false),
  DataSemester(semester: 6, ips: 3.87, ipk: 3.86, isNaik: true),
];