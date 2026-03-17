import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:guideme_app/core/utils/app_colors.dart';
import 'package:guideme_app/data/model/dummy_data.dart';
import 'destination_card.dart';
import 'event_card.dart';


// ─────────────────────────────────────────────────────────────────────────────
// List Destinasi Horizontal
// ─────────────────────────────────────────────────────────────────────────────

/// Menampilkan seksi list destinasi secara horizontal.
///
/// [title]       — judul seksi
/// [icon]        — ikon di samping judul
/// [destinations]— daftar [DestinationItem] yang akan ditampilkan
class DestinationListSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<DestinationItem> destinations;

  const DestinationListSection({
    super.key,
    required this.title,
    required this.icon,
    required this.destinations,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Header ─────────────────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.only(left: 16, top: 16, bottom: 8),
          color: grayColor,
          child: Row(
            children: [
              Icon(icon, color: primaryColor, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.black87,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // ── Konten ─────────────────────────────────────────────────────────
        SizedBox(
          height: 240,
          child:
              destinations.isEmpty
                  ? Center(
                    child: Text(
                      'Tidak ada destinasi dalam kategori ini.',
                      style: GoogleFonts.poppins(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                  )
                  : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: destinations.length,
                    itemBuilder: (context, index) {
                      final d = destinations[index];
                      return Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 16),
                        child: DestinationCard(
                          title: d.title,
                          image: d.image,
                          rating: d.rating,
                          location: d.location,
                        ),
                      );
                    },
                  ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// List Event Horizontal
// ─────────────────────────────────────────────────────────────────────────────

/// Menampilkan seksi list event secara horizontal.
///
/// [title]  — judul seksi
/// [icon]   — ikon di samping judul
/// [events] — daftar [EventItem] yang akan ditampilkan
class EventListSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<EventItem> events;

  const EventListSection({
    super.key,
    required this.title,
    required this.icon,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Header ─────────────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 24, bottom: 8),
          child: Row(
            children: [
              Icon(icon, color: primaryColor, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.black87,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // ── Konten ─────────────────────────────────────────────────────────
        SizedBox(
          height: 240,
          child:
              events.isEmpty
                  ? Center(
                    child: Text(
                      'Tidak ada event dalam kategori ini.',
                      style: GoogleFonts.poppins(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                  )
                  : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: events.length,
                    itemBuilder: (context, index) {
                      final e = events[index];
                      return Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 16),
                        child: EventCard(
                          title: e.title,
                          image: e.image,
                          date: e.date,
                          location: e.location,
                          price: e.price,
                        ),
                      );
                    },
                  ),
        ),
      ],
    );
  }
}