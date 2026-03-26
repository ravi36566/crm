import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_compaigns/ads_compaigns_filter/ads_compaigns_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_compaigns/ads_compaigns_summary/ads_compaigns_summary.dart';

class AdsCompaigns extends StatelessWidget {
  const AdsCompaigns({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: const [
          AdsCompaignsFilter(),
          SizedBox(height: 16),
          AdsCompaignsSummary(),
        ],
      ),
    );
  }
}
