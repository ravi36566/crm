import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_settings/ads_account_group/ads_delete_group/ads_delete_group.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_settings/ads_account_group/ads_edit_group/ads_edit_group.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_settings/ads_account_group/ads_name/ads_name.dart';
class SelectAdAcountAdd extends StatelessWidget {
  const SelectAdAcountAdd({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color.fromARGB(255, 124, 32, 32),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              AdsEditGroup(),
              SizedBox(height: 16),
              AdsName(),
              SizedBox(height: 16),
              DeleteGroupTile(),
            ],
          ),
        ),
      ),
    );
  }
}




