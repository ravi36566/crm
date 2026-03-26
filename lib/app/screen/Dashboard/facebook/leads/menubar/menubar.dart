import 'package:flutter/material.dart';

class MenuSidebar extends StatelessWidget {
  final bool isLarge;

  MenuSidebar({required this.isLarge});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: const Color(0xFF172033),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  Expanded(
                    child: Image.asset(
                      "assets/images/blueberry-bg.png",
                      fit: BoxFit.contain,
                      height: 70,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  _menuItem(Icons.dashboard, 'Dashboard'),
                  _menuItem(Icons.work, 'Comp Off Work'),
                  _menuItem(Icons.how_to_reg, 'Recruitment'),
                  _menuItem(Icons.bar_chart, 'Reports'),
                  _menuItem(Icons.people, 'HRMS'),
                  _menuItem(Icons.person, 'Employee Self Service'),
                  _menuItem(Icons.settings, 'Configurational Master'),
                  _menuItem(Icons.account_balance, 'Finance & Accounting'),
                  _menuItem(Icons.receipt, 'Expense Management'),
                  _menuItem(Icons.school, 'Learning Management'),
                  _menuItem(Icons.assessment, 'Performance Management'),
                  _menuItem(Icons.card_travel, 'Travel Management'),
                  _menuItem(Icons.payments, 'Payroll'),
                  _menuItem(Icons.gavel, 'Legal Department'),
                  _menuItem(Icons.hub, 'CRM'),
                  _menuItem(Icons.confirmation_number, 'Ticket Management'),
                  _menuItem(Icons.campaign, 'Campaign', selected: true),
                  _menuItem(Icons.lock, 'CRM Permission'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String label, {bool selected = false}) {
    return Container(
      color: selected ? const Color(0xFFF1872B) : Colors.transparent,
      child: ListTile(
        dense: true,
        leading: Icon(
          icon,
          color: selected ? Colors.white : Colors.white70,
          size: 20,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white70,
            fontSize: 14,
          ),
        ),
        horizontalTitleGap: 10,
        onTap: () {},
      ),
    );
  }
}