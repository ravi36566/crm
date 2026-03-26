import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class OrganicReachRateByDay extends StatelessWidget {
  const OrganicReachRateByDay({super.key});

  @override
  Widget build(BuildContext context) {
    /// Organic reach rate values
    const List<double> values = [
      0,
      0,
      5.6, // 2025-08-05
      0,
      3.6, // 2025-08-07
      0,
      3.5, // 2025-08-09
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
                "Organic Reach Rate by Day",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download, size: 16),
                label: const Text("Export CSV"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffF28C28),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// LEGEND (CENTER)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              _LegendItem(
                color: Color(0xFF1C1B4F),
                text: "Next Holidays India (Facebook)",
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// CHART
          SizedBox(
            height: 320,
            child: BarChart(
              BarChartData(
                minY: 0,
                maxY: 6,

                barTouchData: BarTouchData(enabled: false),

                /// GRID
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 1,
                ),

                /// BORDER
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

                  /// LEFT Y AXIS
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: const TextStyle(fontSize: 10),
                        );
                      },
                    ),
                  ),

                  /// BOTTOM X AXIS (sirf data wale din)
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();

                        if (index >= dates.length) {
                          return const SizedBox.shrink();
                        }

                        if (values[index] > 0) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              dates[index],
                              style: const TextStyle(fontSize: 10),
                            ),
                          );
                        }

                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),

                /// BARS
                barGroups: List.generate(values.length, (index) {
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: values[index],
                        width: 10,
                        color: const Color(0xFF1C1B4F),
                        borderRadius: BorderRadius.circular(6),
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

/// ================= LEGEND =================

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendItem({
    required this.color,
    required this.text,
  });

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
