import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AvrageRichPost extends StatelessWidget {
  const AvrageRichPost({super.key});

  @override
  Widget build(BuildContext context) {
    /// Organic & Paid values
    const List<double> organicValues = [
      0,
      0,
      70,
      0,
      45,
      0,
      44,
      0,
    ];

    const List<double> paidValues = [
      0,
      0,
      68,
      0,
      43,
      0,
      42,
      0,
    ];

    const List<String> dates = [
      "2025-08-03",
      "2025-08-04",
      "2025-08-05",
      "2025-08-06",
      "2025-08-07",
      "2025-08-08",
      "2025-08-09",
      "2025-08-10",
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE + BUTTON
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Average Reach per Post by Day",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download, size: 16),
                label: const Text("Export CSV"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// LEGEND
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              _LegendItem(
                color: Color(0xFF1C1B4F),
                text: "Average Organic Reach",
              ),
              SizedBox(width: 16),
              _LegendItem(
                color: Color(0xFF6A5AE0),
                text: "Average Paid Reach",
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// CHART
          SizedBox(
            height: 320,
            child: BarChart(
              BarChartData(
                maxY: 75,
                barTouchData: BarTouchData(enabled: false),

                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 10,
                ),

                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: const Color.fromARGB(120, 200, 200, 200),
                    width: 1,
                  ),
                ),

                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),

                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 10,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: const TextStyle(fontSize: 10),
                        );
                      },
                    ),
                  ),

                  /// 👇 X-AXIS: sirf data wale din
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final int index = value.toInt();

                        if (index >= dates.length) {
                          return const SizedBox.shrink();
                        }

                        // ✅ Agar Organic ya Paid me data hai
                        if (organicValues[index] > 0 ||
                            paidValues[index] > 0) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              dates[index],
                              style: const TextStyle(fontSize: 10),
                            ),
                          );
                        }

                        // ❌ No data → no date
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),

                /// TWO BARS PER DAY
                barGroups: List.generate(dates.length, (index) {
                  return BarChartGroupData(
                    x: index,
                    barsSpace: 4,
                    barRods: [
                      BarChartRodData(
                        toY: organicValues[index],
                        width: 8,
                        color: const Color(0xFF1C1B4F),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      BarChartRodData(
                        toY: paidValues[index],
                        width: 8,
                        color: const Color(0xFF6A5AE0),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ================= LEGEND WIDGET =================

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
