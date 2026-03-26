import 'package:flutter/material.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/avrage_rich_post/avrage_rich_post.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/imp_holiday_india/imp_holiday_india.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/impresaions_filter/impresaions_filter.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/organic_rich_rate/organic_rich_rate.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/post_media_type/post_media_type.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/analytics/analytics_tab/impresaions_tab/total_impresaions/total_impresaions.dart';

class Impresaions extends StatelessWidget {
  const Impresaions({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: const [
          ImpresaionsFilter(),
          ImpHolidayIndia(),
          SizedBox(height: 16),
          PostsByMediaType(),
          SizedBox(height: 16),
          TotalImpressionsPage(),
          SizedBox(height: 16),
          AvrageRichPost(),
          SizedBox(height: 16),
          OrganicReachRateByDay(),
        ],
      ),
    );
  }
}


