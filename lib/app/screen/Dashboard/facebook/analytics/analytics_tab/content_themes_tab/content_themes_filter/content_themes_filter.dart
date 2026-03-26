import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/impresaions_filter/impresaions_filter.dart';

class ContentThemesFilter extends StatefulWidget {
  const ContentThemesFilter({super.key});

  @override
  State<ContentThemesFilter> createState() => _FilterToolbarState();
}

class _FilterToolbarState extends State<ContentThemesFilter> {
  String status = "Highest Private ER";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _dropdown(
              icon: Icons.flag_outlined,
              value: status,
              items: const ["Engagements", "Highest Private Engagements Pate (ER) ", "Impressions & Reach", "Highest Total Impressions"],
              onChanged: (v) => setState(() => status = v),
            ),
            ImpresaionsFilter(),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }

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
                (e) => DropdownMenuItem<String>(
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
}
