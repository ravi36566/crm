import 'package:flutter/material.dart';

Widget Audience() {
  return Card(
    elevation: 1,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          const Text(
            'Audience Insights based on Page Likes',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 16),

          // Subtitle
          const Text(
            'The Slow Removal of Facebook Page Demographics',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 12),

          // Content
          const Text(
            'In March 2024, Meta deprecated (removed) all age and gender demographics based on Page Likes and replaced it with age and gender demographics based on page-level reach. '
            'But it wasn\'t to last because in September 2024, Meta completely deprecated (removed) all age, gender and location demographics based on page-level reach leaving only location demographics based on Page Likes.\n\n'
            'In February 2025, Meta deprecated (removed) the Page Likes metric. We believe it\'s only a matter of time before location demographics will be removed too since demographic locations are based on Page Likes (not Followers). '
            'If this happens it will leave Facebook Pages with zero demographic data. This slow decline in demographic metric availability for Facebook Pages is disappointing and we hope Meta provide new demographic data for page owners in the near future.',
            style: TextStyle(fontSize: 14, height: 1.4, color: Colors.black87),
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    ),
  );
}
