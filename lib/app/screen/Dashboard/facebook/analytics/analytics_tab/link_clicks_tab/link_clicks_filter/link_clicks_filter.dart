import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/impresaions_filter/impresaions_filter.dart';
class LinkClicksFilter extends StatelessWidget {
  const LinkClicksFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: const [
          ImpresaionsFilter()
        ],
      ),
    );
  }
}


