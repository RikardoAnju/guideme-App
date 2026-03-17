import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

const Color _primaryGreen = Color(0xFF5ABB4D);

/// Widget grafik batang jumlah pengguna per bulan.
///
/// Menerima [userCounts] berupa Map dengan key format 'MMM yyyy'
/// dan value berupa jumlah pengguna di bulan tersebut.
///
/// Contoh:
/// ```dart
/// AdminBarChart(userCounts: {'Jan 2025': 12, 'Feb 2025': 18})
/// ```
class AdminBarChart extends StatefulWidget {
  final Map<String, int> userCounts;

  const AdminBarChart({super.key, required this.userCounts});

  @override
  State<AdminBarChart> createState() => _AdminBarChartState();
}

class _AdminBarChartState extends State<AdminBarChart> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        height: 400,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child:
            widget.userCounts.isEmpty
                ? const Center(
                  child: CircularProgressIndicator(color: _primaryGreen),
                )
                : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: 16),
                      child: Text(
                        'Jumlah Pengguna per Bulan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(child: _buildChart()),
                  ],
                ),
      ),
    );
  }

  Widget _buildChart() {
    final entries = widget.userCounts.entries.toList();
    final maxY =
        (entries.isEmpty
            ? 10.0
            : entries.map((e) => e.value).reduce((a, b) => a > b ? a : b) *
                1.2);

    return BarChart(
      BarChartData(
        maxY: maxY,
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            tooltipBorder: const BorderSide(color: Colors.black26),
          tooltipBorderRadius: BorderRadius.circular(8),
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              if (group.x < 0 || group.x >= entries.length) return null;
              return BarTooltipItem(
                '${entries[group.x].value} pengguna',
                const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
          touchCallback: (event, response) {
            setState(() {
              if (response?.spot != null &&
                  event is! FlTapUpEvent &&
                  event is! FlPanEndEvent) {
                _touchedIndex = response!.spot!.touchedBarGroupIndex;
              } else {
                _touchedIndex = -1;
              }
            });
          },
        ),
        gridData: FlGridData(
          show: true,
          drawHorizontalLine: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) => FlLine(
            color: Colors.grey[300],
            strokeWidth: 1,
            dashArray: [5, 5],
          ),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, _) {
                final index = value.toInt();
                if (index < 0 || index >= entries.length) {
                  return const SizedBox();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    entries[index].key,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, _) {
                if (value == 0) return const SizedBox();
                return Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                );
              },
            ),
          ),
          rightTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        barGroups: entries.asMap().entries.map((entry) {
          final isTouched = _touchedIndex == entry.key;
          return BarChartGroupData(
            x: entry.key,
            barRods: [
              BarChartRodData(
                toY: entry.value.value.toDouble(),
                color:
                    isTouched ? _primaryGreen : _primaryGreen.withOpacity(0.6),
                width: 22,
                borderRadius: BorderRadius.zero,
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}