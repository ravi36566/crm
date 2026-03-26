import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ThemesEngagementRate extends StatelessWidget {
  const ThemesEngagementRate({super.key});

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

    final double total =
        data.fold(0, (sum, item) => sum + item.value);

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
            /// 🔹 Header like image
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Themes Engagement Rate",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download, size: 16),
                  label: const Text("Export CSV"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                  ),
                )
              ],
            ),

            const SizedBox(height: 16),

            SizedBox(
              height: 420,
              child: SfCircularChart(
                legend: const Legend(
                  isVisible: true,
                  position: LegendPosition.bottom,
                  overflowMode: LegendItemOverflowMode.scroll,
                  textStyle: TextStyle(fontSize: 10),
                ),
                tooltipBehavior: TooltipBehavior(
                  enable: true,
                  format: 'point.x : point.y%',
                ),
                series: <CircularSeries>[
                  DoughnutSeries<ThemeDataModel, String>(
                    dataSource: data,

                    /// 🔹 convert to percentage
                    xValueMapper: (d, _) => d.tag,
                    yValueMapper: (d, _) =>
                        double.parse(
                          ((d.value / total) * 100)
                              .toStringAsFixed(2),
                        ),

                    /// 🔹 outside tag labels
                    dataLabelMapper: (d, _) => d.tag,
                    dataLabelSettings: const DataLabelSettings(
                      isVisible: true,
                      labelPosition:
                          ChartDataLabelPosition.outside,
                      connectorLineSettings:
                          ConnectorLineSettings(
                        type: ConnectorType.curve,
                        length: '20%',
                      ),
                      textStyle: TextStyle(
                        fontSize: 10,
                        overflow: TextOverflow.ellipsis,
                      ),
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

class ThemeDataModel {
  final String tag;
  final double value;

  ThemeDataModel(this.tag, this.value);
}
