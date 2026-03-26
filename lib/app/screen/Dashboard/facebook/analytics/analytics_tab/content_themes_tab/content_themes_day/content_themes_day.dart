import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ContentThemesDay extends StatelessWidget {
  const ContentThemesDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Themes By Day",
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

            const Wrap(
              spacing: 12,
              children: [
                _Legend(color: Colors.red, text: "#travelindia"),
                _Legend(color: Colors.cyan, text: "#nextholidaysindia"),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 260,
              child: LineChart(
                LineChartData(
                  minX: 5,
                  maxX: 9,
                  minY: 0,
                  maxY: 2,
                  gridData:
                      FlGridData(show: true, drawVerticalLine: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (v, _) => Text(
                          v.toInt().toString(),
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        reservedSize: 32,
                        getTitlesWidget: (value, meta) {
                          return Padding(
                            padding:
                                const EdgeInsets.only(top: 8),
                            child: Text(
                              "Aug ${value.toInt()}",
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(5, 1),
                        FlSpot(6, 0),
                        FlSpot(7, 1),
                        FlSpot(8, 0),
                        FlSpot(9, 1),
                      ],
                      isCurved: true,
                      color: Colors.red,
                      barWidth: 3,
                    ),
                    LineChartBarData(
                      spots: const [
                        FlSpot(5, 2),
                        FlSpot(6, 0),
                        FlSpot(7, 1),
                        FlSpot(8, 0),
                        FlSpot(9, 1),
                      ],
                      isCurved: true,
                      color: Colors.cyan,
                      barWidth: 3,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 Legend widget (private to this file)
class _Legend extends StatelessWidget {
  final Color color;
  final String text;

  const _Legend({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 10,
          width: 10,
          decoration:
              BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
