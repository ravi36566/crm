import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/pagelike_city/pagelike_city_status/pagelike_city_status.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/worldmap_pagelike/CountryStatsTable/CountryStatsTable.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/audience/audience.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/filter/growth_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/followers/groeth_followers.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/page_aug-10th/page_aug-10th.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/pagelike/growth_pagelike.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/pagelike_city/pagelike_city.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/totel_followers_bd/totel_followers_bd.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/unfollows/growth_unfollows.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience_widget/worldmap_pagelike/worldmap_pagelike.dart';

class GrowthAudience extends StatefulWidget {
  const GrowthAudience({super.key});

  @override
  State<GrowthAudience> createState() =>
      _GrowthAudienceDashboardState();
}

class _GrowthAudienceDashboardState extends State<GrowthAudience> {
  String? _selectedPlatform = 'Data Grouping';
  String? _selectedTimeRange = 'Custom';

  DateTimeRange? customDateRange;

  final List<String> platforms = [
    'Data Grouping',
    'Data Grouping-Daily',
    'Data Grouping-Weekly',
    'Data Grouping-Monthly',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FilterWidgets.buildDropdown(
                  value: _selectedPlatform,
                  items: platforms,
                  onChanged: (value) {
                    setState(() {
                      _selectedPlatform = value;
                    });
                  },
                ),
                const SizedBox(width: 10),
                FilterWidgets.buildCustomDateButton(
                  context: context,
                  selectedTimeRange: _selectedTimeRange,
                  customDateRange: customDateRange,
                  onDateSelected: (range) {
                    setState(() {
                      customDateRange = range;
                      _selectedTimeRange = 'Custom';
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),

      // ✅ SAFE BODY STRUCTURE
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FollowersCard(),
            const SizedBox(height: 20),

            PageLikesCard(),
            const SizedBox(height: 20),

            FollowersGraphContainer(),
            const SizedBox(height: 20),

            unfollows(),
            const SizedBox(height: 20),

            Audience(),
            const SizedBox(height: 20),

            PageAug10th(),
            const SizedBox(height: 20),
            

            // ✅ IMPORTANT FIX: Map ko fixed height di
            Column(
              children: [
                SizedBox(height: 300, child: WorldAnalyticsMap()),
                const SizedBox(height: 16),
                const CountryStatsTable(),
              ],
            ),
            // CityDonutChart(),
             Column(
              children: [
                SizedBox( child: CityDonutChart()),
                const SizedBox(height: 16),
                 CityStatsTable(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
