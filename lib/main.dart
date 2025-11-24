
import 'package:flutter/material.dart';

// =========================================================================
// 1. DEFINISI MODEL DATA (Mahasiswa)
// =========================================================================

class Mahasiswa {
  final String nama;
  final String npm;
  final String prodi;
  final int semester;

  const Mahasiswa({ 
    required this.nama,
    required this.npm, 
    required this.prodi,
    required this.semester,
  });
}

// =========================================================================
// 2. ENTRY POINT APLIKASI
// =========================================================================

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Mahasiswa',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HalamanDaftarMahasiswa(),
    );
  }
}

// =========================================================================
// 3. HALAMAN TAMPILAN (LISTVIEW)
// =========================================================================

class HalamanDaftarMahasiswa extends StatelessWidget {
  const HalamanDaftarMahasiswa({super.key});

  final List<Mahasiswa> dataMahasiswa = const [
    Mahasiswa(
      nama: 'Wafa Rosyadi',
      npm: '23670144', 
      prodi: 'Informatika',
      semester: 5,
    ),
    Mahasiswa(
      nama: 'Andi Permana',
      npm: '20231011',
      prodi: 'Sistem Informasi',
      semester: 3,
    ),
    Mahasiswa(
      nama: 'Siti Aisyah',
      npm: '23670145', 
      prodi: 'Informatika',
      semester: 5,
    ),
    Mahasiswa(
      nama: 'Budi Santoso',
      npm: '21980320', 
      prodi: 'Teknik Komputer',
      semester: 7,
    ),
    Mahasiswa(
      nama: 'Dewi Lestari',
      npm: '22990415', 
      prodi: 'Bisnis Digital',
      semester: 4,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Mahasiswa (ListView)'),
      ),
      body: ListView.builder(
        itemCount: dataMahasiswa.length,
        itemBuilder: (BuildContext context, int index) {
          final mahasiswa = dataMahasiswa[index]; 

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              // Inisial Nama
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text(
                  mahasiswa.nama[0], 
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              
              // Nama dan NPM/Prodi
              title: Text(
                mahasiswa.nama,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'NPM: ${mahasiswa.npm} | Prodi: ${mahasiswa.prodi}',
              ),
              
              // Semester
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Smstr'),
                  Text(
                    '${mahasiswa.semester}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                  ),
                ],
              ),
              
              // Interaksi saat diklik
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Anda memilih ${mahasiswa.nama}'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}