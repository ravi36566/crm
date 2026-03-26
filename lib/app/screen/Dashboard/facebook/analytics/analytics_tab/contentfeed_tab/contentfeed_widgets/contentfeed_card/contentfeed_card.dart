import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContentFeedSlider extends StatefulWidget {
  @override
  State<ContentFeedSlider> createState() => _ContentFeedState();
}

class _ContentFeedState extends State<ContentFeedSlider> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [

        const ContentfeedFilter(),

        const SizedBox(height: 10),

        /// 🔥 Horizontal Cards Slider
        SizedBox(
          height: 520,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            itemBuilder: (context, index) {
              return Container(
                width: 340,
                margin: const EdgeInsets.only(right: 16),
                child: ContentFeedCard(),   // 👇 Yahan neeche card ka code paste kiya hai
              );
            },
          ),
        ),
      ],
    );
  }
}


class ContentFeedCard extends StatefulWidget {
  final List<String>? tags;

  ContentFeedCard({this.tags});

  @override
  State<ContentFeedCard> createState() => _ContentFeedCardState();
}

class _ContentFeedCardState extends State<ContentFeedCard> {
  final TextEditingController _tagController = TextEditingController();

  List<String> _tags = [];

  @override
  void initState() {
    super.initState();

    _tags = widget.tags != null && widget.tags!.isNotEmpty
        ? List.from(widget.tags!)
        : [
            "#nextholidaysindia",
            "#traveltoartsform",
            "#exploreindia",
            "#backpackingindia",
            "#trendingreel",
            "#journeyofindia",
          ];
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 12),

            /// Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatColumn("Private Engagements", "28"),
                _buildStatColumn("Private ER", "36.84%"),
              ],
            ),

            SizedBox(height: 12),

            /// Description
            SizedBox(
              height: 50,
              child: Text(
                "✨ The real graduation after 12th is this — experiencing the country, "
                "understanding people, discovering yourself. 🧡",
                style: TextStyle(fontSize: 12, height: 1.3),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            SizedBox(height: 12),

            /// IMAGE
            Container(
              height: 240,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage(
                      "https://images.unsplash.com/photo-1541963463532-d68292c34b19"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(height: 12),

            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: Icon(Icons.flag, color: Colors.blue.shade800),
        ),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Next Holidays India",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            Text("@nextholidaysindia",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ],
    );
  }

  Widget _buildStatColumn(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: Colors.grey, fontSize: 10)),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade800,
          ),
        ),
      ],
    );
  }

  /// Bottom Stats Section
  Widget _buildBottomSection() {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("👥 76 people reached",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          SizedBox(height: 8),

          _buildStatItem("84 Post Impressions", "ORR: 7.04%"),
          _buildStatItem("82 Reels Views (0-sec)", ""),
          _buildStatItem("26 Video Views (3-sec)", "3-Sec VVR: 34.21%"),
          _buildStatItem("28 Private Engagements", "Private ER: 34.84%"),
          _buildStatItem("2 Public Engagements", "Public ER: 2.63%"),

          SizedBox(height: 12),

          Text("Automated Tags",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          SizedBox(height: 8),

          /// TAGS
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _tags
                .map(
                  (tag) => Chip(
                    label: Text(tag, style: TextStyle(fontSize: 10)),
                    deleteIcon: Icon(Icons.close, size: 16),
                    onDeleted: () => setState(() => _tags.remove(tag)),
                    visualDensity: VisualDensity.compact,
                  ),
                )
                .toList(),
          ),

          SizedBox(height: 12),

          /// Add Tag Field
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _tagController,
                  decoration: InputDecoration(
                    hintText: "Add New Tag",
                    hintStyle: TextStyle(fontSize: 12),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  if (_tagController.text.trim().isNotEmpty) {
                    setState(() {
                      _tags.add(_tagController.text.trim());
                      _tagController.clear();
                    });
                  }
                },
                child: Text("Apply", style: TextStyle(fontSize: 12)),
              ),
            ],
          ),

          SizedBox(height: 15),

          /// ACTION BUTTONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildIconButton(FontAwesomeIcons.facebook, "Facebook"),
              _buildIconButton(FontAwesomeIcons.thumbsUp, "Like"),
              _buildIconButton(FontAwesomeIcons.commentDots, "Message"),
              _buildIconButton(FontAwesomeIcons.share, "Share"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("• $title", style: TextStyle(fontSize: 11)),
        Text(value, style: TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }

  Widget _buildIconButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: Colors.blue.shade700),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10)),
      ],
    );
  }

  @override
  void dispose() {
    _tagController.dispose();
    super.dispose();
  }
}

class ContentfeedFilter extends StatelessWidget {
  const ContentfeedFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      alignment: Alignment.centerLeft,
      child: Text("FILTER UI HERE"),
    );
  }
}
