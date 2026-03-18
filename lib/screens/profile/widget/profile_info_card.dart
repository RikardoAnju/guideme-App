import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_field.dart';

class ProfileInfoCard extends StatelessWidget {
  final String username;
  final String email;
  final String phoneNumber;
  final String address;
  final String gender;
  final Color primaryGreen;
  final double contentWidth;
  final VoidCallback onEditUsername;

  const ProfileInfoCard({
    super.key,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.gender,
    required this.primaryGreen,
    required this.contentWidth,
    required this.onEditUsername,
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
              'Informasi Pribadi',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            ),
            const SizedBox(height: 16),
            ProfileField(
              icon: Icons.person_outline,
              label: 'Username',
              value: username,
              primaryGreen: primaryGreen,
              isEditable: true,
              onEditTap: onEditUsername,
            ),
            ProfileField(
              icon: Icons.email_outlined,
              label: 'Email',
              value: email,
              primaryGreen: primaryGreen,
            ),
            ProfileField(
              icon: Icons.phone_outlined,
              label: 'Phone Number',
              value: phoneNumber,
              primaryGreen: primaryGreen,
            ),
            ProfileField(
              icon: Icons.location_on_outlined,
              label: 'Address',
              value: address,
              primaryGreen: primaryGreen,
            ),
            ProfileField(
              icon: Icons.badge_outlined,
              label: 'Gender',
              value: gender,
              primaryGreen: primaryGreen,
            ),
          ],
        ),
      ),
    );
  }
}