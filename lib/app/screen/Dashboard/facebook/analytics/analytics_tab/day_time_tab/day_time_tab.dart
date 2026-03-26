import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/day_time_tab/day_public_engagement/day_public_engagement.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/day_time_tab/day_for_week/day_for_week.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/day_time_tab/day_publishad_post/day_publishad_post.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/day_time_tab/dt_filter/dt_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/day_time_tab/time_for_date/time_for_date.dart';

class DayTimeTab extends StatelessWidget {
  const DayTimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      primary: false,
      shrinkWrap: true,
      children: [
        const DtFilter(),
        const SizedBox(height: 16),
        const DayForWeek(),
        const SizedBox(height: 16),
        const TimeForDate(),
        const SizedBox(height: 16),
        DayPublishadPost(), 
        const SizedBox(height: 16),
        DayPublicEngagement(),
      ],
    );
  }
}
