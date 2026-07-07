import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sehatku/config/app_theme.dart';
import 'package:sehatku/screens/auth/login_screen.dart';
import 'package:sehatku/screens/home/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SharedPreferences prefs = await SharedPreferences.getInstance();

  bool darkMode = prefs.getBool("darkMode") ?? false;

  runApp(
    SehatKuApp(
      darkMode: darkMode,
    ),
  );
}

class SehatKuApp extends StatefulWidget {
  final bool darkMode;

  const SehatKuApp({
    super.key,
    required this.darkMode,
  });

  static _SehatKuAppState? of(BuildContext context) {
    return context.findAncestorStateOfType<_SehatKuAppState>();
  }

  @override
  State<SehatKuApp> createState() => _SehatKuAppState();
}

class _SehatKuAppState extends State<SehatKuApp> {
  late bool darkMode;

  @override
  void initState() {
    super.initState();
    darkMode = widget.darkMode;
  }

  Future<void> changeTheme(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      "darkMode",
      value,
    );

    setState(() {
      darkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "SehatKu",
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  Future checkLogin() async {
    await Future.delayed(
      const Duration(seconds: 2),
    );

    SharedPreferences prefs = await SharedPreferences.getInstance();

    bool login = prefs.getBool("login") ?? false;

    if (!mounted) return;

    if (login) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.favorite,
              color: Color(0xff009688),
              size: 90,
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "SehatKu",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              "Sahabat Kesehatan Anda",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
            SizedBox(
              height: 40,
            ),
            CircularProgressIndicator(
              color: Color(0xff009688),
            ),
          ],
        ),
      ),
    );
  }
}
