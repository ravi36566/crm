import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// LEAD DETAILS POPUP FUNCTION
void showLeadDetailsPopup(
  BuildContext context,
  Map<String, dynamic> leadData,
) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        insetPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.92,
          child: Column(
            children: [
              // ---------- HEADER ----------
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue[700],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.person, color: Colors.white, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            leadData['name'] ?? 'No Name',
                            style: const TextStyle(  
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Lead Details",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // ---------- CONTENT ----------
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // BASIC INFO SECTION
                      _buildSectionBox(
                        title: "Basic Information",
                        icon: Icons.info_outline,
                        color: Colors.blue[700],
                        children: [
                          _buildCompactInfoRow('Full Name', leadData['name'], fontSize: 14),
                          _buildCompactInfoRow('Email', leadData['email'], fontSize: 14),
                          _buildCompactInfoRow('Phone', leadData['phone'], fontSize: 14),
                          _buildCompactInfoRow('Form Name', leadData['form'], fontSize: 14),
                          _buildCompactInfoRow('Created Time', leadData['created'], fontSize: 14),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // FACEBOOK INFO SECTION
                      _buildSectionBox(
                        title: "Facebook Information",
                        icon: FontAwesomeIcons.facebook,
                        color: Colors.blue[800],
                        children: [
                          _buildCompactInfoRow('Page ID', leadData['pageId'], fontSize: 13),
                          _buildCompactInfoRow('Page Name', leadData['pageName'], fontSize: 13),
                          _buildCompactInfoRow('Leadgen ID', leadData['leadgen'], fontSize: 13),
                          _buildCompactInfoRow('Campaign ID', leadData['campaign'], fontSize: 13),
                          _buildCompactInfoRow('Form ID', leadData['formId'], fontSize: 13),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // FORM SUBMITTED DATA SECTION
                      if (leadData["fields"] != null && (leadData["fields"] as List).isNotEmpty)
                        _buildSectionBox(
                          title: "Form Submitted Data",
                          icon: Icons.list_alt,
                          color: Colors.teal[700],
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey, width: 1),
                              ),
                              child: Column(
                                children: (leadData['fields'] as List)
                                    .map<Widget>((f) => _buildFieldItem(
                                          label: f['key'].toString().replaceAll('_', ' '),
                                          value: f['value'] ?? '',
                                        ))
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),

              // ---------- FOOTER ----------
              Container(
                color: Colors.grey.shade100,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Lead ID: ${leadData['leadgen'] ?? "N/A"}",
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      ),
                      child: const Text("Close", style: TextStyle(color: Colors.white, fontSize: 14)),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      );
    },
  );
}

// Helper widget for section boxes
Widget _buildSectionBox({
  required String title,
  required IconData icon,
  required Color? color,
  required List<Widget> children,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey[300]!, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: color?.withOpacity(0.1),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            border: Border(
              bottom: BorderSide(color: color!.withOpacity(0.2), width: 1),
            ),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
      ],
    ),
  );
}

// Compact info row with smaller font
Widget _buildCompactInfoRow(String label, String? value, {double fontSize = 14}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value ?? 'N/A',
            style: TextStyle(
              fontSize: fontSize,
              color: Colors.grey[900],
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    ),
  );
}

// Field item for form submitted data in boxes
Widget _buildFieldItem({required String label, required String value}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(color: Colors.grey[200]!, width: 1),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.all(10),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.grey[300]!, width: 1),
          ),
          child: Text(
            value.isNotEmpty ? value : 'Not provided',
            style: TextStyle(
              fontSize: 14,
              color: value.isNotEmpty ? Colors.grey[900] : Colors.grey[500],
            ),
          ),
        ),
      ],
    ),
  );
}