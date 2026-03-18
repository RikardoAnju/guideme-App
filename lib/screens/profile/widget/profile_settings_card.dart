import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'action_button.dart';

class ProfileSettingsCard extends StatelessWidget {
  final Color primaryGreen;
  final double contentWidth;
  final VoidCallback onNotificationTap;
  final VoidCallback onFeedbackTap;
  final VoidCallback onAboutTap;
  final VoidCallback onLogoutTap;

  const ProfileSettingsCard({
    super.key,
    required this.primaryGreen,
    required this.contentWidth,
    required this.onNotificationTap,
    required this.onFeedbackTap,
    required this.onAboutTap,
    required this.onLogoutTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = Theme.of(context).cardColor;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: contentWidth,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.withOpacity(0.12),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pengaturan',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            ),
            const SizedBox(height: 16),
            ActionButton(
              icon: Icons.notifications_outlined,
              label: 'Pengaturan Notifikasi',
              onTap: onNotificationTap,
              primaryGreen: primaryGreen,
            ),
            const SizedBox(height: 12),
            ActionButton(
              icon: Icons.feedback_outlined,
              label: 'Kirim Umpan Balik',
              onTap: onFeedbackTap,
              primaryGreen: primaryGreen,
            ),
            const SizedBox(height: 12),
            ActionButton(
              icon: Icons.info_outline,
              label: 'Tentang Aplikasi',
              onTap: onAboutTap,
              primaryGreen: primaryGreen,
            ),
            const SizedBox(height: 12),
            ActionButton(
              icon: Icons.logout,
              label: 'Logout',
              onTap: onLogoutTap,
              primaryGreen: primaryGreen,
              color: Colors.red.shade600,
            ),
          ],
        ),
      ),
    );
  }
}