import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SocialAccountDropdown extends StatefulWidget {
  final String selected;
  final Function(String) onChanged;

  const SocialAccountDropdown({
    required this.selected,
    required this.onChanged,
  });

  @override
  _SocialAccountDropdownState createState() => _SocialAccountDropdownState();
}

class _SocialAccountDropdownState extends State<SocialAccountDropdown> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  final List<Map<String, dynamic>> accounts = [
    {
      "icon": Icons.facebook,
      "color": Colors.blue,
      "title": "Next Holidays India",
      "username": "@nextholydaysindia",
    },
    {
      "icon": FontAwesomeIcons.youtube,
      "color": Colors.red,
      "title": "Next Holidays India",
      "username": "@nextholydays_india",
    },
    {
      "icon": FontAwesomeIcons.instagram,
      "color": Colors.purple,
      "title": "Next Holidays India",
      "username": "@nextholydaysindia",
    },
    {
      "icon": FontAwesomeIcons.linkedin,
      "color": Colors.blue,
      "title": "Next Holidays UAE",
      "username": "@nextholydaysuae",
    },
    {
      "icon": FontAwesomeIcons.snapchat,
      "color": Colors.yellow,
      "title": "Next Holidays Snapchat",
      "username": "@nextholydays_snap",
    },
    {
      "icon": Icons.facebook,
      "color": Colors.blue,
      "title": "Next Holidays UAE",
      "username": "@nextholydayscom",
    },
  ];

  void _toggleDropdown() {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlay();
      Overlay.of(context).insert(_overlayEntry!);
    } else {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
    setState(() {});
  }

  OverlayEntry _createOverlay() {
    RenderBox box = context.findRenderObject() as RenderBox;
    Size size = box.size;

    return OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          offset: Offset(0, size.height + 6),
          link: _layerLink,
          showWhenUnlinked: false,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              color: Colors.white,
              child: Column(
                children: accounts.map((item) {
                  return InkWell(
                    onTap: () {
                      widget.onChanged(item["title"]);
                      _toggleDropdown();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: (item["color"] as Color)
                                .withOpacity(0.2),
                            child: Icon(item["icon"], color: item["color"]),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["title"],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                item["username"],
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggleDropdown,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black26),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: [
              const Icon(Icons.facebook, color: Colors.blue),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.selected,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    );
  }
}