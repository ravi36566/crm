import 'package:flutter/material.dart';

  Widget FollowersGraphContainer() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: _buildFollowersGraph(),
      ),
    );
  }

  final List<FollowersData> followerData = [
    FollowersData('2025-08-04', 700),
    FollowersData('2025-08-05', 850),
    FollowersData('2025-08-06', 750),
    FollowersData('2025-08-07', 900),
    FollowersData('2025-08-08', 800),
    FollowersData('2025-08-09', 900),
    FollowersData('2025-08-10', 952),
  ];
  Widget _buildFollowersGraph() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with Title and Export Button
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Followers by Day',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Next Holidays India (Facebook)',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            // Export CSV Button (Bhagwa Background)
            Container(
              height: 35,
              decoration: BoxDecoration(
                color: Colors.orange,
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    print('Export CSV pressed');
                  },
                  borderRadius: BorderRadius.circular(4),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: Row(
                      children: [
                        Icon(
                          Icons.file_download_outlined,
                          size: 16,
                          color: Colors.white,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Export CSV',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Graph Container with Y-axis
        Container(
          height: 250,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Y-axis labels
              Container(
                width: 40,
                height: 200,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [1000, 900, 800, 700].map((value) {
                    return Text(
                      value.toString(),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(width: 8),

              // Graph area
              Expanded(
                child: Stack(
                  children: [
                    // Grid lines and chart
                    Container(
                      height: 200,
                      child: CustomPaint(
                        size: const Size(double.infinity, 200),
                        painter: LineChartPainter(followerData),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // X-axis dates
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: followerData.map((data) {
              return Container(
                margin: const EdgeInsets.only(right: 16),
                child: Text(
                  data.date,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
  // --------------------------
// Custom line chart painter for Followers
// --------------------------
class LineChartPainter extends CustomPainter {
  final List<FollowersData> data;
  LineChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final gridPaint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 0.5;

    // Fixed Y-axis range
    final minValue = 700;
    final maxValue = 1000;
    final yRange = maxValue - minValue;

    // Draw horizontal grid lines and Y-axis labels
    for (int i = 0; i <= 4; i++) {
      double y = i * (size.height / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    if (data.isEmpty) return;

    final points = <Offset>[];
    final xStep = size.width / (data.length - 1);
    final yScale = size.height / yRange;

    for (int i = 0; i < data.length; i++) {
      final x = i * xStep;
      // Calculate Y position based on fixed range (700-1000)
      final y = size.height - ((data[i].followers - minValue) * yScale);
      points.add(Offset(x, y));
    }

    // Draw the line
    final path = Path();
    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, paint);

    // Draw dots
    for (final point in points) {
      canvas.drawCircle(point, 4, dotPaint);
    }

    // Draw values above dots
    final textStyle = const TextStyle(color: Colors.black, fontSize: 10);
    for (int i = 0; i < data.length; i++) {
      final textPainter = TextPainter(
        text: TextSpan(text: data[i].followers.toString(), style: textStyle),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(points[i].dx - textPainter.width / 2, points[i].dy - 20),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
// --------------------------
// Followers data model
// --------------------------
class FollowersData {
  final String date;
  final int followers;
  FollowersData(this.date, this.followers);
}