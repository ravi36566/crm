import 'package:flutter/material.dart';

class FollowersCard extends StatelessWidget {
  const FollowersCard({super.key});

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
              'Followers',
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
                children: [
                  Row(
                    children: const [
                      Expanded(
                        child: _BoxedItem(
                          value: '722',
                          label: 'Followers on Aug 10',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: _BoxedItem(
                          value: '952',
                          label: 'Followers on Aug 3',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: const [
                      Expanded(
                        child: _BoxedItem(
                          value: '-230',
                          label: 'Net Change in Followers',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: _BoxedItem(
                          value: '18',
                          label: 'New Followers',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: const [
                      Expanded(
                        child: _BoxedItem(
                          value: '297',
                          label: 'Unfollows',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: _BoxedItem(
                          value: '-24.16%',
                          label: 'Growth Rate (GR)',
                        ),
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

/// 🔹 Private reusable item widget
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
