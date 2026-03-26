import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/link_clicks_tab/link_click_throth_rate/link_click_throth_rate.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/link_clicks_tab/link_click_through/link_click_through.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/link_clicks_tab/link_clicks_filter/link_clicks_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/link_clicks_tab/link_next_holiday/link_next_holiday.dart';

class LinkClicks extends StatelessWidget {
  const LinkClicks({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      primary: false,
      shrinkWrap: true,
      children: const [
        LinkClicksFilter(),
        SizedBox(height: 16),
        LinkNextHoliday(),
        SizedBox(height: 16),
        LinkClickThrothRate(),
        SizedBox(height: 16),
        LinkClickThrough()
      ],
    );
  }
}
