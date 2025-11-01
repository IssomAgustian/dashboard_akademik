import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';
import '../widgets/info_card.dart';
import '../widgets/menu_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header dengan gradient
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'myDashboard',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                         GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/profile');
                            },
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              backgroundImage: mahasiswaDummy.fotoProfil != null
                                  ? AssetImage(mahasiswaDummy.fotoProfil!)
                                  : null,
                              child: mahasiswaDummy.fotoProfil == null
                                  ? const Icon(
                                      Icons.person,
                                      color: Color(0xFF1E3A8A),
                                    )
                                  : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      // Profile Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Column(
                          children: [
                            // Ganti bagian CircleAvatar ini:
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.white,
                              backgroundImage: mahasiswaDummy.fotoProfil != null
                                  ? AssetImage(mahasiswaDummy.fotoProfil!)
                                  : null,
                              child: mahasiswaDummy.fotoProfil == null
                                  ? Text(
                                      mahasiswaDummy.nama
                                          .split(' ')
                                          .map((e) => e[0])
                                          .take(2)
                                          .join(),
                                      style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1E3A8A),
                                      ),
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 15),
                            Text(
                              mahasiswaDummy.nama,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              mahasiswaDummy.nim,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              mahasiswaDummy.prodi,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              
              // Informasi Akademik Section
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Informasi Akademik',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: InfoCard(
                            icon: Icons.school,
                            title: 'Semester',
                            value: '${mahasiswaDummy.semester}',
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: InfoCard(
                            icon: Icons.check_circle,
                            title: 'Status',
                            value: mahasiswaDummy.status,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: InfoCard(
                            icon: Icons.library_books,
                            title: 'Total SKS',
                            value: '${mahasiswaDummy.totalSks}',
                            color: Colors.orange,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: InfoCard(
                            icon: Icons.star,
                            title: 'IPK',
                            value: mahasiswaDummy.ipk.toStringAsFixed(2),
                            color: Colors.purple,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    
                    // Menu Grid Section
                    const Text(
                      'Menu Akademik',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      childAspectRatio: 1.1,
                      children: [
                        MenuCard(
                          icon: Icons.assignment,
                          title: 'Kartu Hasil\nStudi',
                          color: Colors.blue,
                          onTap: () => Navigator.pushNamed(context, '/khs'),
                        ),
                        MenuCard(
                          icon: Icons.star,
                          title: 'IPK',
                          color: Colors.green,
                          onTap: () => Navigator.pushNamed(context, '/laporan'),
                        ),
                        MenuCard(
                          icon: Icons.schedule,
                          title: 'Jadwal\nKuliah',
                          color: Colors.orange,
                          onTap: () => Navigator.pushNamed(context, '/jadwal'),
                        ),
                        MenuCard(
                          icon: Icons.description, // TAMBAHKAN MENU BARU INI
                          title: 'Transkrip\nNilai',
                          color: Colors.teal,
                          onTap: () =>
                              Navigator.pushNamed(context, '/transkrip'),
                        ),
                        MenuCard(
                          icon: Icons.person,
                          title: 'Profil\nMahasiswa',
                          color: Colors.purple,
                          onTap: () => Navigator.pushNamed(context, '/profile'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}