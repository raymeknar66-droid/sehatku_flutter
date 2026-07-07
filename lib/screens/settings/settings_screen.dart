import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../main.dart';
import '../auth/login_screen.dart';
import '../profil/profile_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;

  bool notification = true;

  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    loadSetting();
  }

  Future<void> loadSetting() async {
    prefs = await SharedPreferences.getInstance();

    setState(() {
      darkMode = prefs.getBool("darkMode") ?? false;

      notification = prefs.getBool("notification") ?? true;
    });
  }

  Future<void> saveDarkMode(bool value) async {
    await prefs.setBool(
      "darkMode",
      value,
    );
    if (!mounted) return;

    setState(() {
      darkMode = value;
    });

    SehatKuApp.of(context)?.changeTheme(value);
  }

  Future<void> saveNotification(bool value) async {
    await prefs.setBool(
      "notification",
      value,
    );

    setState(() {
      notification = value;
    });
  }

  Widget item({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xff00897B).withOpacity(.15),
          child: Icon(
            icon,
            color: const Color(0xff00897B),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text(
          "Pengaturan",
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          item(
            icon: Icons.person,
            title: "Profil",
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 18,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(
                    username: prefs.getString("username") ?? "",
                  ),
                ),
              );
            },
          ),
          item(
            icon: Icons.dark_mode,
            title: "Mode Gelap",
            trailing: Switch(
              value: darkMode,
              activeColor: const Color(0xff00897B),
              onChanged: (value) async {
                await saveDarkMode(value);
              },
            ),
          ),
          item(
            icon: Icons.notifications,
            title: "Notifikasi",
            trailing: Switch(
              value: notification,
              activeColor: const Color(0xff00897B),
              onChanged: (value) {
                saveNotification(value);
              },
            ),
          ),
          item(
            icon: Icons.info,
            title: "Tentang Aplikasi",
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 18,
            ),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "SehatKu",
                applicationVersion: "1.0.0",
                applicationLegalese: "© 2026 SehatKu",
                children: const [
                  SizedBox(height: 10),
                  Text(
                    "SehatKu merupakan aplikasi kesehatan yang membantu masyarakat memperoleh informasi kesehatan, menghitung BMI, melakukan pendaftaran pelayanan kesehatan, melihat berita kesehatan, serta memperoleh tips hidup sehat.",
                  ),
                ],
              );
            },
          ),
          item(
            icon: Icons.verified,
            title: "Versi Aplikasi",
            trailing: const Text(
              "v1.0.0",
              style: TextStyle(
                color: Color(0xff00897B),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () async {
                bool? logout = await showDialog<bool>(
                  context: context,
                  builder: (_) {
                    return AlertDialog(
                      title: const Text(
                        "Logout",
                      ),
                      content: const Text(
                        "Apakah Anda yakin ingin keluar dari aplikasi?",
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

                if (logout == true) {
                  await prefs.setBool(
                    "login",
                    false,
                  );

                  if (!mounted) return;

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                }
              },
              icon: const Icon(
                Icons.logout,
                color: Colors.white,
              ),
              label: const Text(
                "LOGOUT",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
