 
 import 'package:flutter/material.dart';
  final List<UnfollowsData> unfollowsData = [
    UnfollowsData('2025-08-03', -20),
    UnfollowsData('2025-08-04', -48),
    UnfollowsData('2025-08-05', -35),
    UnfollowsData('2025-08-06', -25),
    UnfollowsData('2025-08-07', -15),
    UnfollowsData('2025-08-08', -30),
    UnfollowsData('2025-08-09', -40),
    UnfollowsData('2025-08-10', -22),
  ];
 Widget unfollows() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title - Unfollows
            const Text(
              'Unfollows',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Unfollows data - 2025/08/04 -48
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '2025/08/04',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                  Text(
                    '-48',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),

            // Divider
            const Divider(height: 20, thickness: 1, color: Colors.grey),
            const SizedBox(height: 16),

            // GRAPH WITH Y-AXIS
            Container(
              height: 200,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Y-axis labels (0, -10, -20, -30, -40, -50)
                  Container(
                    width: 30,
                    height: 180,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [0, -10, -20, -30, -40, -50].map((value) {
                        return Text(
                          value.toString(),
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Graph area
                  Expanded(
                    child: Container(
                      height: 180,
                      child: CustomPaint(
                        painter: UnfollowsGraphPainter(unfollowsData),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Dates at the bottom
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: unfollowsData.map((data) {
                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    child: Text(
                      data.date.substring(8), // Show only day
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
  // --------------------------
// Unfollows Graph Painter
// --------------------------
class UnfollowsGraphPainter extends CustomPainter {
  final List<UnfollowsData> data;
  UnfollowsGraphPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Colors.red
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    final gridPaint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 0.5;

    // Draw horizontal grid lines
    for (int i = 0; i <= 5; i++) {
      double y = i * (size.height / 5);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    if (data.isEmpty) return;

    // Calculate points for the line
    List<Offset> points = [];
    double xStep = size.width / (data.length - 1);

    for (int i = 0; i < data.length; i++) {
      double x = i * xStep;
      // Convert unfollows count to Y position (0 to -50 range)
      // Since unfollows are negative, we use absolute value and map to height
      double y = (data[i].count.abs() / 50) * size.height;
      points.add(Offset(x, y));
    }

    // Draw the line
    Path path = Path();
    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, linePaint);

    // Draw dots
    for (final point in points) {
      canvas.drawCircle(point, 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// --------------------------
// Unfollows data model
// --------------------------
class UnfollowsData {
  final String date;
  final int count;
  UnfollowsData(this.date, this.count);
}
