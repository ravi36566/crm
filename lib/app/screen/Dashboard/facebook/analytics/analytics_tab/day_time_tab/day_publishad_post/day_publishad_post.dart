import 'dart:math';
import 'package:flutter/material.dart';

class DayPublishadPost extends StatefulWidget {
  const DayPublishadPost({super.key});

  @override
  State<DayPublishadPost> createState() => _DayPublishadPostState();
}

class _DayPublishadPostState extends State<DayPublishadPost> {
  /// API DATA (hour -> posts)
  final Map<int, int> apiData = {
    1: 5,
    2: 3,
    3: 2,
    4: 1,
    5: 3,
    6: 2,
    7: 1,
    8: 3,
    9: 2,
    10: 1,
    11: 3,
    12: 2,
  };

  int? selectedHour;
  String tooltipText = "Click on hour line";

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

          /// ✅ RADIAL CHART CENTERED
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
          "Published Posts by Hour of Day",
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
          if (selectedHour != null)
            _buildDot(
              hour: selectedHour!,
              posts: apiData[selectedHour!] ?? 0,
            ),

          /// CENTER TOOLTIP
          _centerTooltip(),
        ],
      ),
    );
  }

  Widget _centerTooltip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
          ),
        ],
      ),
      child: Text(
        tooltipText,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }

  // ================= TAP LOGIC =================
  void _onChartTap(Offset tapPosition) {
    final Offset center =
        const Offset(chartSize / 2, chartSize / 2);

    final double dx = tapPosition.dx - center.dx;
    final double dy = tapPosition.dy - center.dy;

    final double distance = sqrt(dx * dx + dy * dy);

    /// Ignore taps outside the circle
    if (distance < 40 || distance > chartSize / 2) return;

    double angle = atan2(dy, dx);
    angle = angle < -pi / 2 ? angle + 2 * pi : angle;
    angle += pi / 2;

    final int hour =
        ((angle / (2 * pi)) * 24).floor() % 24;

    if (selectedHour == hour) return;

    final int posts = apiData[hour] ?? 0;

    setState(() {
      selectedHour = hour;
      tooltipText = posts > 0
          ? "$posts Post(s) at ${_formatHour(hour)}"
          : "No post at ${_formatHour(hour)}";
    });
  }

  // ================= DOT =================
  Widget _buildDot({required int hour, required int posts}) {
    final double angle = (hour / 24) * 2 * pi - pi / 2;
    final double radius = 85 + posts * 6;

    return Transform.translate(
      offset: Offset(
        cos(angle) * radius,
        sin(angle) * radius,
      ),
      child: Container(
        width: 12 + posts * 2,
        height: 12 + posts * 2,
        decoration: const BoxDecoration(
          color: Color(0xFF3D3B8E),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  // ================= HELPERS =================
  String _formatHour(int hour) {
    if (hour == 0) return "12am";
    if (hour < 12) return "${hour}am";
    if (hour == 12) return "12pm";
    return "${hour - 12}pm";
  }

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
    final Offset center =
        Offset(size.width / 2, size.height / 2);
    final double radius = size.width / 2;

    final Paint linePaint = Paint()
      ..color = Colors.grey.withOpacity(0.15)
      ..strokeWidth = 1;

    final TextPainter textPainter = TextPainter(
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );

    for (int i = 0; i < 24; i++) {
      final double angle =
          (i / 24) * 2 * pi - pi / 2;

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
        center.dx +
            cos(angle) * (radius + 12) -
            textPainter.width / 2,
        center.dy +
            sin(angle) * (radius + 12) -
            textPainter.height / 2,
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
