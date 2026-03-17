import 'package:flutter/material.dart';
import 'package:guideme_app/screens/admin/admin_page.dart';
import 'package:guideme_app/screens/auth/forgot_password.dart';
import 'package:guideme_app/screens/auth/register.dart';
import 'package:guideme_app/screens/home/home_page.dart';


void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: LoginScreen()));
}
class DummyUser {
  final String email;
  final String password;
  final String role;

  const DummyUser({
    required this.email,
    required this.password,
    required this.role,
  });
}

const List<DummyUser> _dummyUsers = [
  DummyUser(email: 'admin@guideme.com', password: 'admin123', role: 'admin'),
  DummyUser(email: 'owner@guideme.com', password: 'owner123', role: 'Owner'),
  DummyUser(email: 'user@guideme.com',  password: 'user123',  role: 'user'),
];
// ─────────────────────────────────────────────────────────────────────────────

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController    = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;

  // Cari user dari dummy list berdasarkan email & password
  DummyUser? _findUser(String email, String password) {
    try {
      return _dummyUsers.firstWhere(
        (u) => u.email == email && u.password == password,
      );
    } catch (_) {
      return null;
    }
  }

  void _login() async {
    final email    = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showError('Email dan password harus diisi!');
      return;
    }

    setState(() => _isLoading = true);

    // Simulasi network delay
    await Future.delayed(const Duration(milliseconds: 800));

    final user = _findUser(email, password);

    if (user == null) {
      setState(() => _isLoading = false);
      _showError('Email atau password salah!');
      return;
    }

    _redirectUser(user);
  }

  void _redirectUser(DummyUser user) {
    setState(() => _isLoading = false);

    switch (user.role) {
      case 'admin':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminPage()),
        );
        break;

      case 'Owner':
      case 'user':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
        break;

      default:
        _showError('Role pengguna tidak valid!');
    }
  }

  void _showError(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Login Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _emailController.clear();
              _passwordController.clear();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background abu-abu
          Container(color: Colors.grey[300]),

          // Header hijau melengkung
          Container(
            width: double.infinity,
            height: 300,
            decoration: const BoxDecoration(
              color: Color(0xFF5ABB4D),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
          ),

          // Tombol back
          Positioned(
            top: 10,
            left: 10,
            child: IconButton(
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => HomePage()),
                  );
                }
              },
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
            ),
          ),

          // Logo
          Positioned(
            top: 30,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/images/logo5.png',
                width: 120,
                height: 120,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // Judul
          const Positioned(
            top: 160,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "WELCOME BACK",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          // Card form login
          Positioned(
            top: 220,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(20),
              height: 320,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Email field
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "Email",
                      prefixIcon: const Icon(Icons.email),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Password field
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Password",
                      prefixIcon: const Icon(Icons.lock),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Forgot password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => ForgotPasswordPage()),
                        );
                      },
                      child: const Text(
                        "Forgot password?",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Tombol login
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5ABB4D),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "LOGIN",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Buat akun baru
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) =>  Register()),
                      );
                    },
                    child: const Text("Create New Account"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}