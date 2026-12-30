import '../theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const LoginPage({
    super.key,
    required this.onToggleTheme,
    required bool isDark,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final user = TextEditingController();
  final pass = TextEditingController();

  static const Color myColor = AppColors.brand;

  Future<void> _handleApiLogin() async {
    String inputUser = user.text.trim();
    String inputPass = pass.text.trim();

    if (inputUser.isEmpty || inputPass.isEmpty) {
      _showSnackBar("Nhập đủ Username và Password");
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: CircularProgressIndicator(color: myColor)),
    );

    try {
      final dio = Dio();
      final response = await dio.post(
        'https://dummyjson.com/auth/login',
        data: {
          'username': inputUser,
          'password': inputPass,
          'expiresInMins': 30,
        },
      );

      if (mounted) Navigator.pop(context);

      if (response.statusCode == 200) {
        String nameFromServer = response.data['firstName'];

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => HomePage(
                username: nameFromServer,
                onToggleTheme: widget.onToggleTheme,
              ),
            ),
          );
        }
      }
    } on DioException catch (e) {
      if (mounted) Navigator.pop(context);
      _showSnackBar("Sai tài khoản hoặc mật khẩu");
      debugPrint("Lỗi Login: ${e.message}");
    }
  }

  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 350,
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo Icon
                const Icon(Icons.task_alt_rounded, size: 72, color: myColor),
                const SizedBox(height: 10),
                const Text(
                  "Chào mừng đến HiUseer Todo",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: myColor,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 40),

                // Ô nhập Username
                TextField(
                  controller: user,
                  decoration: InputDecoration(
                    labelText: "Tên đăng nhập",
                    prefixIcon: const Icon(
                      Icons.person_outline,
                      color: myColor,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Ô nhập Password
                TextField(
                  controller: pass,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Mật khẩu",
                    prefixIcon: const Icon(Icons.lock_outline, color: myColor),
                  ),
                ),
                const SizedBox(height: 30),

                // Nút Đăng nhập
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: myColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: _handleApiLogin,
                    child: const Text(
                      "Đăng nhập",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterPage()),
                  ),
                  child: const Text(
                    "Chưa có tài khoản? Đăng ký ngay",
                    style: TextStyle(
                      color: myColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
