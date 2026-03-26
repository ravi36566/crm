import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class EngFacbookReactions extends StatelessWidget {
  const EngFacbookReactions({super.key});

  Widget _reactionDot(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
     crossAxisAlignment: CrossAxisAlignment.center,
     mainAxisAlignment: MainAxisAlignment.center,
      
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 2),
        Text(text, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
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
                "Facebook Reactions",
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

          const SizedBox(height: 16),

          /// 🔹 REACTIONS LEGEND (IMAGE WALA PART)
          Wrap(
            spacing: 14,
            runSpacing: 8,
            children: [
              _reactionDot(const Color(0xFF1C1B4F), "like"),
              _reactionDot(const Color(0xFF4267B2), "love"),
              _reactionDot(const Color(0xFFFFC107), "care"),
              _reactionDot(const Color(0xFFE91E63), "haha"),
              _reactionDot(const Color(0xFF00BCD4), "wow"),
              _reactionDot(const Color(0xFFF44336), "sad"),
              _reactionDot(const Color(0xFF9E9E9E), "angry"),
            ],
          ),

          const SizedBox(height: 20),

          /// CHART
          SizedBox(
            height: 300,
            child: BarChart(
              BarChartData(
                maxY: 2.5,

                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    tooltipRoundedRadius: 8,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        "Like\n",
                        const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                        children: [
                          const TextSpan(
                            text: "• Next Holidays India   ",
                          ),
                          TextSpan(
                            text: rod.toY.toInt().toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 0.5,
                ),

                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: Colors.grey.shade300),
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
                      interval: 0.5,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 10),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Text(
                            "Next Holidays India",
                            style: TextStyle(fontSize: 10),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                barGroups: [
                  BarChartGroupData(
                    x: 0,
                    barRods: [
                      BarChartRodData(
                        toY: 2,
                        width: 8,
                        borderRadius: BorderRadius.circular(6),
                        color: const Color(0xFF1C1B4F),
                      ),
                    ],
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
