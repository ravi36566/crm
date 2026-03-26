import 'package:flutter/material.dart';

class FiltersSection extends StatelessWidget {
  const FiltersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //  Top Filters (Organic/Paid + Media Type)
        Row(
          children: const [
            Expanded(child: OrganicPaidDropdown()),
            SizedBox(width: 12),
            Expanded(child: MediaTypeDropdown()),
          ],
        ),

        const SizedBox(height: 12),

        //  Bottom Date Filter Info
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Text(
              "3 Posts filtered by:",
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color.fromARGB(24, 36, 151, 205),
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                "08/03/25 to 02/10/2025",
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Widget _filterDropdown({
  required String label,
  required IconData icon,
  required List<String> options,
  required String? selectedValue,
  required ValueChanged<String?> onChanged,
}) {
  return Container(
    height: 48,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.black12),
    ),
    child: PopupMenuButton<String>(
      onSelected: onChanged,
      itemBuilder: (context) => options
          .map((item) => PopupMenuItem(value: item, child: Text(item)))
          .toList(),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              selectedValue ?? label,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down_rounded),
        ],
      ),
    ),
  );
}

//  Organic Paid Dropdown
class OrganicPaidDropdown extends StatefulWidget {
  const OrganicPaidDropdown({super.key});

  @override
  State<OrganicPaidDropdown> createState() => _OrganicPaidDropdownState();
}

class _OrganicPaidDropdownState extends State<OrganicPaidDropdown> {
  String? _selectedValue;

  final List<String> _options = ['Organic', 'Paid'];

  @override
  Widget build(BuildContext context) {
    return _filterDropdown(
      label: "Organic/Paid",
      icon: Icons.search,
      options: _options,
      selectedValue: _selectedValue,
      onChanged: (value) {
        setState(() {
          _selectedValue = value;
        });
      },
    );
  }
}

//  Media Type Dropdown
class MediaTypeDropdown extends StatefulWidget {
  const MediaTypeDropdown({super.key});

  @override
  State<MediaTypeDropdown> createState() => _MediaTypeDropdownState();
}

class _MediaTypeDropdownState extends State<MediaTypeDropdown> {
  String? _selectedValue;

  final List<String> _mediaTypes = [
    'All Media',
    'Image',
    'Video',
    'GIF',
    'Document',
    'Audio',
    'Text',
  ];

  @override
  Widget build(BuildContext context) {
    return _filterDropdown(
      label: "Media Type",
      icon: Icons.smart_display_outlined,
      options: _mediaTypes,
      selectedValue: _selectedValue,
      onChanged: (value) {
        setState(() {
          _selectedValue = value;
        });
      },
    );
  }
}
