import 'package:flutter/material.dart';

class VideoNextHIndia extends StatelessWidget {
  const VideoNextHIndia({super.key});

  /// 🔹 Abhi static data
  /// 🔹 Future me API response se replace hoga
  List<VideoStatModel> get stats => [
        VideoStatModel('1', 'Video Post'),
        VideoStatModel('83', 'Reel Views (0-sec)'),
        VideoStatModel('26', 'Video Views (30-sec)'),
        VideoStatModel('4', 'Video Views (95%)'),
        VideoStatModel('0', 'Clicks to Play'),
        VideoStatModel('34.21%', 'Video View rate (3-sec VVR)'),
        VideoStatModel('5.26%', 'Video View Rate (3-Sec VVR)'),
        VideoStatModel('5.26%', 'Video View Rate (30-Sec VVR)'),
        VideoStatModel('4', 'Video Views (30-sec)'),
      ];

  @override
  Widget build(BuildContext context) {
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
          /// 🔹 HEADER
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

          /// 🔹 GRID (2 BOX PER ROW)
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

/// 🔹 SINGLE STAT BOX (API SAFE)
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

/// 🔹 MODEL (API ke liye)
class VideoStatModel {
  final String value;
  final String label;

  VideoStatModel(this.value, this.label);

  /// ✅ Jab API lagega
  factory VideoStatModel.fromJson(Map<String, dynamic> json) {
    return VideoStatModel(
      json['value'].toString(),
      json['label'].toString(),
    );
  }
}
