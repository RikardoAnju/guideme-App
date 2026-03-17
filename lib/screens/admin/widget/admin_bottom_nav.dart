import 'package:flutter/material.dart';

/// Widget Bottom Navigation Bar untuk halaman Admin.
///
/// [selectedIndex]  — index item yang aktif
/// [onItemTapped]   — callback saat item ditekan
class AdminBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  const AdminBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  static const List<IconData> _icons = [
    Icons.dashboard,
    Icons.add_circle_outline,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: 56,
        margin: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.05,
        ),
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: _icons.asMap().entries.map((entry) {
            return _NavItem(
              icon: entry.value,
              isSelected: selectedIndex == entry.key,
              onTap: () => onItemTapped(entry.key),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 60,
        height: 56,
        child: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.white60,
          size: isSelected ? 30 : 26,
        ),
      ),
    );
  }
}