import 'package:flutter/material.dart';
import 'package:guideme_app/core/utils/app_colors.dart';
import 'package:guideme_app/core/utils/icon_assets.dart';

/// Enum pilihan tab pada bottom navigation bar.
enum NavTab { home, profile }

/// Widget Bottom Navigation Bar kustom dengan desain rounded.
///
/// [selectedTab]  — tab yang sedang aktif
/// [onTabChanged] — callback saat tab dipilih
class CustomBottomNavBar extends StatelessWidget {
  final NavTab selectedTab;
  final ValueChanged<NavTab> onTabChanged;
  final bool isLoggedIn;

  const CustomBottomNavBar({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
    this.isLoggedIn = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _NavItem(
            imagePath: IconImages.home,
            label: 'Home',
            isSelected: selectedTab == NavTab.home,
            onTap: () => onTabChanged(NavTab.home),
          ),
          _NavItem(
            imagePath: isLoggedIn ? IconImages.user : IconImages.user,
            label: isLoggedIn ? 'Profil' : 'Masuk',
            isSelected: selectedTab == NavTab.profile,
            onTap: () => onTabChanged(NavTab.profile),
          ),
        ],
      ),
    );
  }
}

// ── Item tunggal nav bar ───────────────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final String imagePath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.imagePath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Image.asset(
            imagePath,
            width: isSelected ? 30 : 26,
            height: isSelected ? 30 : 26,
            color: isSelected ? Colors.white : Colors.white60,
          ),
        ),
      ),
    );
  }
}