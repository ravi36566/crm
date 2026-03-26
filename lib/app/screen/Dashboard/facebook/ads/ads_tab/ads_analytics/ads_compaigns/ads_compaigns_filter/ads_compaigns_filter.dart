import 'package:flutter/material.dart';

class AdsCompaignsFilter extends StatefulWidget {
  const AdsCompaignsFilter({super.key});

  @override
  State<AdsCompaignsFilter> createState() => _FilterToolbarState();
}

class _FilterToolbarState extends State<AdsCompaignsFilter> {
  String dataGrouping = "Data Grouping";
  String tags = "Tags";
  String mediaType = "Media Type";
  String custom = "Custom";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _dropdown(
              icon: Icons.share,
              value: dataGrouping,
              items: const ["Data Grouping", "Data Grouping Daily"],
              onChanged: (v) => setState(() => dataGrouping = v),
            ),

            const SizedBox(width: 12),

            _searchField(),

            const SizedBox(width: 12),

            _dropdown(
              icon: Icons.sell_outlined,
              value: tags,
              items: const ["Festival", "Campaign", "Promotion"],
              onChanged: (v) => setState(() => tags = v),
            ),

            const SizedBox(width: 12),

            _dropdown(
              icon: Icons.grid_view_outlined,
              value: mediaType,
              items: const ["Image", "Video", "Carousel"],
              onChanged: (v) => setState(() => mediaType = v),
            ),

            const SizedBox(width: 12),

            _dropdown(
              icon: Icons.calendar_today_outlined,
              value: custom,
              items: const [
                "Today",
                "Last 7 Days",
                "Last 30 Days",
                "Custom Range",
              ],
              onChanged: (v) => setState(() => custom = v),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= DROPDOWN =================
  Widget _dropdown({
    required IconData icon,
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffE5E7EB)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: items.contains(value) ? value : null,
          hint: Row(
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 8),
              Text(value, style: const TextStyle(fontSize: 13)),
            ],
          ),
          icon: const Icon(Icons.keyboard_arrow_down),
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Text(e, style: const TextStyle(fontSize: 13)),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }

  Widget _searchField() {
    return SizedBox(
      width: 160,
      height: 40,
      child: TextField(
        decoration: InputDecoration(
          hintText: "Keyword",
          prefixIcon: const Icon(Icons.search, size: 18),
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Color(0xffE5E7EB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Color(0xffE5E7EB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Color(0xff3B82F6)),
          ),
        ),
      ),
    );
  }
}
