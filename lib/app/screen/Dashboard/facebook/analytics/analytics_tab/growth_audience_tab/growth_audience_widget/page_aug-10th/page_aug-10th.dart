import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PageAug10th extends StatelessWidget {
  const PageAug10th({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 TITLE + BUTTON
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Page Likes by Region on Aug 10th",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download, size: 15),
                label: const Text("Export CSV"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 🔹 INFO BOX
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "We expect Facebook to remove Page Likes demographics in the near future.",
              style: TextStyle(color: Colors.black54),
            ),
          ),

          const SizedBox(height: 20),

          // 🔹 PIE CHART + LEGEND
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 160,
                height: 160,
                child: PieChart(
                  PieChartData(
                    centerSpaceRadius: 30,
                    sectionsSpace: 2,
                    sections: [
                      PieChartSectionData(
                        value: 675,
                        color: Colors.yellow,
                        radius: 55,
                        title: '',
                      ),
                      PieChartSectionData(
                        value: 1,
                        color: Colors.orange,
                        radius: 55,
                        title: '',
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 24),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _regionItem(color: Colors.yellow, name: "Asia", value: "675"),
                  const SizedBox(height: 12),
                  _regionItem(
                    color: Colors.orange,
                    name: "North America",
                    value: "1",
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 24),

          // 🔹 SCROLLABLE DATA TABLE (SLIDER)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              
              width: 600,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: DataTable(
                  columnSpacing: 28,
                  horizontalMargin: 16,
                  headingTextStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  dataTextStyle: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                  columns: const [
                    DataColumn(
                      label: Center(
                        child: Text("Region", textAlign: TextAlign.center),
                      ),
                    ),
                    DataColumn(
                      label: Center(
                        child: Text(
                          "Page Likes\non Aug 10th",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    DataColumn(
                      label: Center(
                        child: Text(
                          "Net Change\n(Aug 2nd – Aug 10th)",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    DataColumn(
                      label: Center(
                        child: Text(
                          "Growth Rate\n(Aug 2nd – Aug 10th)",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],

                  rows: const [
                    DataRow(
                      cells: [
                        DataCell(Text("Asia")),
                        DataCell(Text("675")),
                        DataCell(Text("15")),
                        DataCell(Text("2.22%")),
                      ],
                    ),
                    DataRow(
                      cells: [
                        DataCell(Text("North America")),
                        DataCell(Text("1")),
                        DataCell(Text("0")),
                        DataCell(Text("N/A")),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _regionItem({
    required Color color,
    required String name,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(name, style: const TextStyle(fontSize: 14)),
        const SizedBox(width: 6),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
