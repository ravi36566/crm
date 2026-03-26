import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_settings/ads_account_group/ads_account_group.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_settings/ads_ad_acount/ads_ad_acount.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_settings/ads_connect/ads_connect.dart';

class AdsSettings extends StatelessWidget {
  const AdsSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(8),
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          AdsConnect(),
          SizedBox(height: 10),
          AdsAdAcount(),
          SizedBox(height: 10),
          AdsAccountGroup(),
        ],
      ),
    );
  }
}
