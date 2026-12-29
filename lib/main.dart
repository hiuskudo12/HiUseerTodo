import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  void toggleTheme() {
    setState(() => isDark = !isDark);
  }

  @override
  Widget build(BuildContext context) {
    const Color lightColor = Color(0xFFF3E5F5);
    const Color darkColor = Color(0xFF1A1125);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HiUseer Todo',

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: const Color.fromARGB(255, 58, 166, 183),

        scaffoldBackgroundColor: lightColor,

        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 80, 184, 236),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color.fromARGB(255, 85, 185, 235),

        scaffoldBackgroundColor: darkColor,
      ),

      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      home: LoginPage(onToggleTheme: toggleTheme, isDark: isDark),

      routes: {
        '/login': (context) =>
            LoginPage(onToggleTheme: toggleTheme, isDark: isDark),
      },
    );
  }
}
