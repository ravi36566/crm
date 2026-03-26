import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DashbordUihelpher extends StatefulWidget {
  const DashbordUihelpher({super.key});

  @override
  State<DashbordUihelpher> createState() => _TopBarWidgetState();
}

class _TopBarWidgetState extends State<DashbordUihelpher> {
  String selectedCompany = "Friends Travel & Tourism LLC-Delhi";

  final List<String> companyList = const [
    "Friends Travel & Tourism LLC-Delhi",
    "Company A",
    "Company B",
    "Company C",
  ];

  String selectedAccount = "Next Holidays India";

  @override
  Widget build(BuildContext context) {
    bool isLarge = MediaQuery.of(context).size.width > 850;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  TOP ROW (Back Button + Avatar)
            Row(
              children: [
                if (!isLarge)
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 22),
                    onPressed: () => Navigator.pop(context),
                  ),
                const Spacer(),
                const CircleAvatar(child: Icon(Icons.person)),
                const SizedBox(width: 8),
              ],
            ),

            const SizedBox(height: 35),

            // 🔹 COMPANY DROPDOWN
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black12, width: 1.2),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCompany,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded),
                  items: companyList.map((e) {
                    return DropdownMenuItem(
                      value: e,
                      child: Text(
                        e,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (v) {
                    setState(() => selectedCompany = v!);
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 🔹 SOCIAL ACCOUNT DROPDOWN
            SocialAccountDropdown(
              selected: selectedAccount,
              onChanged: (value) {
                setState(() => selectedAccount = value);
              },
            ),
          ],
        ),
      ),
    );
  }
}

//  SOCIAL ACCOUNT DROPDOWN (Overlay Style)

class SocialAccountDropdown extends StatefulWidget {
  final String selected;
  final Function(String) onChanged;

  const SocialAccountDropdown({
    super.key,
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
    final RenderBox box = context.findRenderObject() as RenderBox;
    final Size size = box.size;

    return OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          offset: Offset(0, size.height + 6),
          link: _layerLink,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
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
                            backgroundColor: item["color"].withOpacity(0.2),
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
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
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
