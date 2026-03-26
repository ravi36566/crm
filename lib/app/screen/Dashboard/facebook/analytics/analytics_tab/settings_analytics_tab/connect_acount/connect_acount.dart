import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ConnectedAccounts extends StatelessWidget {
  const ConnectedAccounts({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Connected Accounts",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 6),
          Text(
            "To add or remove profiles, click on your connected account to view all available profiles. Facebook and Instagram are managed together.",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          SizedBox(height: 16),

          _AccountCard(
            icon: FontAwesomeIcons.facebookF,
            iconBg: Color(0xFFE7F0FF),
            iconColor: Colors.blue,
            title: "Nitish Sharma",
            subtitle: "4 Profiles added by Nitish Sharma",
          ),
          SizedBox(height: 12),
          _AccountCard(
            icon: FontAwesomeIcons.youtube,
            iconBg: Color(0xFFFFE5E5),
            iconColor: Colors.red,
            title: "Digital Marketing India Team",
            subtitle: "@nextholidays_india added by Nitish Sharma",
          ),
        ],
      ),
    );
  }
}

/// ================= Account Card =================

class _AccountCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _AccountCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ///  Left icon box
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(child: FaIcon(icon, color: iconColor, size: 20)),
          ),
          const SizedBox(width: 12),

          /// 🔹 Text section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),

          /// 🔹 Right side 3 vertical icons
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.settings, size: 18, color: Colors.grey),
              SizedBox(height: 8),
              Icon(Icons.facebook, size: 18, color: Colors.grey),
              SizedBox(height: 8),
              FaIcon(FontAwesomeIcons.linkedinIn, size: 14, color: Colors.blue),
            ],
          ),
        ],
      ),
    );
  }
}
