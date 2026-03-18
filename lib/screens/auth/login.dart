import 'package:flutter/material.dart';
import 'package:guideme_app/screens/shared/widgets/custom_toast.dart';
import 'package:provider/provider.dart';
import 'package:guideme_app/provider/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      CustomToast.show(context, message: 'Email dan password harus diisi!', isError: true);
      return;
    }

    setState(() => _isLoading = true);

    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.login(email: email, password: password);

    setState(() => _isLoading = false);
    if (!mounted) return;

    if (success) {
      _redirectUser(authProvider);
    } else {
      CustomToast.show(context, message: authProvider.errorMessage ?? 'Email atau password salah!', isError: true);
    }
  }

  void _redirectUser(AuthProvider authProvider) {
    final role = authProvider.user?.role ?? '';

    switch (role.toLowerCase()) {
      case 'admin':
        Navigator.pushReplacementNamed(context, '/admin');
        break;
      case 'owner':
      case 'user':
        Navigator.pushReplacementNamed(context, '/home');
        break;
      default:
        CustomToast.show(context, message: 'Role pengguna tidak valid!', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height),
          child: Stack(
            children: [
              Container(height: MediaQuery.of(context).size.height, color: Colors.grey[300]),
              Container(
                width: double.infinity,
                height: 300,
                decoration: const BoxDecoration(
                  color: Color(0xFF5ABB4D),
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
                ),
              ),
              Positioned(
                top: 30,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset('assets/images/logo5.png', width: 120, height: 120, fit: BoxFit.contain),
                ),
              ),
              const Positioned(
                top: 160,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    "WELCOME BACK",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              Positioned(
                top: 230,
                left: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2, offset: Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "Email",
                          prefixIcon: const Icon(Icons.email),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Password",
                          prefixIcon: const Icon(Icons.lock),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => Navigator.pushReplacementNamed(context, '/forgot-password'),
                          child: const Text("Forgot password?", style: TextStyle(color: Colors.blue)),
                        ),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5ABB4D),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: _isLoading
                              ? const CircularProgressIndicator(color: Colors.white)
                              : const Text("LOGIN", style: TextStyle(color: Colors.white, fontSize: 16)),
                        ),
                      ),
                      const SizedBox(height: 5),
                      TextButton(
                        onPressed: () => Navigator.pushReplacementNamed(context, '/register'),
                        child: const Text("Create New Account"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
