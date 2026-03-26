import 'package:flutter/material.dart';

class CountryStat {
  final String flag;
  final String country;
  final int pageLikes;
  final int netChange;
  final String growthRate;

  CountryStat({
    required this.flag,
    required this.country,
    required this.pageLikes,
    required this.netChange,
    required this.growthRate,
  });
}

final List<CountryStat> countryStats = [
  CountryStat(
    flag: '🇮🇳',
    country: 'India',
    pageLikes: 670,
    netChange: 15,
    growthRate: '2.24%',
  ),
  CountryStat(
    flag: '🇦🇪',
    country: 'United Arab Emirates',
    pageLikes: 2,
    netChange: 0,
    growthRate: 'N/A',
  ),
  CountryStat(
    flag: '🇺🇸',
    country: 'United States of America',
    pageLikes: 1,
    netChange: 0,
    growthRate: 'N/A',
  ),
];

class CountryStatsTable extends StatelessWidget {
  const CountryStatsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: [
          _header(),
          const Divider(height: 1),

          ...countryStats.asMap().entries.map(
                (e) => _row(e.key + 1, e.value),
              ),

          const Divider(height: 1),
          _otherCountriesRow(),
          const Divider(height: 1),
          _totalRow(),
          const SizedBox(height: 8),
          _showLessButton(),
        ],
      ),
    );
  }

  /// ================= HEADER =================
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: const [
          _HeaderCell('COUNTRY', flex: 3),
          _HeaderCell('PAGE LIKES\nON AUG 10TH'),
          _HeaderCell('NET CHANGE\nAUG 3RD–10TH'),
          _HeaderCell('GROWTH RATE\nAUG 3RD–10TH'),
        ],
      ),
    );
  }

  /// ================= ROW =================
  Widget _row(int index, CountryStat data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          /// COUNTRY COLUMN
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Text(
                  '$index. ',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                Text(data.flag),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    data.country,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// PAGE LIKES
          _DataCell('${data.pageLikes}'),

          /// NET CHANGE
          _DataCell('${data.netChange}'),

          /// GROWTH RATE
          _DataCell(
            data.growthRate,
            color: Colors.blue,
          ),
        ],
      ),
    );
  }

  /// ================= OTHER COUNTRIES =================
  Widget _otherCountriesRow() {
    return const Padding(
      padding: EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'Other Countries',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _DataCell('0'),
          _DataCell('0'),
          _DataCell('0.00%'),
        ],
      ),
    );
  }

  /// ================= TOTAL =================
  Widget _totalRow() {
    return const Padding(
      padding: EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'Total',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          _DataCell('676'),
          _DataCell('15'),
          _DataCell('2.22%', color: Colors.blue),
        ],
      ),
    );
  }

  /// ================= BUTTON =================
  Widget _showLessButton() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(40),
        ),
        child: const Text('Show Less'),
      ),
    );
  }
}

/// ================= REUSABLE CELLS =================

class _HeaderCell extends StatelessWidget {
  final String text;
  final int flex;

  const _HeaderCell(this.text, {this.flex = 2});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: _headerStyle,
      ),
    );
  }
}

class _DataCell extends StatelessWidget {
  final String text;
  final Color? color;

  const _DataCell(this.text, {this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: color),
      ),
    );
  }
}

/// ================= TEXT STYLE =================
const TextStyle _headerStyle = TextStyle(
  fontSize: 11,
  fontWeight: FontWeight.bold,
  color: Colors.grey,
);
