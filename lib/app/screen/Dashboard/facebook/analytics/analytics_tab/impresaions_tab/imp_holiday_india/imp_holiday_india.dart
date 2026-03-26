import 'package:flutter/material.dart';

class ImpHolidayIndia extends StatelessWidget {
  const ImpHolidayIndia({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      _StatData('4', 'Posts'),
      _StatData('252', 'Impressions (Organic + Paid)'),
      _StatData('251', 'Impressions (Organic)'),
      _StatData('0', 'Impressions'),
      _StatData('4.62%', 'Organic Reach Rate (ORR)'),
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///  HEADER
          Row(
            children: [
              const Text(
                'Next Holidays India',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  '07/08/2025 - 05/09/2025',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 0),

          ///  GRID (FIXED HEIGHT)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stats.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2, 
            ),
            itemBuilder: (context, index) {
              final item = stats[index];
              return _StatBox(
                value: item.value,
                label: item.label,
              );
            },
          ),
        ],
      ),
    );
  }
}

///  SINGLE STAT BOX (OVERFLOW FIXED)
class _StatBox extends StatelessWidget {
  final String value;
  final String label;

  const _StatBox({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 6),

          Expanded(
            child: Text(
              label,
              softWrap: true,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ), 
          ),
        ],
      ),
    );
  }
}

class _StatData {
  final String value;
  final String label;

  _StatData(this.value, this.label);
}
