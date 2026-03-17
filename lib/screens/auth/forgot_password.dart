import 'dart:math';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ForgotPasswordPage
// Semua logika backend (Firestore, EmailService) dihilangkan.
// OTP di-generate lokal dan diteruskan via callback / Navigator.
// ─────────────────────────────────────────────────────────────────────────────

class ForgotPasswordPage extends StatefulWidget {
  /// Callback dipanggil setelah OTP berhasil di-generate.
  /// Terima [email] dan [otp] untuk diteruskan ke halaman verifikasi.
  final void Function(String email, String otp)? onOtpGenerated;

  const ForgotPasswordPage({super.key, this.onOtpGenerated});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  // ── Validasi ────────────────────────────────────────────────────────────────

  bool _isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  // ── Kirim OTP (dummy — tidak ada network call) ──────────────────────────────

  Future<void> _sendOtp() async {
    final email = _emailController.text.trim().toLowerCase();

    if (!_isValidEmail(email)) {
      _showWarning('Masukkan email yang valid.');
      return;
    }

    setState(() => _isLoading = true);

    // Simulasi delay pengiriman (ganti dengan logika nyata jika dibutuhkan)
    await Future.delayed(const Duration(milliseconds: 800));

    // Generate OTP 6 digit
    final otp = (100000 + Random().nextInt(900000)).toString();

    if (mounted) {
      setState(() => _isLoading = false);

      // Teruskan ke halaman verifikasi via callback atau Navigator
      if (widget.onOtpGenerated != null) {
        widget.onOtpGenerated!(email, otp);
      } else {
        // Navigasi default ke OtpVerificationPage
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OtpVerificationPage(email: email, otp: otp),
          ),
        );
      }
    }
  }

  // ── Dialog peringatan ───────────────────────────────────────────────────────

  void _showWarning(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          'Peringatan',
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        content: Text(message, textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Stack(
          children: [
            // Header hijau
            const _GreenHeader(),

            // Tombol kembali
            Positioned(
              top: 40,
              left: 20,
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 30,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            // Konten utama
            Column(
              children: [
                const SizedBox(height: 100),
                const Text(
                  'FORGOT PASSWORD',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                _FormCard(
                  emailController: _emailController,
                  isLoading: _isLoading,
                  onSubmit: _sendOtp,
                ),
                const SizedBox(height: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Header hijau melengkung
// ─────────────────────────────────────────────────────────────────────────────

class _GreenHeader extends StatelessWidget {
  const _GreenHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250,
      decoration: const BoxDecoration(
        color: Color(0xFF5ABB4D),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Kartu form input email
// ─────────────────────────────────────────────────────────────────────────────

class _FormCard extends StatelessWidget {
  final TextEditingController emailController;
  final bool isLoading;
  final VoidCallback onSubmit;

  const _FormCard({
    required this.emailController,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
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
            const Text(
              'Masukkan email Anda untuk menerima kode OTP',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // Input email
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol lanjutkan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : onSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5ABB4D),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child:
                    isLoading
                        ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                        : const Text(
                          'LANJUTKAN',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// OtpVerificationPage — placeholder sederhana
// Ganti dengan implementasi lengkap sesuai kebutuhan.
// ─────────────────────────────────────────────────────────────────────────────

class OtpVerificationPage extends StatelessWidget {
  final String email;
  final String otp;

  const OtpVerificationPage({
    super.key,
    required this.email,
    required this.otp,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verifikasi OTP'),
        backgroundColor: const Color(0xFF5ABB4D),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.mark_email_read, size: 80, color: Color(0xFF5ABB4D)),
              const SizedBox(height: 24),
              Text(
                'Kode OTP dikirim ke\n$email',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              // Tampilkan OTP sementara (hapus di production)
              Text(
                'OTP (dev only): $otp',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}