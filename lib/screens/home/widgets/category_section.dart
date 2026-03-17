import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:guideme_app/core/utils/app_colors.dart';
import 'package:guideme_app/data/model/dummy_data.dart';


/// Widget seksi kategori (destinasi atau event).
/// Menampilkan list horizontal kategori yang bisa dipilih.
///
/// [title]           — judul seksi (contoh: "Kategori Destinasi")
/// [categories]      — daftar [CategoryItem]
/// [selectedCategory]— kategori yang sedang aktif (atau null)
/// [onCategoryTap]   — callback saat kategori ditekan
class CategorySection extends StatelessWidget {
  final String title;
  final List<CategoryItem> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onCategoryTap;

  const CategorySection({
    super.key,
    required this.title,
    required this.categories,
    required this.selectedCategory,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Judul seksi
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 12, bottom: 4),
          child: Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),

        // Daftar kategori horizontal
        SizedBox(
          height: 85,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return _CategoryChip(
                item: categories[index],
                isSelected: selectedCategory == categories[index].name,
                onTap: () {
                  // Toggle: jika sudah aktif, kembali ke null (semua)
                  if (selectedCategory == categories[index].name) {
                    onCategoryTap(null);
                  } else {
                    onCategoryTap(categories[index].name);
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

// ── Chip kategori individual ──────────────────────────────────────────────────

class _CategoryChip extends StatelessWidget {
  final CategoryItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lingkaran ikon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? primaryColor.withOpacity(0.15) : Colors.white,
                border: Border.all(
                  color: isSelected ? primaryColor : Colors.grey.shade300,
                  width: 1.5,
                ),
              ),
              child: Icon(
                item.icon,
                color: isSelected ? primaryColor : Colors.black54,
                size: 22,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.name,
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? primaryColor : Colors.black87,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}