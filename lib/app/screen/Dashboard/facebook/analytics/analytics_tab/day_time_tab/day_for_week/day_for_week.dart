import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DayForWeek extends StatelessWidget {
  const DayForWeek({super.key});

  @override
  Widget build(BuildContext context) {
    final barColor = const Color(0xFF1C1B4F);
    final lineColor = Colors.pinkAccent;

    final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    final barValues = [0, 2, 1, 4, 0, 1, 0];
    final lineValues = [0.0, 2.1, 0.2, 0.8, 0.0, 0.0, 0.0];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Day of Week",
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
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// LEGEND
          Row(
            children: [
              _legend(barColor, "Posts by Profile"),
              const SizedBox(width: 16),
              _legend(lineColor, "Public Engagement Rate (ER)"),
            ],
          ),

          const SizedBox(height: 20),

          /// CHART AREA
          SizedBox(
            height: 320,
            child: Stack(
              children: [
                BarChart(
                  BarChartData(
                    maxY: 5,
                    barTouchData: BarTouchData(enabled: true),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 1,
                      getDrawingHorizontalLine: (value) => FlLine(
                        color: Colors.grey.withOpacity(0.15),
                        strokeWidth: 1,
                      ),
                    ),
                    borderData: FlBorderData(show: false),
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
                          interval: 1,
                          reservedSize: 32,
                          getTitlesWidget: (value, meta) => Text(
                            value.toInt().toString(),
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(  
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 38,
                          getTitlesWidget: (value, meta) => Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(
                              days[value.toInt()],
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    barGroups: List.generate(barValues.length, (index) {
                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: barValues[index].toDouble(),
                            width: 12,
                            borderRadius: BorderRadius.circular(6),
                            color: barColor,
                          ),
                        ],
                      );
                    }),
                  ),
                ),

                /// LINE CHART
                Padding(
                  padding: const EdgeInsets.only(bottom: 46),
                  child: LineChart(
                    LineChartData(
                      minY: 0,
                      maxY: 3,
                      gridData: FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            interval: 0.5,
                            reservedSize: 40,
                            getTitlesWidget: (value, meta) => Text(
                              "${value.toStringAsFixed(1)}%",
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          spots: List.generate(
                            lineValues.length,
                            (i) => FlSpot(i.toDouble(), lineValues[i]),
                          ),
                          isCurved: true,
                          color: lineColor,
                          barWidth: 2,

                          ///  DOT ONLY WHERE BAR EXISTS
                          dotData: FlDotData(
                            show: true,
                            checkToShowDot: (spot, barData) {
                              return barValues[spot.x.toInt()] > 0;
                            },
                            getDotPainter:
                                (spot, percent, barData, index) {
                              return FlDotCirclePainter(
                                radius: 4,
                                color: lineColor,
                                strokeWidth: 0,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _legend(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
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
