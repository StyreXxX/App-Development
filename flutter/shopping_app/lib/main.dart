import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'theme/app_theme.dart';
import 'page/login_page.dart';
import 'page/register_page.dart';
import 'page/home_page.dart';
import 'page/forgot_password_page.dart';
import 'page/otp_page.dart';
import 'page/reset_password_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://fmlescowznccfkqmrtrp.supabase.co',
    anonKey: 'sb_publishable_BaBSFQ7j_FRJcQmJsHnYoA_PQZe-SI-',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minimalist App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/forgot-password': (context) => const ForgotPasswordPage(),
        '/otp': (context) => const OtpPage(),
        '/reset-password': (context) => const ResetPasswordPage(),
      },
    );
  }
}