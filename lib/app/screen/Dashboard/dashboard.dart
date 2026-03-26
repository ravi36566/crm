import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/ads/ads.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics-tab.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/leads/leads.dart';

class SocialPlatformsPage extends StatefulWidget {
  @override
  _SocialPlatformsPageState createState() => _SocialPlatformsPageState();
}

class _SocialPlatformsPageState extends State<SocialPlatformsPage> {
  final List<_Platform> platforms = [
    _Platform('Google Ads', FontAwesomeIcons.google, Colors.red),
    _Platform('Facebook', FontAwesomeIcons.facebook, Colors.blue),
    _Platform('Instagram', FontAwesomeIcons.instagram, Colors.purple),
    _Platform('Twitter / X', FontAwesomeIcons.xTwitter, Colors.black87),
    _Platform('YouTube', FontAwesomeIcons.youtube, Colors.redAccent),
    _Platform('TikTok', FontAwesomeIcons.tiktok, Colors.black),
    _Platform('LinkedIn', FontAwesomeIcons.linkedin, Colors.blueAccent),
    _Platform('Pinterest', FontAwesomeIcons.pinterest, Colors.red),
  ];

  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Social Media Platforms'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(child: Icon(Icons.person)),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dashboard  >  Campaign  >  Social Media  >  Platforms',
              style: TextStyle(color: Colors.grey[600]),
            ),

            SizedBox(height: 12),

            Text(
              'Social Media Platforms',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
            ),

            SizedBox(height: 18),

            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),

                child: GridView.builder(
                  itemCount: platforms.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.width > 900
                        ? 4
                        : 2,
                    childAspectRatio: 0.9,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    return _buildItem(platforms[index], index);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(_Platform p, int index) {
    final bool selected = index == selectedIndex;

    return GestureDetector(
      onTap: () {
        setState(() => selectedIndex = index);

        _showOptionsDialog(p.name);
      },

      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? Colors.blue[50] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? Colors.blue : Colors.grey.shade300,
            width: selected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ICON
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: p.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(p.icon, color: p.color, size: 32),
            ),

            SizedBox(height: 12),

            // NAME
            Text(
              p.name,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  /// ---------------------------------------------------------
  /// UNIVERSAL DIALOG - sabhi icons par chalega
  /// ---------------------------------------------------------
  void _showOptionsDialog(String platformName) {
    int selectedOption = 0;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              title: Text("Profile"),

              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile(
                    title: Text("Leads"),
                    value: 1,
                    groupValue: selectedOption,
                    onChanged: (value) {
                      setState(() => selectedOption = value!);
                    },
                  ),
                  RadioListTile(
                    title: Text("Analytics"),
                    value: 2,
                    groupValue: selectedOption,
                    onChanged: (value) {
                      setState(() => selectedOption = value!);
                    },
                  ),
                  RadioListTile(
                    title: Text("Ads"),
                    value: 3,
                    groupValue: selectedOption,
                    onChanged: (value) {
                      setState(() => selectedOption = value!);
                    },
                  ),
                ],
              ),

              actions: [
                TextButton(
                  child: Text("Cancel"),
                  onPressed: () => Navigator.pop(context),
                ),

                ElevatedButton(
                  child: Text("VIEW"),
                  onPressed: () {
                    Navigator.pop(context);

                    /// 👉 Navigation Based on Selection
                    if (selectedOption == 1) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LeadsDashboardApp(),
                        ),
                      );
                    } else if (selectedOption == 2) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnalyticsDashboard(),
                        ),
                      );
                    } else if (selectedOption == 3) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Ads(),
                        ),
                      );
                    }
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _Platform {
  final String name;
  final IconData icon;
  final Color color;

  _Platform(this.name, this.icon, this.color);
}
