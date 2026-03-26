import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_maps/maps.dart';

/// =======================
/// DATA MODEL
/// =======================
class CountryData {
  final String country;
  final double value;

  CountryData(this.country, this.value);
}

/// =======================
/// DATA
/// =======================
final List<CountryData> countryData = [
  CountryData('India', 680),
  CountryData('United States of America', 420),
  CountryData('China', 300),
];

/// =======================
/// WORLD MAP WIDGET
/// =======================
class WorldAnalyticsMap extends StatefulWidget {
  const WorldAnalyticsMap({Key? key}) : super(key: key);

  @override
  State<WorldAnalyticsMap> createState() => _WorldAnalyticsMapState();
}

class _WorldAnalyticsMapState extends State<WorldAnalyticsMap> {
  late final MapZoomPanBehavior _zoomPanBehavior;

  @override
  void initState() {
    super.initState();
    _zoomPanBehavior = MapZoomPanBehavior(
      enablePinching: true,
      enablePanning: true,
      enableDoubleTapZooming: true,
      zoomLevel: 1,
      minZoomLevel: 1,
      maxZoomLevel: 10,
    );
  }

  void _zoomIn() {
    setState(() {
      _zoomPanBehavior.zoomLevel =
          (_zoomPanBehavior.zoomLevel + 1).clamp(1.0, 10.0);
    });
  }

  void _zoomOut() {
    setState(() {
      _zoomPanBehavior.zoomLevel =
          (_zoomPanBehavior.zoomLevel - 1).clamp(1.0, 10.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// 🌍 MAP
        SfMaps(
          layers: [
            MapShapeLayer(
              zoomPanBehavior: _zoomPanBehavior,
              source: MapShapeSource.asset(
                'assets/images/countries.geojson',
                shapeDataField: 'ADMIN', // IMPORTANT
                dataCount: countryData.length,

                primaryValueMapper: (index) =>
                    countryData[index].country,

                shapeColorValueMapper: (index) =>
                    countryData[index].value,

                shapeColorMappers: const [
                  MapColorMapper(
                    from: 0,
                    to: 300,
                    color: Color(0xFFBBDEFB),
                  ),
                  MapColorMapper(
                    from: 301,
                    to: 600,
                    color: Color(0xFF64B5F6),
                  ),
                  MapColorMapper(
                    from: 601,
                    to: 1000,
                    color: Color(0xFF1976D2), // INDIA DARK
                  ),
                ],
              ),
              strokeColor: Colors.white,
              strokeWidth: 0.5,

              tooltipSettings:
                  const MapTooltipSettings(color: Colors.white),

              /// 🟦 TOOLTIP
              shapeTooltipBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    '${countryData[index].country}\n'
                    'Value: ${countryData[index].value.toInt()}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ],
        ),

        /// ➕➖ ZOOM BUTTONS
        Positioned(
          right: 12,
          bottom: 20,
          child: Column(
            children: [
              _ZoomButton(icon: Icons.add, onTap: _zoomIn),
              const SizedBox(height: 8),
              _ZoomButton(icon: Icons.remove, onTap: _zoomOut),
            ],
          ),
        ),
      ],
    );
  }
}

/// =======================
/// ZOOM BUTTON
/// =======================
class _ZoomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ZoomButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      shape: const CircleBorder(),
      color: Colors.white,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, size: 22, color: Colors.black),
        ),
      ),
    );
  }
}
