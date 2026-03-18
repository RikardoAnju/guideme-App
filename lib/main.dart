import 'package:flutter/material.dart';
import 'package:guideme_app/screens/admin/admin_page.dart';
import 'package:guideme_app/screens/auth/forgot_password.dart';
import 'package:provider/provider.dart';
import 'package:guideme_app/provider/auth_provider.dart';
import 'package:guideme_app/screens/auth/login.dart';
import 'package:guideme_app/screens/auth/register.dart';
import 'package:guideme_app/screens/auth/splash_screen.dart';
import 'package:guideme_app/screens/home/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final authProvider = AuthProvider();
  await authProvider.restoreSession();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        // tambahkan provider lain di sini
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Guide Me',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5ABB4D)),
        scaffoldBackgroundColor: const Color(0xFFEEEEEE),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const Register(),
        //'/verify-email':    (context) => const VerifyEmailScreen(),
       '/forgot-password': (context) => const ForgotPasswordPage(),
       //'/change-password': (context) => const ForgotPasswordPage(),
        '/admin': (context) => const AdminPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
