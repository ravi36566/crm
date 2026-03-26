import 'package:flutter/material.dart';

class AdsSummary extends StatelessWidget {
  const AdsSummary({super.key});

  @override
  Widget build(BuildContext context) {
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
              'Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF5FAFF),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  Row(
                    children: [
                      Expanded(
                        child: _BoxedItem(
                          value: '12',
                          label: 'Campaigns',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: _BoxedItem(
                          value: '13',
                          label: 'Ad Sets',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _BoxedItem(
                          value: '13',
                          label: 'Ads',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: _BoxedItem(
                          value: '₹ 29,153.46',
                          label: 'Amount Spent',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _BoxedItem(
                          value: '217,386',
                          label: 'Total Reach',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(), 
                      ),
                    ],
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

/// 🔹 Reusable small box widget
class _BoxedItem extends StatelessWidget {
  final String value;
  final String label;

  const _BoxedItem({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
