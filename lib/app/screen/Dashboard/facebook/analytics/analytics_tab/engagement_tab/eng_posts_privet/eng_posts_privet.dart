import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class EngPostsPrivet extends StatelessWidget {
  const EngPostsPrivet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Posts By Media Type",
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
          SizedBox(height: 16),
          /// 🔵 TOP LEGEND (CENTER)
          Wrap(
            spacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              LegendDot(
                color: Colors.indigo,
                text: "Posts by Profile",
              ),
              LegendDot(
                color: Colors.pink,
                text: "Private Engagement Rate (ER)",
              ),
            ],
          ),

          const SizedBox(height: 24),

          /// 📊 CHART
          SizedBox(
            height: 300,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: 1,

                // LEFT AXIS (POSTS)
                minY: 0,
                maxY: 4,

                lineTouchData: LineTouchData(enabled: false),

                /// GRID (LIGHT)
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 1,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: Colors.grey.withOpacity(0.15),
                    strokeWidth: 1,
                  ),
                ),

                /// AXES
                titlesData: FlTitlesData(
                  /// LEFT (0–4)
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      reservedSize: 28,
                      getTitlesWidget: (value, meta) => Text(
                        value.toInt().toString(),
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                  ),

                  /// RIGHT (0–15%)
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        final percent = (value * 3.75).round();
                        return Text(
                          "$percent%",
                          style: const TextStyle(fontSize: 11),
                        );
                      },
                    ),
                  ),

                  /// BOTTOM TITLE
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (value, meta) {
                        if (value != 0.5) return const SizedBox();
                        return const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Text(
                            "Next Holidays India (Facebook)",
                            style: TextStyle(fontSize: 11),
                          ),
                        );
                      },
                    ),
                  ),

                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),

                /// BORDER
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.blue.shade400,
                      width: 2,
                    ),
                  ),
                ),

                /// DATA DOTS
                lineBarsData: [
                  /// 🔵 POSTS DOT
                  LineChartBarData(
                    spots: const [FlSpot(0.5, 4)],
                    barWidth: 0,
                    color: Colors.transparent,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (_, __, ___, ____) =>
                          FlDotCirclePainter(
                        radius: 6,
                        color: Colors.indigo,
                      ),
                    ),
                  ),

                  /// 🌸 ER DOT
                  LineChartBarData(
                    spots: const [FlSpot(0.5, 3.5)],
                    barWidth: 0,
                    color: Colors.transparent,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (_, __, ___, ____) =>
                          FlDotCirclePainter(
                        radius: 6,
                        color: Colors.pink,
                      ),
                    ),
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

/// 🔘 LEGEND DOT
class LegendDot extends StatelessWidget {
  final Color color;
  final String text;

  const LegendDot({
    super.key,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(radius: 4, backgroundColor: color),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
