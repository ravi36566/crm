import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/content_themes_tab/content_themes_day/content_themes_day.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/content_themes_tab/content_themes_filter/content_themes_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/content_themes_tab/themes/themes.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/content_themes_tab/themes_engagement_rate/themes_engagement_rate.dart';

class ContentThemes extends StatelessWidget {
  const ContentThemes({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          ContentThemesFilter(),
          SizedBox(height: 16),

          ContentThemesDay(),
          SizedBox(height: 16),
          Themes(),
          SizedBox(height: 16),
          ThemesEngagementRate(),
        ],
      ),
    );
  }
}
