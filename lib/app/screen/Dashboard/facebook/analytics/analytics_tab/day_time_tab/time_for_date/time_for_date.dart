import 'package:flutter/material.dart';

class TimeForDate extends StatelessWidget {
  const TimeForDate({super.key});

  @override
  Widget build(BuildContext context) {
    final days = [
      "Sunday",
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
    ];

    final times = [
      "12am", "4am", "8am", "12pm", "4pm", "8pm", "12am"
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Time of Day",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download, size: 16),
                label: const Text("Export CSV"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// DAY + TIMELINES
          Column(
            children: days.map((day) {
              return _dayRow(day, times);
            }).toList(),
          ),

          const SizedBox(height: 30),

          /// 🔽 BOTTOM INDICATORS (SHIFTED DOWN)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _sideIndicator(
                title: "Number of Posts",
                value: "2",
                heightFactor: 0.9,
                color: const Color(0xFF1C1B4F),
              ),
              _sideIndicator(
                title: "Engagement Rate",
                value: "2.22",
                heightFactor: 0.7,
                color: Colors.deepPurpleAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dayRow(String day, List<String> times) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              day,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),

            Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    /// LINE
                    Container(
                      height: 2,
                      color: Colors.blueAccent.withOpacity(0.3),
                    ),

                    /// DOT
                    Positioned(
                      left: 180,
                      child: Tooltip(
                        message:
                            "Number of posts: 1\nEngagement Rate: 2.22%",
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: const BoxDecoration(
                            color: Colors.blueAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                /// TIME LABELS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: times.map((t) {
                    return Text(
                      t,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.blueAccent,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// BOTTOM INDICATOR
  Widget _sideIndicator({
    required String title,
    required String value,
    required double heightFactor,
    required Color color,
  }) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 12)),
        const SizedBox(height: 6),
        Container(
          height: 120,
          width: 12,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 120 * heightFactor,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
