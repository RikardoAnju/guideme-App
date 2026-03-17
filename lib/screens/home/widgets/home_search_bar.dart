import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:guideme_app/core/utils/app_colors.dart';


class HomeSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final AnimationController animationController;
  final bool isSearchFocused;
  final bool hasSearchText;
  final bool showNotification;
  final bool hasUnreadNotifications;
  final VoidCallback onMenuTap;
  final VoidCallback onNotificationTap;

  const HomeSearchBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.animationController,
    required this.isSearchFocused,
    required this.hasSearchText,
    required this.showNotification,
    required this.hasUnreadNotifications,
    required this.onMenuTap,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: grayColor,
      child: Row(
        children: [
          // ── Tombol menu / close ──────────────────────────────────────────
          IconButton(
            icon: AnimatedIcon(
              icon: AnimatedIcons.menu_close,
              progress: animationController,
              color: Colors.black,
            ),
            onPressed: onMenuTap,
          ),

          // ── Field pencarian ──────────────────────────────────────────────
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              style: GoogleFonts.poppins(color: Colors.black, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Cari destinasi atau event...',
                hintStyle: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
                prefixIcon:
                    isSearchFocused
                        ? null
                        : Icon(Icons.search, color: Colors.grey.shade600),
                suffixIcon:
                    hasSearchText
                        ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.grey),
                          onPressed: controller.clear,
                        )
                        : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 16,
                ),
              ),
            ),
          ),

          // ── Ikon notifikasi ──────────────────────────────────────────────
          if (showNotification) ...[
            const SizedBox(width: 8),
            IconButton(
              onPressed: onNotificationTap,
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_outlined,
                    color: Colors.black54,
                    size: 28,
                  ),
                  if (hasUnreadNotifications)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}