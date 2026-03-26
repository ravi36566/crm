import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ConnectRefresh extends StatelessWidget {
  const ConnectRefresh({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Connect Accounts or Refresh connections",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 16),

          _BigConnectTile(
            icon: FontAwesomeIcons.facebookF,
            bgColor: Color(0xFFE7F0FF),
            iconColor: Colors.blue,
            title: "Connect with Facebook & Instagram",
            subtitle:
                "Facebook pages and Instagram profiles (Business or Creator mode)",
          ),

          SizedBox(height: 16),

          _SmallConnectTile(
            icon: FontAwesomeIcons.youtube,
            bgColor: Color(0xFFFFE5E5),
            iconColor: Colors.red,
            title: "Connect with YouTube",
            subtitle: "YouTube Channels",
          ),
          SizedBox(height: 12),
          _SmallConnectTile(
            icon: FontAwesomeIcons.linkedinIn,
            bgColor: Color(0xFFE8F1FF),
            iconColor: Colors.blueAccent,
            title: "Connect with LinkedIn",
            subtitle: "LinkedIn Pages",
          ),
          SizedBox(height: 12),
          _SmallConnectTile(
            icon: FontAwesomeIcons.tiktok,
            bgColor: Color(0xFFF0F0F0),
            iconColor: Colors.black,
            title: "Connect with TikTok",
            subtitle: "TikTok Profiles",
          ),
          SizedBox(height: 12),
          _SmallConnectTile(
            icon: FontAwesomeIcons.xTwitter,
            bgColor: Color(0xFFEFEFEF),
            iconColor: Colors.black,
            title: "Connect with X",
            subtitle: "X Profiles",
          ),

          SizedBox(height: 18),

          Text(
            "Connect multiple Facebook, Instagram, LinkedIn, TikTok, X and YouTube accounts",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

/// ================= Big Tile =================

class _BigConnectTile extends StatelessWidget {
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _BigConnectTile({
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x11000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: FaIcon(icon, color: iconColor, size: 22),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

/// ================= Small Tile =================

class _SmallConnectTile extends StatelessWidget {
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _SmallConnectTile({
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x11000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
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
              child: Center(
                child: FaIcon(icon, color: iconColor, size: 18),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 11, color: Colors.grey)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
