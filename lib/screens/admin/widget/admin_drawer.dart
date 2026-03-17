import 'package:flutter/material.dart';
import 'package:guideme_app/data/admin_dummy_data.dart';


const Color _primaryGreen = Color(0xFF5ABB4D);

/// Enum pilihan menu di drawer admin.
enum AdminDrawerMenu { dashboard, manajemenPengguna, notifikasi, laporan, pengaturan, logout }

/// Widget Drawer navigasi untuk halaman Admin.
///
/// [activeMenu]  — menu yang sedang aktif
/// [onMenuTap]   — callback saat item menu ditekan
class AdminDrawer extends StatelessWidget {
  final AdminDrawerMenu activeMenu;
  final ValueChanged<AdminDrawerMenu> onMenuTap;

  const AdminDrawer({
    super.key,
    required this.activeMenu,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFF8F9FA),
      child: Column(
        children: [
          // ── Header profil admin ────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, bottom: 20),
            color: const Color(0xFFF8F9FA),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: _primaryGreen,
                  child: const Text(
                    'A',
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  AdminDummyData.adminName,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  AdminDummyData.adminEmail,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          // ── Menu items ────────────────────────────────────────────────────
          Expanded(
            child: Container(
              color: const Color(0xFFF8F9FA),
              child: Column(
                children: [
                  _DrawerItem(
                    icon: Icons.dashboard,
                    title: 'Dashboard',
                    isActive: activeMenu == AdminDrawerMenu.dashboard,
                    onTap: () => onMenuTap(AdminDrawerMenu.dashboard),
                  ),
                  _DrawerItem(
                    icon: Icons.people,
                    title: 'Manajemen Pengguna',
                    isActive: activeMenu == AdminDrawerMenu.manajemenPengguna,
                    onTap: () => onMenuTap(AdminDrawerMenu.manajemenPengguna),
                  ),
                  _DrawerItem(
                    icon: Icons.notifications,
                    title: 'Notifikasi',
                    isActive: activeMenu == AdminDrawerMenu.notifikasi,
                    onTap: () => onMenuTap(AdminDrawerMenu.notifikasi),
                  ),
                  _DrawerItem(
                    icon: Icons.analytics,
                    title: 'Laporan',
                    isActive: activeMenu == AdminDrawerMenu.laporan,
                    onTap: () => onMenuTap(AdminDrawerMenu.laporan),
                  ),
                  _DrawerItem(
                    icon: Icons.settings,
                    title: 'Pengaturan',
                    isActive: activeMenu == AdminDrawerMenu.pengaturan,
                    onTap: () => onMenuTap(AdminDrawerMenu.pengaturan),
                  ),
                  _DrawerItem(
                    icon: Icons.logout,
                    title: 'Logout',
                    isActive: false,
                    iconColor: Colors.red[400],
                    textColor: Colors.red[400],
                    onTap: () => onMenuTap(AdminDrawerMenu.logout),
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

// ── Item drawer tunggal ────────────────────────────────────────────────────────

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.isActive,
    required this.onTap,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isActive ? const Color(0xFFE8F5E9) : const Color(0xFFF8F9FA),
      child: ListTile(
        leading: Icon(
          icon,
          color: iconColor ?? (isActive ? _primaryGreen : Colors.grey[600]),
          size: 24,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: textColor ?? (isActive ? _primaryGreen : Colors.black87),
          ),
        ),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 4,
        ),
      ),
    );
  }
}