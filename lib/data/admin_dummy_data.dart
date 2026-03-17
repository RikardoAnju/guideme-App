/// Data dummy untuk halaman Admin.
/// Menggantikan semua fetch dari Firestore.
class AdminDummyData {
  /// Data jumlah pengguna per bulan (format: 'MMM yyyy' → jumlah)
  static final Map<String, int> userCounts = {
    'Jan 2025': 12,
    'Feb 2025': 18,
    'Mar 2025': 25,
    'Apr 2025': 20,
    'Mei 2025': 30,
    'Jun 2025': 22,
  };

  /// Jumlah notifikasi belum dibaca (simulasi)
  static const int unreadNotifications = 3;

  /// Nama & email admin yang tampil di drawer
  static const String adminName = 'Admin';
  static const String adminEmail = 'admin@guideme.com';
}