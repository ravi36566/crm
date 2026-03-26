import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/dashbord_uihelpher/dashbord_uihelpher.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/content_themes_tab/content_themes.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/contentfeed_tab/content_feed.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/day_time_tab/day_time_tab.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/engagement_tab/engagement_tab.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/growth_audience_tab/growth_audience.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/impresaions_tab.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/link_clicks_tab/link_clicks.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/settings_analytics_tab/settings_analytics.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/summary_tab/summary_tab.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/video_view_tab/video_view.dart';

class AnalyticsDashboard extends StatefulWidget {
  const AnalyticsDashboard({super.key});

  @override
  State<AnalyticsDashboard> createState() => _AnalyticsDashboardState();
}

class _AnalyticsDashboardState extends State<AnalyticsDashboard>
    with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late final TabController _tabController;

  final List<String> tabs = [
    "Summary",
    "Content Feed",
    "Growth & Audience",
    "Impresaions",
    "Video View",
    "Engagement",
    "Link Clicks",
    "Day & Time",
    "Content & Themes",
    "Settings",
  ];

  late final List<Widget> tabViews;

  @override
  void initState() {
    super.initState();

    tabViews = [
      SummaryTab(),
      ContentFeed(),
      GrowthAudience(),
      Impresaions(),
      VideoView(), 
      EngagementTab(),
      LinkClicks(),
      DayTimeTab(), 
      ContentThemes(),
      SettingsAnalytics(), 
    ];

    ///  SAFETY CHECK (Debug mode only)
    assert(
      tabs.length == tabViews.length,
      "Tabs count and TabBarView count must be equal",
    );

    _tabController = TabController(
      length: tabs.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLarge = MediaQuery.of(context).size.width > 850;

    return Scaffold(
      key: _scaffoldKey,
      body: Column(
        children: [
          const DashbordUihelpher(),

          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Text(
                    "Analytics",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  indicatorColor: Colors.transparent,
                  labelColor: Colors.blue,
                  unselectedLabelColor: Colors.black54,
                  onTap: (_) => setState(() {}),

                  tabs: List.generate(
                    tabs.length,
                    (index) => Tab(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.blue,
                            width: 1.2,
                          ),
                          borderRadius: BorderRadius.circular(6),
                          color: _tabController.index == index
                              ? Colors.blue.withOpacity(0.2)
                              : Colors.transparent,
                        ),
                        child: Text(
                          tabs[index],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          ///  TAB VIEWS
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: tabViews,
            ),
          ),
        ],
      ),
    );
  }
}
