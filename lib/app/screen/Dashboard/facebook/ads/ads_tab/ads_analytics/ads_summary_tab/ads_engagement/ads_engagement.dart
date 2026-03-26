import 'package:flutter/material.dart';

class AdsEngagement extends StatelessWidget {
  const AdsEngagement({super.key});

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
                        "Engagement",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Optimization Goal: Profile And Page Engagement, Post Engagement, Replies",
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
                  children: const [
                    _ActionButton(
                      text: "View Ad",
                      color: Color(0xff1f4d6b),
                    ),
                    _ActionButton(
                      text: "View Details",
                      color: Colors.orange,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 🔹 Stats grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _stats.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isWide ? 5 : 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: isWide ? 1.6 : 2.2,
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
}

/// 🔹 Action Button
class _ActionButton extends StatelessWidget {
  final String text;
  final Color color;

  const _ActionButton({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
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

/// 🔹 Small stat box (overflow safe)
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
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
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

/// 🔹 Data model
class _StatData {
  final String value;
  final String title;
  const _StatData(this.value, this.title);
}

/// 🔹 Stats (image ke hisaab se)
const _stats = [
  _StatData("21,805", "Private Engagements"),
  _StatData("7,478", "Reactions, Comments & Share"),
  _StatData("₹ 0.04", "Cost Per Engagement (CPE) On Engagements"),
  _StatData("₹ 0.13", "Cost Per Engagement (CPE) On RCS"),
  _StatData("35.52%", "Private Engagement Rate (ER)"),
  _StatData("12.19%", "Engagement Rate On RCS"),
  _StatData("8", "Campaigns"),
  _StatData("₹ 952.00", "Amount Spent"),
  _StatData("96,321", "Reach"),
  _StatData("61,352", "Impressions"),
];
