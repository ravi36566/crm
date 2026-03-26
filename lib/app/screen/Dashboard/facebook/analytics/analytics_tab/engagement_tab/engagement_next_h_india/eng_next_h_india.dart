import 'package:flutter/material.dart';

class EngNextHIndia extends StatelessWidget {
  const EngNextHIndia({super.key});

  List<StatModel> get stats => const [
        StatModel('4', 'Post by Profile'),
        StatModel('3,885', 'Page Views'),
        StatModel('4', 'Public Engagements'),
        StatModel('2.14%', 'Public Engagements Rate (ER)'),
        StatModel('30', 'Private Engagements'),
        StatModel('13.54%', 'Private Engagement Rate (ER)'),
        StatModel('2', 'Reactions'),
        StatModel('0', 'Comments'),
        StatModel('2', 'Shares'),
      ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              const Text(
                'Next Holidays India',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  '07/08/2025 - 05/09/2025',
                  style: TextStyle(fontSize: 11, color: Colors.blue),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1),

          /// 🔥 BOXES (2 PER ROW) - FIXED HEIGHT AND SPACING
          ...List.generate((stats.length / 2).ceil(), (rowIndex) {
            final firstIndex = rowIndex * 2;
            final secondIndex = firstIndex + 1;

            return Column(
              children: [
                if (rowIndex > 0) const SizedBox(height: 8), // ✅ पंक्तियों के बीच स्पेस
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 4), // ✅ बॉक्स के बीच स्पेस
                        child: StatBox(item: stats[firstIndex]),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 4), // ✅ बॉक्स के बीच स्पेस
                        child: secondIndex < stats.length
                            ? StatBox(item: stats[secondIndex])
                            : Container(), // खाली बॉक्स के लिए
                      ),
                    ),
                  ],
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

/// 🔹 SINGLE BOX - FIXED HEIGHT FOR UNIFORM SIZE
class StatBox extends StatelessWidget {
  final StatModel item;

  const StatBox({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return SizedBox( // ✅ सभी बॉक्स का साइज़ बराबर रखने के लिए
      height: 80, // ✅ फिक्स्ड ऊंचाई
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              item.value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: Text(
                item.label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// MODEL
class StatModel {
  final String value;
  final String label;

  const StatModel(this.value, this.label);
} 