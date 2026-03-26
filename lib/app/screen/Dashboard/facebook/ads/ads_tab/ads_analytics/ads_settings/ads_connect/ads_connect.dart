import 'package:flutter/material.dart';

class AdsConnect extends StatelessWidget {
  const AdsConnect({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Connect Ad Accounts or Refresh connections",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          const _ConnectCard(
            title: "Connect Meta Ad Account",
            bgColor: Color(0xFFE6F6FF),
            icon: Icons.facebook,
            status: "",
          ),
          SizedBox(height: 10),

          const _ConnectCard(
            title: "Connect LinkedIn Ad Account",
            bgColor: Color(0xFFEAF3FF),
            icon: Icons.work,
            status: "Coming Soon",
          ),
          SizedBox(height: 10),

          const _ConnectCard(
            title: "Connect TikTok Ad Accounts",
            bgColor: Color(0xFFFFEEF0),
            icon: Icons.music_note,
            status: "Coming Soon",
          ),
        ],
      ),
    );
  }
}

class _ConnectCard extends StatelessWidget {
  final String title;
  final Color bgColor;
  final IconData icon;
  final String status;

  const _ConnectCard({
    required this.title,
    required this.bgColor,
    required this.icon,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(width: 10),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          if (status.isNotEmpty)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                status,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
