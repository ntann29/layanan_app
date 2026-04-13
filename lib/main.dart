import 'package:flutter/material.dart';
import 'package:layanan_app/app/pages/login_page.dart';
import 'package:layanan_app/app/pages/home_page.dart';
import 'package:layanan_app/services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final isLogin = await AuthService.isLoggedIn();

  runApp(MyApp(isLogin: isLogin));
}

class MyApp extends StatelessWidget {
  final bool isLogin;

  const MyApp({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layanan Aspirasi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: isLogin ? HomePage() : LoginPage(),
    );
  }
}
