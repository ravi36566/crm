import 'package:flutter/material.dart';

class FilterWidgets {
  /// Dropdown Widget
  static Widget buildDropdown({
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: const Icon(Icons.arrow_drop_down_outlined),
          isDense: true,
          items: items.map((item) {
            return DropdownMenuItem<String>(value: item, child: Text(item));
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  /// Custom Date Button
  static Widget buildCustomDateButton({
    required BuildContext context,
    required String? selectedTimeRange,
    required DateTimeRange? customDateRange,
    required ValueChanged<DateTimeRange> onDateSelected,
  }) {
    final bool isActive = selectedTimeRange == 'Custom';

    return GestureDetector(
      onTap: () async {
        final DateTime initialDate = DateTime.now();

        final DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: initialDate,
          firstDate: DateTime(2020),
          lastDate: DateTime(2035),
          helpText: "SELECT DATE",
          confirmText: "OK",
          cancelText: "CANCEL",
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Colors.green,
                  onPrimary: Colors.white,
                  onSurface: Colors.black,
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(foregroundColor: Colors.green),
                ),
              ),
              child: child!,
            );
          },
        );

        if (pickedDate != null) {
          onDateSelected(DateTimeRange(start: pickedDate, end: pickedDate));
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.blue.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isActive ? Colors.blue : Colors.grey.shade300,
            width: isActive ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.calendar_month, size: 18),
            const SizedBox(width: 6),
            Text(
              customDateRange != null
                  ? "${customDateRange.start.day}/${customDateRange.start.month}"
                  : "Custom",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isActive ? Colors.blue : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
