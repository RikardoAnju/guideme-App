import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:guideme_app/screens/home/home_page.dart';
import 'package:guideme_app/screens/profile/widget/profile_header.dart';
import 'package:guideme_app/screens/profile/widget/profile_info_card.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Color primaryGreen = const Color(0xFF5ABB4D);

  String username = 'John Doe';
  String email = 'johndoe@email.com';
  String phoneNumber = '+62 812-3456-7890';
  String address = 'Batam, Riau';
  String gender = 'Male';
  String profileImageUrl = '';

  void _updateUsername(String newUsername) {
    setState(() => username = newUsername);
  }

  void _updateProfileImage(String newImageUrl) {
    setState(() => profileImageUrl = newImageUrl);
  }

  Future<void> _logout() async {
    final shouldLogout = await _showLogoutConfirmation();
    if (!shouldLogout) return;

    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const HomePage()),
        (route) => false,
      );
    }
  }

  void _showEditUsernameDialog() {
    final controller = TextEditingController(text: username);
    final focusNode = FocusNode();

    Future.delayed(
      const Duration(milliseconds: 100),
      () => focusNode.requestFocus(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Username'),
        content: TextField(
          controller: controller,
          focusNode: focusNode,
          decoration: const InputDecoration(
            hintText: 'Enter new username',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newUsername = controller.text.trim();
              if (newUsername.isNotEmpty && newUsername != username) {
                _updateUsername(newUsername);
                Navigator.pop(context);
                _showSuccessSnackBar('Username changed to $newUsername');
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<bool> _showLogoutConfirmation() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Logout'),
        content: const Text('Apakah Anda yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: primaryGreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

    final contentWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.only(top: 16, left: 16, right: 16),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: primaryGreen,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: primaryGreen.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white),
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation,
                                    secondaryAnimation) =>
                                const HomePage(),
                            transitionsBuilder: (context, animation,
                                    secondaryAnimation, child) =>
                                FadeTransition(
                                    opacity: animation, child: child),
                            transitionDuration:
                                const Duration(milliseconds: 300),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Profil',
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              ProfileHeader(
                username: username,
                profileImageUrl: profileImageUrl,
                primaryGreen: primaryGreen,
                onImageUpdated: _updateProfileImage,
              ),

              const SizedBox(height: 16),

              ProfileInfoCard(
                username: username,
                email: email,
                phoneNumber: phoneNumber,
                address: address,
                gender: gender,
                primaryGreen: primaryGreen,
                contentWidth: contentWidth,
                onEditUsername: _showEditUsernameDialog,
              ),

              const SizedBox(height: 24),

              //ProfileSettingsCard(
                //: primaryGreen,
                //: contentWidth,

                // Notifikasi
                // onNotificationTap: () => Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => const NotificationSettings(),
                //   ),
                // ),

                // Feedback
                // onFeedbackTap: () => Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => const FeedbackScreen(),
                //   ),
                // ),

                // About
                // onAboutTap: () => Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => const AboutApp(),
                //   ),
                // ),

                //: _logout,
              //),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}