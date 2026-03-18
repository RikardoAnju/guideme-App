import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:guideme_app/core/utils/app_colors.dart';
import 'package:guideme_app/data/model/dummy_data.dart';
import 'package:guideme_app/screens/auth/Login.dart';
import 'package:guideme_app/screens/home/widgets/bottom_nav_bar.dart';
import 'package:guideme_app/screens/home/widgets/category_section.dart';
import 'package:guideme_app/screens/home/widgets/home_carousel.dart';
import 'package:guideme_app/screens/home/widgets/home_search_bar.dart';
import 'package:guideme_app/screens/home/widgets/horizontal_card_list.dart';
import 'package:guideme_app/screens/profile/profile_screen.dart';


// ─────────────────────────────────────────────────────────────────────────────
// Entry point (bisa dihapus jika dipakai sebagai modul)
// ─────────────────────────────────────────────────────────────────────────────

void main() => runApp(const _App());

class _App extends StatelessWidget {
  const _App();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: grayColor,
        canvasColor: grayColor,
      ),
      home: const HomePage(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HomePage
// ─────────────────────────────────────────────────────────────────────────────

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  // Controller & key
  late AnimationController _animationController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _searchFocusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();

  // State
  bool _isLoggedIn = false; // Tidak ada backend → default false
  bool _isSearchFocused = false;
  bool _hasSearchText = false;
  bool _hasUnreadNotifications = true;
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _searchFocusNode.addListener(_onSearchFocusChange);
    _searchController.addListener(_onSearchTextChange);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _animationController.dispose();
    _searchFocusNode
      ..removeListener(_onSearchFocusChange)
      ..dispose();
    _searchController
      ..removeListener(_onSearchTextChange)
      ..dispose();
    super.dispose();
  }

  void _onSearchFocusChange() {
    if (mounted) setState(() => _isSearchFocused = _searchFocusNode.hasFocus);
  }

  void _onSearchTextChange() {
    if (mounted) {
      setState(() => _hasSearchText = _searchController.text.isNotEmpty);
    }
  }

  void _toggleDrawer() {
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      Navigator.of(context).pop();
      _animationController.reverse();
    } else {
      _scaffoldKey.currentState?.openDrawer();
      _animationController.forward();
    }
  }

  // ── Filter helpers ─────────────────────────────────────────────────────────

  List<DestinationItem> _filteredDestinations({required bool isPopular}) {
    return DummyData.destinations.where((d) {
      if (d.isPopular != isPopular) return false;
      if (_selectedCategory == null) return true;
      return d.category == _selectedCategory;
    }).toList();
  }

  List<DestinationItem> _destinationsByCategory() {
    if (_selectedCategory == null) return [];
    return DummyData.destinations
        .where((d) => d.category == _selectedCategory)
        .toList();
  }

  List<EventItem> _filteredEvents() {
    return DummyData.events.where((e) {
      if (_selectedCategory == null) return true;
      return e.category == _selectedCategory;
    }).toList();
  }

  bool get _isDestCategory =>
      DummyData.destinationCategories.any((c) => c.name == _selectedCategory);

  bool get _isEventCategory =>
      DummyData.eventCategories.any((c) => c.name == _selectedCategory);

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: grayColor,
      onDrawerChanged: (open) {
        if (open)
          _animationController.forward();
        else
          _animationController.reverse();
      },
      drawer: _buildDrawer(),
      body: _buildBody(),
      bottomNavigationBar: CustomBottomNavBar(
  selectedTab: NavTab.home,
  isLoggedIn: _isLoggedIn,
  onTabChanged: (tab) {
    if (tab == NavTab.profile) {
      if (_isLoggedIn) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfileScreen ()),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    }
  },
),
    );
  }

  // ── Drawer ─────────────────────────────────────────────────────────────────

  Widget _buildDrawer() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.55,
      child: Drawer(
        backgroundColor: grayColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: primaryColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/logo1.png',
                    width: 123,
                    height: 100,
                    errorBuilder:
                        (_, __, ___) => const Icon(
                          Icons.map,
                          color: Colors.white,
                          size: 60,
                        ),
                  ),
                ],
              ),
            ),
            _drawerItem(Icons.map_outlined, 'Destinasi', () {
              Navigator.pop(context);
              // Navigator.push(context, MaterialPageRoute(...));
            }),
            _drawerItem(Icons.event, 'Event', () {
              Navigator.pop(context);
            }),
            _drawerItem(Icons.image, 'Galeri', () {
              Navigator.pop(context);
            }),
            _drawerItem(Icons.forum_outlined, 'Forum Diskusi', () {
              Navigator.pop(context);
            }),
          ],
        ),
      ),
    );
  }

  ListTile _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }

  // ── Body ───────────────────────────────────────────────────────────────────

  Widget _buildBody() {
    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search bar
          HomeSearchBar(
            controller: _searchController,
            focusNode: _searchFocusNode,
            animationController: _animationController,
            isSearchFocused: _isSearchFocused,
            hasSearchText: _hasSearchText,
            showNotification: _isLoggedIn,
            hasUnreadNotifications: _hasUnreadNotifications,
            onMenuTap: _toggleDrawer,
            onNotificationTap: () {
              setState(() => _hasUnreadNotifications = false);
              // Navigator.push(context, MaterialPageRoute(...));
            },
          ),

          const SizedBox(height: 5),

          // Carousel banner
          const HomeCarousel(),

          // Kategori destinasi & event
          Container(
            color: grayColor,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CategorySection(
                  title: 'Kategori Destinasi',
                  categories: DummyData.destinationCategories,
                  selectedCategory: _selectedCategory,
                  onCategoryTap: (cat) =>
                      setState(() => _selectedCategory = cat),
                ),
                const SizedBox(height: 16),
                CategorySection(
                  title: 'Kategori Event',
                  categories: DummyData.eventCategories,
                  selectedCategory: _selectedCategory,
                  onCategoryTap: (cat) =>
                      setState(() => _selectedCategory = cat),
                ),
              ],
            ),
          ),

          // Konten berdasarkan filter
          _buildFilteredContent(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildFilteredContent() {
    if (_selectedCategory == null) {
      // Tampilkan semua seksi
      return Column(
        children: [
          DestinationListSection(
            title: 'Tempat Wisata Batam Terpopuler',
            icon: Icons.star,
            destinations: _filteredDestinations(isPopular: true),
          ),
          DestinationListSection(
            title: 'Tempat Wisata Lainnya',
            icon: Icons.location_on,
            destinations: _filteredDestinations(isPopular: false),
          ),
          EventListSection(
            title: 'Event Terbaru',
            icon: Icons.event,
            events: _filteredEvents(),
          ),
        ],
      );
    } else if (_isDestCategory) {
      return DestinationListSection(
        title: 'Destinasi: $_selectedCategory',
        icon: Icons.location_on,
        destinations: _destinationsByCategory(),
      );
    } else if (_isEventCategory) {
      return EventListSection(
        title: 'Event: $_selectedCategory',
        icon: Icons.event,
        events: _filteredEvents(),
      );
    }
    return const SizedBox.shrink();
  }
}