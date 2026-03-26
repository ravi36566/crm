
import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/eng_facbook_reactions/eng_facbook_reactions.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/eng_page_view/eng_page_view.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/eng_post_media/eng_post_media.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/eng_posts_privet/eng_posts_privet.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/eng_privet/eng_privet.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/eng_privet_rate_day/eng_privet_rate_day.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/engagement_filter/engagement_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/engagement_next_h_india/eng_next_h_india.dart';
class EngagementTab extends StatelessWidget {
  const EngagementTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
         primary: false,
      shrinkWrap: true,
      children: const [
        EngagementFilter(),
        SizedBox(height: 16),

        EngNextHIndia(),
        SizedBox(height: 16),

        EngFacbookReactions(),
        SizedBox(height: 16),

        EngPostMedia(),
        SizedBox(height: 16),

        EngPrivet(),
        SizedBox(height: 16),

        EngPrivetRateDay(),
        SizedBox(height: 16),

        EngPostsPrivet(),
        SizedBox(height: 16),
        EngPageView(),
      ],
    );
  }
}
