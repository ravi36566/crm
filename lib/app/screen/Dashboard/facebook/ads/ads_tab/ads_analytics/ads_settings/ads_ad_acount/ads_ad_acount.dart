import 'package:flutter/material.dart';

class AdsAdAcount extends StatelessWidget {
  const AdsAdAcount({super.key});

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
            "Connect Ad Accounts",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          // 🔹 Connected Card
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Row(
              children: [
                // 🔵 Meta icon box
                Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F6FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.facebook,
                      color: Colors.blue, size: 22),
                ),
                const SizedBox(width: 10),

                // 👤 Avatar
                const CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.black,
                  child: Icon(Icons.person, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 10),

                // 📝 Text
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Nitish Sharma",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "2 Ad Accounts added by Nitish Sharma",
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),

                // ✅ Check + Settings
                const Icon(Icons.check_circle,
                    color: Colors.green, size: 20),
                const SizedBox(width: 6),
                const Icon(Icons.settings,
                    color: Colors.black54, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
