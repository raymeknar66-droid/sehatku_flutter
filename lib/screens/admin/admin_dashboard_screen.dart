import 'package:flutter/material.dart';

import '../../services/dashboard_service.dart';

import '../auth/login_screen.dart';

import 'admin_berita_screen.dart';
import 'admin_bmi_screen.dart';
import 'admin_pelayanan_screen.dart';
import 'admin_pendaftaran_screen.dart';
import 'admin_tips_screen.dart';
import 'admin_user_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final DashboardService service = DashboardService();

  bool loading = true;

  int totalUser = 0;
  int totalBerita = 0;
  int totalTips = 0;
  int totalPelayanan = 0;
  int totalPendaftaran = 0;
  int totalBmi = 0;

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    final data = await service.getDashboard();

    if (data["success"] == true) {
      setState(() {
        totalUser = int.parse(data["user"].toString());

        totalBerita = int.parse(data["berita"].toString());

        totalTips = int.parse(data["tips"].toString());

        totalPelayanan = int.parse(data["pelayanan"].toString());

        totalPendaftaran = int.parse(data["pendaftaran"].toString());

        totalBmi = int.parse(data["bmi"].toString());

        loading = false;
      });
    }
  }

  Widget statistik(
    IconData icon,
    String title,
    int total,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 3),
          )
        ],
      ),
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: color.withOpacity(.15),
            child: Icon(
              icon,
              color: color,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            total.toString(),
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget menu(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    Widget page,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => page,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 15,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: color.withOpacity(.15),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget judul(
    String text,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 15,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Dashboard Admin"),
        centerTitle: true,
        backgroundColor: const Color(0xff009688),
      ),
      body: RefreshIndicator(
        onRefresh: loadDashboard,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Halo Administrator 👋",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Kelola seluruh data aplikasi SehatKu",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 25),
              judul("Statistik"),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.15,
                children: [
                  statistik(
                    Icons.people,
                    "User",
                    totalUser,
                    Colors.teal,
                  ),
                  statistik(
                    Icons.article,
                    "Berita",
                    totalBerita,
                    Colors.blue,
                  ),
                  statistik(
                    Icons.lightbulb,
                    "Tips",
                    totalTips,
                    Colors.orange,
                  ),
                  statistik(
                    Icons.local_hospital,
                    "Pelayanan",
                    totalPelayanan,
                    Colors.red,
                  ),
                  statistik(
                    Icons.assignment,
                    "Pendaftaran",
                    totalPendaftaran,
                    Colors.green,
                  ),
                  statistik(
                    Icons.favorite,
                    "BMI",
                    totalBmi,
                    Colors.pink,
                  ),
                ],
              ),
              const SizedBox(height: 30),
              judul("Menu Admin"),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: .95,
                children: [
                  menu(
                    context,
                    Icons.article,
                    "Kelola\nBerita",
                    Colors.blue,
                    const AdminBeritaScreen(),
                  ),
                  menu(
                    context,
                    Icons.lightbulb,
                    "Kelola\nTips",
                    Colors.orange,
                    const AdminTipsScreen(),
                  ),
                  menu(
                    context,
                    Icons.local_hospital,
                    "Kelola\nPelayanan",
                    Colors.red,
                    const AdminPelayananScreen(),
                  ),
                  menu(
                    context,
                    Icons.assignment,
                    "Kelola\nPendaftaran",
                    Colors.green,
                    const AdminPendaftaranScreen(),
                  ),
                  menu(
                    context,
                    Icons.favorite,
                    "Kelola\nBMI",
                    Colors.pink,
                    const AdminBmiScreen(),
                  ),
                  menu(
                    context,
                    Icons.people,
                    "Kelola\nUser",
                    Colors.teal,
                    const AdminUserScreen(),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Row(
                        children: [
                          Icon(
                            Icons.dashboard,
                            color: Color(0xff009688),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Informasi Dashboard",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Text("• Kelola seluruh berita kesehatan"),
                      SizedBox(height: 8),
                      Text("• Kelola tips kesehatan"),
                      SizedBox(height: 8),
                      Text("• Kelola pelayanan rumah sakit"),
                      SizedBox(height: 8),
                      Text("• Kelola data pendaftaran pasien"),
                      SizedBox(height: 8),
                      Text("• Kelola riwayat BMI"),
                      SizedBox(height: 8),
                      Text("• Kelola seluruh data pengguna"),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  icon: const Icon(
                    Icons.logout,
                    color: Colors.white,
                  ),
                  label: const Text(
                    "LOGOUT ADMIN",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  onPressed: () async {
                    bool? keluar = await showDialog<bool>(
                      context: context,
                      builder: (_) {
                        return AlertDialog(
                          title: const Text(
                            "Logout",
                          ),
                          content: const Text(
                            "Apakah Anda yakin ingin logout?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(
                                  context,
                                  false,
                                );
                              },
                              child: const Text(
                                "Batal",
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(
                                  context,
                                  true,
                                );
                              },
                              child: const Text(
                                "Logout",
                              ),
                            ),
                          ],
                        );
                      },
                    );

                    if (keluar == true) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginScreen(),
                        ),
                        (route) => false,
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
