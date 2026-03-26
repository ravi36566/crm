import 'package:flutter/material.dart';

class TopHeader extends StatelessWidget {
  final bool isLarge;
  final String selectedCompany;
  final List<String> companyList;
  final Function(String) onCompanyChanged;
  final Function()? onMenuPressed;

  TopHeader({
    required this.isLarge,
    required this.selectedCompany,
    required this.companyList,
    required this.onCompanyChanged,
    this.onMenuPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (!isLarge)
                  IconButton(
                    icon: const Icon(Icons.menu, size: 26),
                    onPressed: onMenuPressed,
                  ),
                const Spacer(),
                const CircleAvatar(child: Icon(Icons.person)),
                const SizedBox(width: 8),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black12, width: 1.2),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCompany,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded),
                  items: companyList
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => onCompanyChanged(v!),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}