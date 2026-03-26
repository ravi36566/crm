import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/settings_analytics_tab/connect_acount/connect_acount.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/settings_analytics_tab/connect_refresh/connect_refresh.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/settings_analytics_tab/profile_group/profile_group.dart';

class SettingsAnalytics extends StatelessWidget {
  const SettingsAnalytics({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          ConnectRefresh(),
          SizedBox(height: 16),
          ConnectedAccounts(),
          SizedBox(height: 16),
          ProfileGroup(),
        ],
      ),
    );
  }
}
