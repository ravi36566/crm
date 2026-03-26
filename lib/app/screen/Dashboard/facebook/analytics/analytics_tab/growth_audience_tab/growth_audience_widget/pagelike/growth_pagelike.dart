 
 import 'package:flutter/material.dart';

 Widget PageLikesCard() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Page Likes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Facebook Page Likes Deprecated',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.orange,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'In February 2025, Meta finally deprecated (removed) the Page Likes metric for Facebook Pages. They originally announced their intention in 2021. Although some pages still display likes publicly, they are expected to disappear soon since Meta no longer supports Page Likes API. You should now report using Followers instead.',
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: Colors.black87,
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }