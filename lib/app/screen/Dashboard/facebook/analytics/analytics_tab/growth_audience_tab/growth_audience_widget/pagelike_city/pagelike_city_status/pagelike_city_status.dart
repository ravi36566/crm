import 'package:flutter/material.dart';

class CityStatsTable extends StatefulWidget {
  const CityStatsTable({super.key});

  @override
  State<CityStatsTable> createState() => _CityStatsTableState();
}

class _CityStatsTableState extends State<CityStatsTable> {
  bool showAll = false;

  @override
  Widget build(BuildContext context) {
    final data = [
      CityRow(1, 'Delhi, India', 37, 1, '2.70%'),
      CityRow(2, 'Surat, Gujarat, India', 30, 0, 'N/A'),
      CityRow(3, 'Jaipur, Rajasthan, India', 29, 5, '17.24%'),
      CityRow(4, 'Bangalore, Karnataka, India', 26, -1, '-3.85%'),
      CityRow(5, 'Kolkata, West Bengal, India', 23, -2, '-8.70%'),
      CityRow(6, 'Pune, Maharashtra, India', 21, 2, '9.52%'),
      CityRow(7, 'Mumbai, Maharashtra, India', 14, -1, '-7.14%'),
      CityRow(8, 'Hyderabad, Telangana, India', 10, 0, 'N/A'),
      CityRow(9, 'Ahmedabad, Gujarat, India', 8, -2, '-25.00%'),
      CityRow(10, 'Faridabad, Haryana, India', 7, 1, '14.29%'),
      CityRow(null, 'Other Cities', 356, 10, '2.81%'),
      CityRow(null, 'Total', 676, 20, '2.96%', isTotal: true),
    ];

    /// 👉 Show only first 5 by default
    final visibleData =
        showAll ? data : data.take(5).toList();

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _headerRow(),
            const Divider(height: 1),

            ...visibleData.map(_rowItem).toList(),

            const SizedBox(height: 12),

            /// 🔽 SHOW MORE / LESS BUTTON
            Center(
              child: TextButton(
                onPressed: () {
                  setState(() {
                    showAll = !showAll;
                  });
                },
                child: Text(
                  showAll ? 'Show Less' : 'Show More',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Header
  Widget _headerRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: const [
          Expanded(flex: 4, child: Text('CITY', style: _headerStyle)),
          Expanded(
              flex: 2,
              child: Text(
                'PAGE LIKES\nON AUG 10TH',
                style: _headerStyle,
                textAlign: TextAlign.right,
              )),
          Expanded(
              flex: 2,
              child: Text(
                'NET CHANGE',
                style: _headerStyle,
                textAlign: TextAlign.right,
              )),
          Expanded(
              flex: 2,
              child: Text(
                'GROWTH RATE',
                style: _headerStyle,
                textAlign: TextAlign.right,
              )),
        ],
      ),
    );
  }

  /// 🔹 Row
  Widget _rowItem(CityRow row) {
    final color = row.netChange > 0
        ? Colors.green
        : row.netChange < 0
            ? Colors.red
            : Colors.grey;

    final isBold = row.isTotal || row.index == null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              row.index != null
                  ? '${row.index}. ${row.city}'
                  : row.city,
              style: TextStyle(
                fontWeight:
                    isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              row.likes.toString(),
              textAlign: TextAlign.right,
              style: TextStyle(
                  fontWeight:
                      isBold ? FontWeight.bold : FontWeight.normal),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              row.netChange.toString(),
              textAlign: TextAlign.right,
              style: TextStyle(
                color: color,
                fontWeight:
                    isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              row.growth,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: row.growth.startsWith('-')
                    ? Colors.red
                    : Colors.blue,
                fontWeight:
                    isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

 class CityRow {
  final int? index;
  final String city;
  final int likes;
  final int netChange;
  final String growth;
  final bool isTotal;

  CityRow(
    this.index,
    this.city,
    this.likes,
    this.netChange,
    this.growth, {
    this.isTotal = false,
  });
}

const _headerStyle = TextStyle(
  fontSize: 12,
  fontWeight: FontWeight.w600,
  color: Colors.grey,
);
