import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Themes extends StatelessWidget {
  const Themes({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ThemeDataModel> data = [
      ThemeDataModel('#augustescapes', 6),
      ThemeDataModel('#backpackingindia', 5),
      ThemeDataModel('#bharatdiaries', 5),
      ThemeDataModel('#chasingclouds', 4),
      ThemeDataModel('#coffeeandtravel', 4),
      ThemeDataModel('#coolvibes', 3),
      ThemeDataModel('#exploreindia', 3),
      ThemeDataModel('#giftadream', 3),
      ThemeDataModel('#happydays', 3),
      ThemeDataModel('#journeyoflife', 3),
      ThemeDataModel('#monsoonmagic', 3),
      ThemeDataModel('#monsoonvibes', 2),
      ThemeDataModel('#nextholidaysindia', 8),
      ThemeDataModel('#pankajtripathi', 2),
      ThemeDataModel('#peacefulplaces', 3),
      ThemeDataModel('#rainyday', 3),
      ThemeDataModel('#slowtravel', 3),
      ThemeDataModel('#spitivalley', 3),
      ThemeDataModel('#travelgift', 3),
      ThemeDataModel('#travelindia', 2),
      ThemeDataModel('#traveltotransform', 4),
      ThemeDataModel('#trendingreel', 4),
    ];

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
            const Text(
              "Themes",
              style:
                  TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            SizedBox(
              height: 400,
              child: SfCircularChart(
                legend: const Legend(
                  isVisible: true,
                  position: LegendPosition.bottom,
                  overflowMode: LegendItemOverflowMode.scroll,
                ),
                tooltipBehavior:
                    TooltipBehavior(enable: true),
                series: <CircularSeries>[
                  DoughnutSeries<ThemeDataModel, String>(
                    dataSource: data,
                    xValueMapper: (d, _) => d.tag,
                    yValueMapper: (d, _) => d.value,
                    dataLabelMapper: (d, _) => d.tag,
                    dataLabelSettings:
                        const DataLabelSettings(
                      isVisible: true,
                      labelPosition:
                          ChartDataLabelPosition.outside,
                    ),
                    innerRadius: '60%',
                    radius: '80%',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 Model
class ThemeDataModel {
  final String tag;
  final double value;

  ThemeDataModel(this.tag, this.value);
}
