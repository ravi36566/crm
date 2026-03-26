import 'package:flutter/material.dart';

class PostsByMediaType extends StatelessWidget {
  const PostsByMediaType({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;

        return isMobile
            ? Column(
                children: [
                  _buildMediaTypeCard(
                    title: "Posts By Media Type",
                    items: [
                      _MediaTypeData(
                        name: "Multimedia",
                        subitem: "Next Holidays India (Facebook)",
                        value: 20,
                        color: const Color(0xff1E1B4B),
                        maxValue: 25,
                      ),
                      _MediaTypeData(
                        name: "Video",
                        value: 5,
                        color: const Color(0xff6D5BD0),
                        maxValue: 25,
                      ),
                    ],
                    showSubitems: true,
                  ),
                  const SizedBox(height: 16),
                  _buildMediaTypeCard(
                    title: "Public Engagements by Media Type",
                    items: [
                      _MediaTypeData(
                        name: "Multimedia",
                        value: 20,
                        color: const Color(0xff1E1B4B),
                        maxValue: 25,
                      ),
                      _MediaTypeData(
                        name: "Video",
                        value: 5,
                        color: const Color(0xff6D5BD0),
                        maxValue: 25,
                      ),
                    ],
                    showSubitems: false,
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: _buildMediaTypeCard(
                      title: "Posts By Media Type",
                      items: [
                        _MediaTypeData(
                          name: "Multimedia",
                          subitem: "Next Holidays India (Facebook)",
                          value: 20,
                          color: const Color(0xff1E1B4B),
                          maxValue: 25,
                        ),
                        _MediaTypeData(
                          name: "Video",
                          value: 5,
                          color: const Color(0xff6D5BD0),
                          maxValue: 25,
                        ),
                      ],
                      showSubitems: true,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMediaTypeCard(
                      title: "Public Engagements by Media Type",
                      items: [
                        _MediaTypeData(
                          name: "Multimedia",
                          value: 20,
                          color: const Color(0xff1E1B4B),
                          maxValue: 25,
                        ),
                        _MediaTypeData(
                          name: "Video",
                          value: 5,
                          color: const Color(0xff6D5BD0),
                          maxValue: 25,
                        ),
                      ],
                      showSubitems: false,
                    ),
                  ),
                ],
              );
      },
    );
  }

  Widget _buildMediaTypeCard({
    required String title,
    required List<_MediaTypeData> items,
    required bool showSubitems,
  }) {
    return Container(
      height: 360,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xffE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download, size: 14),
                label: const Text(
                  "Export CSV",
                  style: TextStyle(fontSize: 12),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffF28C28),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// Chart Area
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xffFAFAFA),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Column(
                children: [
                  /// Left and Right Number Labels
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "0",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "25",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  /// Divider Line
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    height: 1,
                    color: const Color(0xffE5E7EB),
                  ),

                  /// Chart Bars
                  Expanded(
                    child: ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: items.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: item.color,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  "${item.value}",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            if (item.subitem != null && showSubitems) ...[
                              const SizedBox(height: 4),
                              Padding(
                                padding: const EdgeInsets.only(left: 18),
                                child: Text(
                                  item.subitem!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                            ] else
                              const SizedBox(height: 8),

                            /// Bar Chart
                            Container(
                              height: 24,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(0xffF3F4F6),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  width: (item.value / item.maxValue) * 200,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: item.color,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        "${item.value}",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MediaTypeData {
  final String name;
  final String? subitem;
  final int value;
  final Color color;
  final int maxValue;

  _MediaTypeData({
    required this.name,
    this.subitem,
    required this.value,
    required this.color,
    required this.maxValue,
  });
}

/// ================== LEGEND ==================
class LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const LegendItem({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}