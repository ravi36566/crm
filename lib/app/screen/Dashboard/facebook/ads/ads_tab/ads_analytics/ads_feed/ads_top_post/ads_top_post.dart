import 'package:flutter/material.dart';

class AdsTopPost extends StatelessWidget {
  const AdsTopPost({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 700,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            width: 300,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 4,
              child: Column(
                children: [
                  //  Header
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color(0xFF2F80ED),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: Colors.white,
                              child: Icon(Icons.flight, color: Colors.red),
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Next Holidays India",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "Sponsored",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            _MetricBox(title: "Reach", value: "297,227"),
                            _MetricBox(title: "Impressions", value: "393,160"),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            _MetricBox(title: "Cost/Result", value: "\$31.26"),
                            _MetricBox(title: "CPM", value: "\$35.62"),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ⚪ Body
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Dreaming of your next international getaway? 🌍",
                            style: TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 6),

                          // 🖼️ Image
                          Center(
                            child: Image.asset(
                              "assets/images/manimage.jpg",
                              height: 300,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // 📋 Details like screenshot
                          _infoRow("Campaign:", "Carousel | Leads | 05 August 2025"),
                          _infoRow("Location:", "India: Delhi (+40 km), Ahmedabad, Mumbai"),
                          _infoRow("Optimise:", "On"),
                          _infoRow("Age:", "24-54"),
                          _infoRow("Placements:", "Feed on Desktop, Video Feeds..."),

                          const Spacer(),
                        ],
                      ),
                    ),
                  ),

                  // 🔵 Bottom Action Bar
                  Container(
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFF2F80ED),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(14),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        Icon(Icons.volume_up, color: Colors.white, size: 18),
                        Icon(Icons.facebook, color: Colors.white, size: 18),
                        _CountText("1K"),
                        Icon(Icons.comment, color: Colors.white, size: 18),
                        _CountText("12"),
                        Icon(Icons.share, color: Colors.white, size: 18),
                        _CountText("700"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 11, color: Colors.black87),
          children: [
            TextSpan(
              text: "$title ",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

// 🔢 Metric Box
class _MetricBox extends StatelessWidget {
  final String title;
  final String value;

  const _MetricBox({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 11)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// 🔢 Count text for bottom bar
class _CountText extends StatelessWidget {
  final String text;
  const _CountText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
