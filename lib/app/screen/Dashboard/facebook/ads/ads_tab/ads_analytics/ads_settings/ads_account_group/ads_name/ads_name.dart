import 'package:flutter/material.dart';

class AdsName extends StatefulWidget {
  const AdsName({super.key});

  @override
  State<AdsName> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AdsName> {
  bool isFirstOn = false;
  bool isSecondOn = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Nitish Sharma",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          accountTile(
            title: "NH UAE",
            subtitle: "@595107205428390",
            value: isFirstOn,
            onChanged: (val) {
              setState(() {
                isFirstOn = val;
              });
            },
          ),
          const SizedBox(height: 12),

          accountTile(
            title: "Next Holidays India",
            subtitle: "@1909838742840023",
            value: isSecondOn,
            onChanged: (val) {
              setState(() {
                isSecondOn = val;
              });
            },
          ),
          const SizedBox(height: 20),

          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1f4e79),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text("Done"),
            ),
          )
        ],
      ),
    );
  }

  Widget accountTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundColor: Colors.blue,
            child: Icon(Icons.account_circle, color: Colors.white ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
          )
        ],
      ),
    );
  }
}
