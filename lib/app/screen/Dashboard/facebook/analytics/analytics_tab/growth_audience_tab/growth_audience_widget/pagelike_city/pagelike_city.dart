import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CityDonutChart extends StatelessWidget {
  const CityDonutChart({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CityData> data = [
      CityData('Delhi, India', 52),
      CityData('Surat, Gujarat, India', 48),
      CityData('Jaipur, Rajasthan, India', 44),
      CityData('Bangalore, Karnataka, India', 40),
      CityData('Kolkata, West Bengal, India', 36),
      CityData('Pune, Maharashtra, India', 32),
      CityData('Mumbai, Maharashtra, India', 28),
      CityData('Hyderabad, Telangana, India', 24),
      CityData('Ahmedabad, Gujarat, India', 20),
      CityData('Faridabad, Haryana, India', 16),
      CityData('Ghaziabad, Uttar Pradesh, India', 12),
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
              "Page Likes by City",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            SizedBox(
              height: 350,
              child: SfCircularChart(
                tooltipBehavior: TooltipBehavior(
                  enable: true,
                  format: 'point.x : point.y',
                ),

                series: <CircularSeries>[
                  DoughnutSeries<CityData, String>(
                    dataSource: data,

                    xValueMapper: (CityData d, _) => d.city,
                    yValueMapper: (CityData d, _) => d.value,

                    // ✅ CITY NAME + VALUE OUTSIDE
                    dataLabelMapper: (CityData d, _) =>
                        '${d.city}\n${d.value.toInt()}',

                    innerRadius: '60%',

                    dataLabelSettings: const DataLabelSettings(
                      isVisible: true,
                      labelPosition: ChartDataLabelPosition.outside,
                      connectorLineSettings: ConnectorLineSettings(
                        type: ConnectorType.curve,
                        length: '18%',
                      ),
                      textStyle: TextStyle(
                        fontSize: 10,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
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

class CityData {
  final String city;
  final double value;

  CityData(this.city, this.value);
}
