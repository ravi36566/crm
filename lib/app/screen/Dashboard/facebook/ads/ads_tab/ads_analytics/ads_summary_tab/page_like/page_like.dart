import 'package:flutter/material.dart';

class adsPageLikesCard extends StatelessWidget {
  const adsPageLikesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width > 900;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Header row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Page Likes",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Optimization Goal: Page Likes",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                Wrap(
                  spacing: 8,
                  children: [
                    _actionButton(
                      text: "View Ad",
                      color: Color(0xff1f4d6b),
                    ),
                    _actionButton(
                      text: "View Details",
                      color: Colors.orange,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 🔹 Stats grid (responsive)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _stats.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isWide ? 5 : 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: isWide ? 1.8 : 2.4,
              ),
              itemBuilder: (context, index) {
                final item = _stats[index];
                return _StatBox(
                  title: item.title,
                  value: item.value,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  static Widget _actionButton({
    required String text,
    required Color color,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        elevation: 0,
      ),
      onPressed: () {},
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, color: Colors.white),
      ),
    );
  }
}

/// 🔹 Data
const _stats = [
  _StatData("444", "Page Like"),
  _StatData("₹ 1.80", "Cost Per Page Like (CPPL)"),
  _StatData("2.90%", "Page Like Rate (PLR)"),
  _StatData("₹ 795.95", "Amount Spent"),
  _StatData("15,230", "Reach"),
  _StatData("19,887", "Impressions"),
  _StatData("3", "Video Views (3 Sec)"),
  _StatData("248", "Private Engagements"),
];

class _StatData {
  final String value;
  final String title;
  const _StatData(this.value, this.title);
}

/// 🔹 Small stat box
class _StatBox extends StatelessWidget {
  final String title;
  final String value;

  const _StatBox({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
