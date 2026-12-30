import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'theme/app_theme.dart';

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
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HiUseer Todo',

      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),

      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      home: LoginPage(onToggleTheme: toggleTheme, isDark: isDark),

      routes: {
        '/login': (context) =>
            LoginPage(onToggleTheme: toggleTheme, isDark: isDark),
      },
    );
  }
}
