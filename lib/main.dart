import 'package:flutter/material.dart';
import 'pages/splash_page.dart';
import 'pages/home_page.dart';
import 'pages/kartu_hasil_studi_page.dart';
import 'pages/laporan_akademik_page.dart';
import 'pages/jadwal_kuliah_page.dart';
import 'pages/detail_mata_kuliah_page.dart';
import 'pages/profile_page.dart';
import 'pages/transkrip_page.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard Akademik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color(0xFF1E3A8A),
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/home': (context) => const HomePage(),
        '/khs': (context) => const KartuHasilStudiPage(),
        '/laporan': (context) => const LaporanAkademikPage(),
        '/jadwal': (context) => const JadwalKuliahPage(),
        '/profile': (context) => const ProfilePage(),
        '/transkrip': (context) => const TranskripPage(), 
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail-matkul') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) =>
                DetailMataKuliahPage(mataKuliah: args['mataKuliah']),
          );
        }
        return null;
      },
    );
  }
}
