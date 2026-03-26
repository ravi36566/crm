import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/video_view_tab/video_next_h_india/video_next_h_india.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/video_view_tab/video_post%20_view/video_post_view.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/video_view_tab/video_view_filter/video_view_filter.dart';

class VideoView extends StatelessWidget {
  const VideoView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: const [
          VideoViewFilter(),
          SizedBox(height: 16),
          VideoNextHIndia(),
          SizedBox(height: 16),
          VideoPostView()
        ],
      ),
    );
  }
}
