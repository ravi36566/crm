import 'package:flutter/material.dart';

class SelectProfilesPage extends StatefulWidget {
  const SelectProfilesPage({super.key});

  @override
  State<SelectProfilesPage> createState() => _SelectProfilesPageState();
}

class _SelectProfilesPageState extends State<SelectProfilesPage> {
  final TextEditingController _groupController =
      TextEditingController(text: "Group Name");

  final List<Map<String, dynamic>> profiles = [
    {
      "name": "Next Holidays India",
      "username": "@nextholidaysindia",
      "icon": Icons.facebook,
      "selected": false,
    },
    {
      "name": "Next Holidays India",
      "username": "@nextholidaysindia",
      "icon": Icons.camera_alt,
      "selected": false,
    },
    {
      "name": "Next Holidays UAE",
      "username": "@nextholidayscom",
      "icon": Icons.facebook,
      "selected": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          "Select profiles to add",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1F4E79),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Edit Group",
                    style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _groupController,
                          decoration: const InputDecoration(
                            labelText: "Group Name",
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF1F4E79),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 14),
                        ),
                        child: const Text("Update"),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// ================= Profiles Group =================
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Profiles Group",
                    style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Please Note:\n"
                    "• Meta does not allow analytics access for stand-alone Instagram profiles.\n"
                    "• Only Professional Profiles connected to a Facebook page are supported.\n\n"
                    "• Instagram saves follower count from the day you connect.\n"
                    "• Only last 24-hours stories data is returned.",
                    style:
                        TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 16),

                  ListView.separated(
                    itemCount: profiles.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = profiles[index];
                      return ListTile(
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 4),
                        leading: CircleAvatar(
                          radius: 22,
                          backgroundColor:
                              const Color(0xFFEFF4FF),
                          child: Icon(
                            item["icon"],
                            color: Colors.blue,
                          ),
                        ),
                        title: Text(
                          item["name"],
                          style: const TextStyle(
                              fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          item["username"],
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey),
                        ),
                        trailing: Checkbox(
                          value: item["selected"],
                          onChanged: (val) {
                            setState(() {
                              item["selected"] = val;
                            });
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ================= Delete Group Header (Screenshot style) =================
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border:
                    Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Delete Groups",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      // delete group logic
                    },
                    icon: const Icon(Icons.delete_outline,
                        size: 16),
                    label: const Text("Delete Group"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= Common Card =================
  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: child,
    );
  }
}
