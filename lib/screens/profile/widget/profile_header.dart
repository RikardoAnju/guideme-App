import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class ProfileHeader extends StatefulWidget {
  final String username;
  final String profileImageUrl;
  final Color primaryGreen;
  final ValueChanged<String> onImageUpdated;

  const ProfileHeader({
    super.key,
    required this.username,
    required this.profileImageUrl,
    required this.primaryGreen,
    required this.onImageUpdated,
  });

  @override
  State<ProfileHeader> createState() => _ProfileHeaderState();
}

class _ProfileHeaderState extends State<ProfileHeader> {
  final ImagePicker _picker = ImagePicker();
  XFile? _localImage;

  Future<void> _pickImage() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1000,
      maxHeight: 1000,
      imageQuality: 85,
    );
    if (picked == null) return;

    setState(() => _localImage = picked);
    widget.onImageUpdated(picked.path);
  }

  ImageProvider _resolveImage() {
    if (_localImage != null) {
      if (kIsWeb) {
        return NetworkImage(_localImage!.path);
      } else {
        return FileImage(File(_localImage!.path));
      }
    }
    if (widget.profileImageUrl.isNotEmpty) {
      return NetworkImage(widget.profileImageUrl);
    }
    return const AssetImage('assets/images/logo1.png') as ImageProvider;
  }

  @override
  Widget build(BuildContext context) {
    final cardColor = Theme.of(context).cardColor;
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black87;

    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: cardColor, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: widget.primaryGreen.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
                image: DecorationImage(
                  image: _resolveImage(),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: _pickImage,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: widget.primaryGreen,
                    shape: BoxShape.circle,
                    border: Border.all(color: cardColor, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: widget.primaryGreen.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          widget.username.isEmpty ? 'Set your username' : widget.username,
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ],
    );
  }
}