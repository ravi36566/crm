import 'package:flutter/material.dart';

class SummarySlider extends StatelessWidget {
  const SummarySlider({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildSummaryCard(
            title: "Organic Impressions",
            value: "35,470",
            sub1: "Organic Impressions",
            percent: "+44%",
            percentColor: Colors.green,
            rateTitle: "17.49%",
            rateSubtitle: "Organic Reach Rate (ORR)",
            barColor: Colors.orange,
            bars: [47701, 32455, 36470],
            barDates: ["Jan 03 2025", "Nov 06 2025", "Jan 07 2025"],
            barSubDates: ["Mar 05 2025", "Jan 06 2025", "Jan 09 2025"],
          ),

          _buildSummaryCard(
            title: "Video Views",
            value: "42,948",
            sub1: "Reels Views (0-sec)",
            percent: "-18%",
            percentColor: Colors.grey,
            rateTitle: "",
            rateSubtitle: "",
            barColor: Colors.pink,
            bars: [5841, 62365, 42948],
            barDates: ["Jan 05 2025", "Mar 09 2025", "Jan 10 2025"],
            barSubDates: ["May 04 2025", "Jan 06 2025", "Jan 06 2025"],
          ),

          _buildSummaryCard(
            title: "Post Engagements",
            value: "393",
            sub1: "Private Engagements",
            percent: "+37%",
            percentColor: Colors.green,
            rateTitle: "5.92%",
            rateSubtitle: "Private Engagement Rate (ER)",
            barColor: Colors.cyan,
            bars: [425, 287, 393],
            barDates: ["Nov 05 2025", "Jan 08 2025", "Jan 07 2025"],
            barSubDates: ["Jan 05 2025", "Feb 06 2025", "Jan 06 2025"],
          ),

          _buildSummaryCard(
            title: "Growth",
            value: "2,280",
            sub1: "Followers on Sep 05",
            percent: "",
            percentColor: Colors.blue,
            rateTitle: "17",
            rateSubtitle: "Net Change in Followers",
            barColor: Colors.blue,
            bars: [2263, 2280],
            barDates: ["Sep 05 2025", "Jan 08 2025"],
            barSubDates: ["Jan 05 2025", "Feb 06 2025"],
          ),
        ],
      ),
    );
  }
}

Widget _buildSummaryCard({
  required String title,
  required String value,
  required String sub1,
  required String percent,
  required Color percentColor,
  required String rateTitle,
  required String rateSubtitle,
  required Color barColor,
  required List<int> bars,
  required List<String> barDates,
  required List<String> barSubDates,
}) {
  return Container(
    width: 280,
    margin: const EdgeInsets.only(right: 14),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),

        Container(
          height: 3,
          width: 120,
          decoration: BoxDecoration(
            color: barColor,
            borderRadius: BorderRadius.circular(3),
          ),
        ),

        const SizedBox(height: 15),

        Row(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10),
            if (percent.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: percentColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  percent,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: percentColor,
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 10),
        Text(sub1, style: const TextStyle(fontSize: 13, color: Colors.black54)),
        const SizedBox(height: 12),

        if (rateTitle.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rateTitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                rateSubtitle,
                style: const TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 10),
            ],
          ),

        Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 80),

        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(bars.length, (index) {
              final value = bars[index];
              final maxValue = bars.reduce((a, b) => a > b ? a : b);
              final height = (value / maxValue) * 100;

              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    value.toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 24,
                    height: height,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          barColor.withOpacity(0.8),
                          barColor.withOpacity(0.3),
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    barDates[index],
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                  ),
                  Text(
                    barSubDates[index],
                    style: const TextStyle(fontSize: 10, color: Colors.black38),
                  ),
                ],
              );
            }),
          ),
        ),
      ],
    ),
  );
}
