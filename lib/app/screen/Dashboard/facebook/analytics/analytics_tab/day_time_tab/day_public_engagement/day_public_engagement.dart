import 'dart:math';
import 'package:flutter/material.dart';

class DayPublicEngagement extends StatefulWidget {
  const DayPublicEngagement({super.key});

  @override
  State<DayPublicEngagement> createState() => _DayPublicEngagementState();
}

class _DayPublicEngagementState extends State<DayPublicEngagement> {
  /// API DATA (hour -> engagement rate in percentage)
  final Map<int, double> engagementRates = {
    1: 2.5,
    2: 1.8,
    3: 1.2,
    4: 0.9,
    5: 1.3,
    6: 1.7,
    7: 2.1,
    8: 3.5,
    9: 4.2,
    10: 5.1,
    11: 6.3,
    12: 7.2,
  };

  int? selectedHour;
  String tooltipText = "Click on any hour";

  static const double chartSize = 280;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(),
          const SizedBox(height: 24),
          Center(
            child: _radialChart(),
          ),
        ],
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Engagement Rate by Hour",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.download, size: 16),
          label: const Text("Export CSV"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }

  // ================= RADIAL CHART =================
  Widget _radialChart() {
    return SizedBox(
      width: chartSize,
      height: 300,
      child: Stack(
        alignment: Alignment.center,
        children: [
          GestureDetector(
            onTapUp: (details) => _onChartTap(details.localPosition),
            child: CustomPaint(
              size: const Size(chartSize, chartSize),
              painter: _RadialClockPainter(),
            ),
          ),

          /// DOT (only selected hour)
          if (selectedHour != null && engagementRates.containsKey(selectedHour))
            _buildDot(hour: selectedHour!),

          /// CENTER TOOLTIP
          _centerTooltip(),
        ],
      ),
    );
  }

  Widget _centerTooltip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
          ),
        ],
        // border: Border.all(color: Colors.orange, width: 1),
      ),
      child: Text(
        tooltipText,
        style: TextStyle(
          fontSize: 13,
          // fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
    );
  }

  // ================= TAP LOGIC =================
  void _onChartTap(Offset tapPosition) {
    final Offset center = const Offset(chartSize / 2, chartSize / 2);

    final double dx = tapPosition.dx - center.dx;
    final double dy = tapPosition.dy - center.dy;

    final double distance = sqrt(dx * dx + dy * dy);

    /// Ignore taps outside the circle
    if (distance < 40 || distance > chartSize / 2) return;

    double angle = atan2(dy, dx);
    angle = angle < -pi / 2 ? angle + 2 * pi : angle;
    angle += pi / 2;

    final int hour = ((angle / (2 * pi)) * 24).floor() % 24;

    if (selectedHour == hour) return;

    final double engagementRate = engagementRates[hour] ?? 0.0;

    setState(() {
      selectedHour = hour;
      tooltipText = engagementRate > 0
          ? "${engagementRate.toStringAsFixed(1)}% Engagement Rate"
          : "No data available";
    });
  }

  // ================= DOT =================
  Widget _buildDot({required int hour}) {
    final double angle = (hour / 24) * 2 * pi - pi / 2;
    final double radius = 100; // Fixed radius

    return Transform.translate(
      offset: Offset(
        cos(angle) * radius,
        sin(angle) * radius,
      ),
      child: Container(
        width: 16,
        height: 16,
        decoration: const BoxDecoration(
          color: Colors.blue, // Single color for all dots
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 3,
            ),
          ],
        ),
      ),
    );
  }

  // ================= HELPERS =================
  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
        ),
      ],
    );
  }
}

/// ================= CLOCK PAINTER =================
class _RadialClockPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = size.width / 2;

    final Paint linePaint = Paint()
      ..color = Colors.grey.withOpacity(0.15)
      ..strokeWidth = 1;

    final TextPainter textPainter = TextPainter(
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );

    for (int i = 0; i < 24; i++) {
      final double angle = (i / 24) * 2 * pi - pi / 2;

      final Offset end = Offset(
        center.dx + cos(angle) * radius,
        center.dy + sin(angle) * radius,
      );

      canvas.drawLine(center, end, linePaint);

      textPainter.text = TextSpan(
        text: _formatHour(i),
        style: const TextStyle(
          fontSize: 10,
          color: Colors.blueAccent,
        ),
      );
      textPainter.layout();

      final Offset labelOffset = Offset(
        center.dx + cos(angle) * (radius + 12) - textPainter.width / 2,
        center.dy + sin(angle) * (radius + 12) - textPainter.height / 2,
      );

      textPainter.paint(canvas, labelOffset);
    }
  }

  String _formatHour(int hour) {
    if (hour == 0) return "12am";
    if (hour < 12) return "${hour}am";
    if (hour == 12) return "12pm";
    return "${hour - 12}pm";
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}