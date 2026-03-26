import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_feed/ads_feed_filter/ads_feed_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_feed/ads_top_post/ads_top_post.dart';

class AdsFeeed extends StatelessWidget {
  const AdsFeeed({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(8),
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          AdsFeedFilter(),
          SizedBox(height: 16),
          AdsTopPost(),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}
