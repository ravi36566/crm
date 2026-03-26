import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_summary_tab/ads_engagement/ads_engagement.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_summary_tab/ads_filter/ads_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_summary_tab/ads_leades/ads_leades.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_summary_tab/ads_link_click/ads_link_click.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_summary_tab/ads_reach/ads_reach.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_summary_tab/page_like/page_like.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_summary_tab/ads_summary/ads_summary.dart';

class AdsTab extends StatelessWidget {
  const AdsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(8),
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          AdsFilter(),
          SizedBox(height: 16),
          AdsSummary(),
          SizedBox(height: 16),
          adsPageLikesCard(),
          SizedBox(height: 16),
          AdsReach(),
          SizedBox(height: 16),
          AdsLinkClick(),
          SizedBox(height: 16),
          AdsEngagement(),
          SizedBox(height: 16),
          AdsLeades(),
        ],
      ),
    );
  }
}
