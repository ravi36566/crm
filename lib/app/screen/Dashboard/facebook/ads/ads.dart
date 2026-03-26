import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/dashbord_uihelpher/dashbord_uihelpher.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_compaigns/ads_compaigns.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_feed/ads_feeed.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_settings/ads_settings.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads_tab/ads_analytics/ads_summary_tab/ads_summary_tab.dart';

class Ads extends StatefulWidget {
  const Ads({super.key});

  @override
  State<Ads> createState() => _AdsAnalyticsState();
}

class _AdsAnalyticsState extends State<Ads>
    with TickerProviderStateMixin {

  late final TabController _tabController;

  final List<String> tabs = [
    "Summary",
    "Ads Feed",
    "Campaigns",
    "Settings",
  ];

  late final List<Widget> tabViews;

  @override
  void initState() {
    super.initState();

    tabViews = const [
      AdsTab(),   
      AdsFeeed(),  
      AdsCompaigns(),   
      AdsSettings(),  
    ];

    assert(
      tabs.length == tabViews.length,
      "Tabs and views count must be same",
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
    return Scaffold(
      backgroundColor: const Color(0xffeef3f8),
      body: SafeArea(
        child: Column(
          children: [
            const DashbordUihelpher(),
            const SizedBox(height: 12),

            //  Header + Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "Ads Analytics",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    indicatorColor: Colors.transparent,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.black87,

                    tabs: List.generate(
                      tabs.length,
                      (index) => Tab(
                        child: AnimatedBuilder(
                          animation: _tabController,
                          builder: (context, _) {
                            final bool isActive =
                                _tabController.index == index;

                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isActive
                                    ? const Color(0xff1f4d6b)
                                    : const Color(0xfff4f6f9),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isActive
                                      ? const Color(0xff1f4d6b)
                                      : Colors.grey.shade300,
                                ),
                              ),
                              child: Text(
                                tabs[index],
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isActive
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            ///  TAB CONTENT
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: tabViews,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
