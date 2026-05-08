import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS Mobile Programming',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [const ListPertemuanPage(), const ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("UTS Mobile Programming"),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        color: Colors.white,
        child: SalomonBottomBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: const Text("List Materi"),
              selectedColor: Colors.blueAccent,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }
}

// Data List Sesuai PPT Dosen
final List<Map<String, String>> materiMingguan = [
  {
    "topik": "Pengenalan Android",
    "deskripsi":
        "Membahas sejarah Android, arsitektur dasar, dan Building Blocks pada sistem operasi Android.",
  },
  {
    "topik": "User Interface (UI) & Widget",
    "deskripsi":
        "Pengenalan kategori widget (Input, Display, Navigation) dan penggunaan Button pada Flutter.",
  },
  {
    "topik": "Scaffold & Navigator",
    "deskripsi":
        "Menggunakan Scaffold sebagai kerangka halaman (AppBar, Body, FAB) dan Navigator untuk pindah halaman.",
  },
  {
    "topik": "Toast & Alert Dialog",
    "deskripsi":
        "Menampilkan notifikasi popup menggunakan Alert Dialog dan Toast (SnackBar) untuk umpan balik ke pengguna.",
  },
  {
    "topik": "ListView",
    "deskripsi":
        "Mengimplementasikan ListView.builder dan ListView.separated untuk menampilkan data yang bisa di-scroll.",
  },
  {
    "topik": "CheckBox",
    "deskripsi":
        "Menggunakan CheckBox dasar dan CheckboxListTile untuk memilih opsi boolean (True/False).",
  },
  {
    "topik": "Radio Button",
    "deskripsi":
        "Menerapkan RadioButton dan RadioListTile untuk memilih satu dari beberapa opsi yang tersedia.",
  },
];

