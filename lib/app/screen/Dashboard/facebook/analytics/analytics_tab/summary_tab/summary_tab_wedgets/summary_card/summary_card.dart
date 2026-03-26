import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xfff2f4f7),
        body: SafeArea(
          child: Padding(padding: EdgeInsets.all(12), child: SummaryCard()),
        ),
      ),
    );
  }
}

// ===================== MODEL ====================

class CardModel {
  final String pageName;
  final String message;
  final String mediaUrl;
  final int likes;
  final int comments;
  final int shares;

  CardModel({
    required this.pageName,
    required this.message,
    required this.mediaUrl,
    required this.likes,
    required this.comments,
    required this.shares,
  });
}

// ===================== SUMMARY CARD ====================

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    //  ONLY ONE CARD DATA
    final CardModel post = CardModel(
      pageName: "Next Holidays India",
      message:
          "The real graduation after 12th is this — experiencing the country and discovering yourself.",
      mediaUrl: "https://images.unsplash.com/photo-1526778548025-fa2f459cd5c1",
      likes: 28,
      comments: 4,
      shares: 3,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Top posts by Highest Private Engagement Rate (ER)",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),

        //  SAME CARD CALLED 4 TIMES (HORIZONTAL)
        SizedBox(
          height: 600,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            itemBuilder: (context, index) {
              return PostCard(post: post);
            },
          ),
        ),
      ],
    );
  }
}

// ===================== POST CARD ======================

class PostCard extends StatelessWidget {
  final CardModel post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final int privateEngagements = post.likes + post.comments + post.shares;

    return Container(
      width: 320,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // ================= HEADER =================
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade600,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(14),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.flag, color: Colors.red, size: 16),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        post.pageName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _blueBox(
                      "Private Engagements",
                      privateEngagements.toString(),
                    ),
                    const SizedBox(width: 8),
                    _blueBox(
                      "Private ER",
                      "${(privateEngagements * 1.25).toStringAsFixed(2)}%",
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ================= CONTENT =================
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 12),

                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: NetworkImage(post.mediaUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // ================= METRICS =================
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                _metricRow(FontAwesomeIcons.users, "People Reached", "76"),
                _metricRow(
                  FontAwesomeIcons.chartColumn,
                  "Post Impressions",
                  "84",
                  "ORR 7.04%",
                ),
                _metricRow(
                  FontAwesomeIcons.play,
                  "Video Views (3-sec)",
                  "26",
                  "VR 34.21%",
                ),
                _metricRow(
                  FontAwesomeIcons.thumbsUp,
                  "Private Engagements",
                  privateEngagements.toString(),
                  "ER 34.84%",
                ),
                _metricRow(
                  FontAwesomeIcons.comments,
                  "Public Engagements",
                  "2",
                  "ER 2.63%",
                ),

                const SizedBox(height: 10),

                // ================= ACTION BAR =================
                Container(
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade600,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(Icons.facebook, color: Colors.white, size: 18),
                      Icon(Icons.thumb_up, color: Colors.white, size: 18),
                      Icon(Icons.comment, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= HELPERS =================

  static Widget _blueBox(String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.blue.shade700,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _metricRow(
    IconData icon,
    String title,
    String value, [
    String? right,
  ]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              FaIcon(icon, size: 13, color: Colors.blue),
              const SizedBox(width: 6),
              Text(title, style: const TextStyle(fontSize: 12)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (right != null)
                Text(
                  right,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
