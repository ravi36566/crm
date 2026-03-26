import 'package:flutter/material.dart';
import 'summary_tab_wedgets/summary_filter/summary_filter.dart';
import 'summary_tab_wedgets/summary_slider/summary_slider.dart';
import 'summary_tab_wedgets/summary_card/summary_card.dart';

class SummaryTab extends StatelessWidget {
  const SummaryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const FiltersSection(),
        const SizedBox(height: 15),
        const SummarySlider(),
        const SizedBox(height: 40),
        SummaryCard(),
      ],
    );
  }
}
