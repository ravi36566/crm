import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/contentfeed_tab/contentfeed_widgets/contentfeed_card/contentfeed_card.dart';

class ContentfeedFilter extends StatefulWidget {
  @override
  State<ContentfeedFilter> createState() => _DashboardPageStateCore();
}

class _DashboardPageStateCore extends State<ContentfeedFilter> {
  
  // NEW: Date selected
  DateTime? selectedDate;

  String dropdown1 = "Highest Private Engagement Rate (ER)";
  String dropdown2 = "Date Grouping";
  String dropdown3 = "Keyword";
  String dropdown4 = "Tags";
  String dropdown5 = "Media Type";

  // List<String> tags = [
  //   "#nextholidaysindia",
  //   "#traveltoartsform",
  //   "#exploreindia",
  //   "#backpackingindia",
  //   "#trendingreel",
  //   "#journeyofindia",
  // ];

  final List<Map<String, dynamic>> dropdown1Options = [
    {
      'group': 'Endgreements',
      'items': [
        'Highest Private Engagement Rate (ER)',
        'Highest Public Engagement Rate (ER)',
        'Highest Private Engagements',
        'Highest Public Engagements',
      ],
    },
    {
      'group': 'Highest Reactions',
      'items': ['Highest Likes', 'Highest Comments', 'Highest Shares'],
    },
    {
      'group': 'Data Grouping',
      'items': [
        'Impressions & Reach',
        'Highest Total Impressions',
        'Highest Organic Impressions',
        'Highest Paid Impressions',
      ],
    },
    {
      'group': 'Highest Organic Reach Rate (ORR)',
      'items': ['Highest Organic Reach'],
    },
    {
      'group': 'Video Views',
      'items': [
        'Highest Total Reels Views (0-sec)',
        'Highest Video View Rate (3-sec VVR)',
        'Highest Total Video Views (3-sec)',
        'Highest Organic Video Views (3-sec)',
      ],
    },
    {
      'group': 'Highest Video View Rate (95% VVR)',
      'items': [
        'Highest Total Video Views (95%)',
        'Highest Organic Video Views (95%)',
      ],
    },
    {
      'group': 'Date/Time Published',
      'items': ['Time Published (Most Recent)'],
    },
  ];

  final List<String> dropdown2Options = [
    "Date Grouping",
    "Date Grouping-Daily",
    "Date Grouping-Weekly",
    "Date Grouping-Monthly",
  ];

  final List<String> dropdown3Options = ["Keyword", "Travel", "Holiday", "India"];

  final List<String> dropdown4Options = [
    "Tags",
    "All Manual Tags",
    "All Hashtags & Mentions",
    "#Nextholidaysindia",
    "#Nextwebsitelunch",
    "#Nextwebsite",
    "#Journeyofindia",
    "#exploreindia",
    "Untagged Posts",
  ];

  final List<String> dropdown5Options = [
    "Media Type",
    "Select All",
    "Reels",
    "Video Post",
    "Multi Midia Post",
    "Images posts",
    "Link Post",
    "Text Posts",
  ];

  @override
  Widget build(BuildContext context) {
    return _buildPage(context);
  }

  Widget _buildPage(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  SizedBox(
                    width: 200,
                    child: _buildGroupedDropBox(dropdown1, dropdown1Options, (v) {
                      if (v != null) setState(() => dropdown1 = v);
                    }),
                  ),
                  SizedBox(width: 12),
                  SizedBox(
                    width: 150,
                    child: _buildDropBox(dropdown2, dropdown2Options, (v) {
                      setState(() => dropdown2 = v!);
                    }),
                  ),
                  SizedBox(width: 12),
                  SizedBox(
                    width: 120,
                    child: _buildDropBox(dropdown3, dropdown3Options, (v) {
                      setState(() => dropdown3 = v!);
                    }),
                  ),
                  SizedBox(width: 12),
                  SizedBox(
                    width: 120,
                    child: _buildDropBox(dropdown4, dropdown4Options, (v) {
                      setState(() => dropdown4 = v!);
                    }),
                  ),
                  SizedBox(width: 12),
                  SizedBox(
                    width: 120,
                    child: _buildDropBox(dropdown5, dropdown5Options, (v) {
                      setState(() => dropdown5 = v!);
                    }),
                  ),
                  SizedBox(width: 12),

                  /// ⭐ NEW — DATE PICKER BUTTON
                  InkWell(
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );

                      if (picked != null) {
                        setState(() {
                          selectedDate = picked;
                        });
                      }
                    },
                    child: Container(
                      width: 150,
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_month, size: 18),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              selectedDate == null
                                  ? "last Date 30 day"
                                  : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            SizedBox(
              height: 0,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Container(
                    width: 340,
                    margin: EdgeInsets.only(right: 16),
                    // child: ContentFeedCard(tags: tags),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ⭐ Grouped Dropdown UI
  Widget _buildGroupedDropBox(
    String currentValue,
    List<Map<String, dynamic>> groupedItems,
    ValueChanged<String?> onChanged,
  ) {
    return Container(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButton<String>(
        value: currentValue,
        underline: SizedBox(),
        isExpanded: true,
        items: [
          for (var group in groupedItems) ...[
            DropdownMenuItem(
              value: null,
              enabled: false,
              child: Text(
                group['group'],
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
            for (String item in group['items'])
              DropdownMenuItem(
                value: item,
                child: Text(
                  item,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14),
                ),
              ),
            DropdownMenuItem(value: null, enabled: false, child: Divider()),
          ],
        ],
        onChanged: onChanged,
      ),
    );
  }

  /// ⭐ Normal Dropdown UI
  Widget _buildDropBox(
    String currentValue,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Container(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButton<String>(
        value: currentValue,
        underline: SizedBox(),
        isExpanded: true,
        items: items
            .map(
              (value) => DropdownMenuItem(
                value: value,
                child: Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14),
                ),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