class ListPertemuanPage extends StatelessWidget {
  const ListPertemuanPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 20),
      itemCount: materiMingguan.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(
              backgroundColor: Colors.blueAccent,
              radius: 25,
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            title: Text(
              'Pertemuan ${index + 1}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6.0),
              child: Text(
                materiMingguan[index]["topik"]!,
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPertemuanPage(
                    pertemuanKe: index + 1,
                    topik: materiMingguan[index]["topik"]!,
                    deskripsi: materiMingguan[index]["deskripsi"]!,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class DetailPertemuanPage extends StatelessWidget {
  final int pertemuanKe;
  final String topik;
  final String deskripsi;

  const DetailPertemuanPage({
    Key? key,
    required this.pertemuanKe,
    required this.topik,
    required this.deskripsi,
  }) : super(key: key);

  Widget getOutputWidget(int index) {
    switch (index) {
      case 1:
        return const OutputPertemuan1();
      case 2:
        return const OutputPertemuan2();
      case 3:
        return const OutputPertemuan3();
      case 4:
        return const OutputPertemuan4();
      case 5:
        return const OutputPertemuan5();
      case 6:
        return const OutputPertemuan6();
      case 7:
        return const OutputPertemuan7();
      default:
        return const Text("Output belum tersedia");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Materi Pertemuan $pertemuanKe"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              topik,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 10),
            Text(deskripsi, style: const TextStyle(fontSize: 16, height: 1.5)),
            const SizedBox(height: 20),
            const Divider(thickness: 2),
            const SizedBox(height: 10),
            const Text(
              "💻 Hasil Output Implementasi:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: getOutputWidget(pertemuanKe),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// KUMPULAN WIDGET OUTPUT PERTEMUAN 1 - 7
// ==========================================

// Pertemuan 1: Pengenalan Android (Teks Info Sederhana)
class OutputPertemuan1 extends StatelessWidget {
  const OutputPertemuan1({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Icon(Icons.android, size: 60, color: Colors.green),
        SizedBox(height: 10),
        Text(
          "Android adalah OS Open Source berbasis Linux.",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

// Pertemuan 2: UI, Widget & Button
class OutputPertemuan2 extends StatelessWidget {
  const OutputPertemuan2({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Ini contoh Display Widget (Text)"),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.touch_app),
          label: const Text("Ini Button Widget"),
        ),
      ],
    );
  }
}

// Pertemuan 3: Scaffold & Navigator
class OutputPertemuan3 extends StatelessWidget {
  const OutputPertemuan3({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Scaffold(
                appBar: AppBar(title: const Text("Halaman Scaffold Baru")),
                body: const Center(child: Text("Ini isi Body Scaffold")),
                floatingActionButton: FloatingActionButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back),
                ),
              ),
            ),
          );
        },
        child: const Text(
          "Test Navigator.push()",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

// Pertemuan 4: Toast (SnackBar) & Alert Dialog
class OutputPertemuan4 extends StatelessWidget {
  const OutputPertemuan4({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Ini aksi mirip Toast (Berhasil!)")),
            );
          },
          child: const Text("Munculkan Toast"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Peringatan"),
                content: const Text("Ini adalah isi dari Alert Dialog."),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("TUTUP"),
                  ),
                ],
              ),
            );
          },
          child: const Text(
            "Munculkan Alert",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}

// Pertemuan 5: ListView
class OutputPertemuan5 extends StatelessWidget {
  const OutputPertemuan5({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final dataMahasiswa = ["Andi", "Budi", "Citra", "Doni"];
    return SizedBox(
      height: 150,
      child: ListView.separated(
        itemCount: dataMahasiswa.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.person, color: Colors.blueGrey),
            title: Text(dataMahasiswa[index]),
          );
        },
      ),
    );
  }
}

// Pertemuan 6: CheckBox
class OutputPertemuan6 extends StatefulWidget {
  const OutputPertemuan6({Key? key}) : super(key: key);
  @override
  State<OutputPertemuan6> createState() => _OutputPertemuan6State();
}

class _OutputPertemuan6State extends State<OutputPertemuan6> {
  bool isHadir = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: const Text("Kehadiran Mahasiswa"),
      subtitle: const Text("Centang jika hadir di kelas"),
      value: isHadir,
      activeColor: Colors.teal,
      onChanged: (val) {
        setState(() {
          isHadir = val!;
        });
      },
    );
  }
}

// Pertemuan 7: Radio Button
class OutputPertemuan7 extends StatefulWidget {
  const OutputPertemuan7({Key? key}) : super(key: key);
  @override
  State<OutputPertemuan7> createState() => _OutputPertemuan7State();
}

class _OutputPertemuan7State extends State<OutputPertemuan7> {
  String? jenisKelamin;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Pilih Jenis Kelamin:",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        RadioListTile<String>(
          title: const Text("Laki-laki"),
          value: "L",
          groupValue: jenisKelamin,
          onChanged: (val) => setState(() => jenisKelamin = val),
        ),
        RadioListTile<String>(
          title: const Text("Perempuan"),
          value: "P",
          groupValue: jenisKelamin,
          onChanged: (val) => setState(() => jenisKelamin = val),
        ),
        Text(
          "Pilihan saat ini: ${jenisKelamin ?? 'Belum memilih'}",
          style: const TextStyle(color: Colors.blueAccent),
        ),
      ],
    );
  }
}

// ==========================================
// HALAMAN PROFILE (Data Rizal Ikhsan Saputra)
// ==========================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage(
                  'assets/jal.jpeg',
                ), // Pastikan file logo.jpg ada di folder assets
              ),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: const [
                    Text(
                      'Rizal Ikhsan Saputra',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Divider(height: 30, thickness: 1),
                    ListTile(
                      leading: Icon(Icons.badge, color: Colors.teal),
                      title: Text(
                        'NIM',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      subtitle: Text(
                        '241011700687',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                    ListTile(
                      leading: Icon(Icons.school, color: Colors.blueAccent),
                      title: Text(
                        'Program Studi',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      subtitle: Text(
                        'Sistem Informasi',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
