import 'package:flutter/material.dart';
import 'package:guideme_app/data/admin_dummy_data.dart';
import 'package:guideme_app/screens/admin/widget/admin_bar_chart.dart';
import 'package:guideme_app/screens/admin/widget/admin_bottom_nav.dart';
import 'package:guideme_app/screens/admin/widget/admin_drawer.dart';
import 'package:guideme_app/screens/admin/widget/admin_info_card.dart';
// ─────────────────────────────────────────────────────────────────────────────
// Entry point (opsional, bisa dihapus jika dipakai sebagai modul)
// ─────────────────────────────────────────────────────────────────────────────

void main() => runApp(const _App());

class _App extends StatelessWidget {
  const _App();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AdminPage(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AdminPage
// ─────────────────────────────────────────────────────────────────────────────

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage>
    with SingleTickerProviderStateMixin {
  // Controller & key
  late AnimationController _animationController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // State
  int _selectedNavIndex = 0;
  int _notificationCount = AdminDummyData.unreadNotifications;
  AdminDrawerMenu _activeMenu = AdminDrawerMenu.dashboard;

  // Data dari dummy (tidak ada fetch backend)
  final Map<String, int> _userCounts = AdminDummyData.userCounts;

  // Statistik dihitung langsung dari data dummy
  int get _totalUsers =>
      _userCounts.values.fold(0, (sum, v) => sum + v);

  int get _newUsersThisMonth =>
      _userCounts.isEmpty ? 0 : _userCounts.values.last;

  String get _avgUsersPerMonth =>
      _userCounts.isEmpty
          ? '0'
          : (_totalUsers / _userCounts.length).toStringAsFixed(1);

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // ── Drawer ─────────────────────────────────────────────────────────────────

  void _toggleDrawer() {
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      _scaffoldKey.currentState?.closeDrawer();
    } else {
      _scaffoldKey.currentState?.openDrawer();
    }
  }

  void _onDrawerChanged(bool isOpen) {
    if (isOpen)
      _animationController.forward();
    else
      _animationController.reverse();
  }

  void _onDrawerMenuTap(AdminDrawerMenu menu) {
    _scaffoldKey.currentState?.closeDrawer();

    if (menu == AdminDrawerMenu.logout) {
      _showLogoutDialog();
      return;
    }

    setState(() => _activeMenu = menu);

    // Tambahkan navigasi ke halaman lain di sini sesuai kebutuhan:
    // if (menu == AdminDrawerMenu.manajemenPengguna) {
    //   Navigator.push(context, MaterialPageRoute(builder: (_) => KelolaUserPage()));
    // }
  }

  Future<void> _showLogoutDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Logout'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('OK'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      // Tanpa backend → cukup pop ke halaman sebelumnya
      // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => HomePage()), (_) => false);
      Navigator.of(context).maybePop();
    }
  }

  // ── Notifikasi ─────────────────────────────────────────────────────────────

  void _onNotificationTap() {
    setState(() => _notificationCount = 0);
    // Navigator.push(context, MaterialPageRoute(builder: (_) => NotificationsPage()));
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: const Color(0xFFF8F9FA),
        onDrawerChanged: _onDrawerChanged,
        drawer: AdminDrawer(
          activeMenu: _activeMenu,
          onMenuTap: _onDrawerMenuTap,
        ),
        bottomNavigationBar: AdminBottomNavBar(
          selectedIndex: _selectedNavIndex,
          onItemTapped: (i) => setState(() => _selectedNavIndex = i),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── App Bar manual ───────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 48, 16, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Tombol menu / close
                    GestureDetector(
                      onTap: _toggleDrawer,
                      child: AnimatedIcon(
                        icon: AnimatedIcons.menu_close,
                        progress: _animationController,
                        color: Colors.black87,
                        size: 26,
                      ),
                    ),

                    // Ikon notifikasi + badge
                    Stack(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.notifications,
                            color: Colors.black87,
                            size: 26,
                          ),
                          onPressed: _onNotificationTap,
                        ),
                        if (_notificationCount > 0)
                          Positioned(
                            right: 6,
                            top: 6,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 16,
                                minHeight: 16,
                              ),
                              child: Center(
                                child: Text(
                                  _notificationCount > 99
                                      ? '99+'
                                      : '$_notificationCount',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),

              // ── Grafik bar chart ─────────────────────────────────────────
              AdminBarChart(userCounts: _userCounts),

              // ── Kartu statistik ──────────────────────────────────────────
              AdminInfoCard(
                title: 'Total Pengguna',
                value: _totalUsers.toString(),
                icon: Icons.people,
                color: Colors.blue,
              ),
              AdminInfoCard(
                title: 'Pengguna Baru Bulan Ini',
                value: _newUsersThisMonth.toString(),
                icon: Icons.person_add,
                color: Colors.orange,
              ),
              AdminInfoCard(
                title: 'Rata-rata Pengguna per Bulan',
                value: _avgUsersPerMonth,
                icon: Icons.analytics,
                color: Colors.purple,
              ),
              AdminInfoCard(
                title: 'Notifikasi Belum Dibaca',
                value: _notificationCount.toString(),
                icon: Icons.notifications_active,
                color: Colors.red,
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}