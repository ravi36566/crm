import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() => runApp(LeadsDashboardApp());

// ------- GLOBAL STATE --------
List<Map<String, dynamic>> _rows = [];
bool isLoading = true;
String search = "";
int pageNumber = 1;
int pageSize = 6;
int totalPages = 1;

class LeadsDashboardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leads Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF3F6F8),
      ),
      home: LeadsDashboardPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LeadsDashboardPage extends StatefulWidget {
  @override
  _LeadsDashboardPageState createState() => _LeadsDashboardPageState();
}

class _LeadsDashboardPageState extends State<LeadsDashboardPage> {
  String selectedAccount = 'Next Holidays India';
  String selectedCompany = 'Friends Travel & Tourism LLC-Delhi';

  final List<String> companyList = [
    'Friends Travel & Tourism LLC-Delhi',
    'a',
    'b',
    'c',
    'd',
    'e',
  ];

  String search = '';
  DateTime? _startDate;
  DateTime? _endDate;

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  String _formatApiDate(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _fetchLeadsData();
  }

  Future<void> _fetchLeadsData() async {
    setState(() {
      isLoading = true;
    });

    final DateTime from = _startDate ?? DateTime(2025, 9, 1);
    final DateTime to = _endDate ?? DateTime(2025, 9, 5);

    final String fromDate = _formatApiDate(from);
    final String toDate = _formatApiDate(to);

    final String url =
        'https://apicrmsocialinsider.par-ken.com/api/getapi/all-leads-paginated'
        '?pageNumber=$pageNumber&pageSize=$pageSize&fromDate=$fromDate&toDate=$toDate';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        totalPages = data['totalPages'] ?? 1;

        final List<dynamic> leads = data['data'] ?? [];

        _rows = leads
            .map<Map<String, dynamic>>(
              (e) => {
                'name': e['fullName'] ?? '',
                'email': e['email'] ?? '',
                'phone': e['phone'] ?? '',
                'form': e['formName'] ?? '',
                'pageId': e['pageId'] ?? '',
                'pageName': e['pageName'] ?? '',
                'created': e['createdTime'] ?? '',
                'leadgen': e['leadgenId'] ?? '',
                'campaign': e['campaignId'] ?? '',
                'formId': e['formId'] ?? '',
                'fields': e['fields'] ?? [],
              },
            )
            .toList();

        setState(() {
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      print('API ERROR: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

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



  // RAW DATA DIALOG
  void _showRawDataDialog(BuildContext context, Map<String, dynamic> leadData) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.code, color: Colors.blue),
              SizedBox(width: 10),
              Text('Raw Lead Data'),
            ],
          ),
          content: Container(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SelectableText(
                      const JsonEncoder.withIndent('  ').convert(leadData),
                      style: const TextStyle(
                        fontFamily: 'Monospace',
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Close'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          // Copy to clipboard functionality
                          // You can add clipboard package if needed
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Copied to clipboard'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        child: const Text('Copy JSON'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoSection({
    required String title,
    required IconData icon,
    required Color? color,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value ?? 'N/A',
              style: TextStyle(
                color: value != null && value.isNotEmpty
                    ? Colors.black54
                    : Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLarge = MediaQuery.of(context).size.width >= 1000;

    return Scaffold(
      key: _scaffoldKey,
      drawer: isLarge ? null : _buildDrawer(),
      body: Row(
        children: [
          if (isLarge) _buildSideBar(),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(isLarge),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(children: [_buildMainCard(context)]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSideBar() {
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

  Widget _buildDrawer() => Drawer(child: _buildSideBar());

  Widget _buildTopBar(bool isLarge) {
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
                    onPressed: () => _scaffoldKey.currentState!.openDrawer(),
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
                  onChanged: (v) => setState(() => selectedCompany = v!),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainCard(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 0,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: SocialAccountDropdown(
                selected: selectedAccount,
                onChanged: (value) {
                  setState(() => selectedAccount = value);
                },
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                children: [
                  // START DATE
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        DateTime? startDate = await showDatePicker(
                          context: context,
                          initialDate: _startDate ?? DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (startDate != null) {
                          setState(() {
                            _startDate = startDate;
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_today,
                                size: 18,
                                color: Colors.blue,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _startDate == null
                                    ? "Start Date"
                                    : _formatDate(_startDate!),
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // END DATE
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        DateTime? endDate = await showDatePicker(
                          context: context,
                          initialDate:
                              _endDate ?? (_startDate ?? DateTime.now()),
                          firstDate: _startDate ?? DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (endDate != null) {
                          setState(() {
                            _endDate = endDate;
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_today,
                                size: 18,
                                color: Colors.blue,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _endDate == null
                                    ? "End Date"
                                    : _formatDate(_endDate!),
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        if (_startDate != null && _endDate != null) {
                          await _fetchLeadsData();
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please select both Start & End Date",
                              ),
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.blue,
                        ),
                        child: const FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            "Show Leads",
                            style: TextStyle(fontSize: 14, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                color: const Color(0xFFEFF5FA),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    const Text(
                      "Leads",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: 250,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search",
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          isDense: true,
                        ),
                        onChanged: (v) =>
                            setState(() => search = v.toLowerCase()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildTable(),
            const SizedBox(height: 12),
            _buildPagination(),
          ],
        ),
      ),
    );
  }

  Widget _buildTable() {
    final filtered = _rows.where((r) {
      if (search.isEmpty) return true;
      return [
        r['name'],
        r['email'],
        r['phone'],
        r['form'],
        r['pageName'],
        r['leadgen'],
        r['campaign'],
        r['formId'],
      ].any(
        (v) => v != null && v.toString().toLowerCase().contains(search.trim()),
      );
    }).toList();

    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Container(
      decoration: const BoxDecoration(color: Colors.white),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowHeight: 36,
          dataRowHeight: 56,
          columns: const [
            DataColumn(
              label: Text(
                'Full Name',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Email',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Phone',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Form Name',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Page ID',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Page Name',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Created Time',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Leadgen ID',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Campaign ID',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Form ID',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            DataColumn(
              label: Text(
                'Action',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
          rows: filtered.map((r) {
            return DataRow(
              cells: [
                DataCell(Text(r['name'] ?? '')),
                DataCell(Text(r['email'] ?? '')),
                DataCell(Text(r['phone'] ?? '')),
                DataCell(Text(r['form'] ?? '')),
                DataCell(Text(r['pageId'] ?? '')),
                DataCell(Text(r['pageName'] ?? '')),
                DataCell(Text(r['created'] ?? '')),
                DataCell(Text(r['leadgen'] ?? '')),
                DataCell(Text(r['campaign'] ?? '')),
                DataCell(Text(r['formId'] ?? '')),
                DataCell(
                  InkWell(
                    onTap: () => showLeadDetailsPopup(context, r),
                    child: const Icon(
                      Icons.remove_red_eye_outlined,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildPagination() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text("Page $pageNumber/$totalPages"),
        const SizedBox(width: 8),
        IconButton(
          onPressed: pageNumber > 1
              ? () {
                  setState(() {
                    pageNumber--;
                  });
                  _fetchLeadsData();
                }
              : null,
          icon: const Icon(Icons.chevron_left),
        ),
        IconButton(
          onPressed: pageNumber < totalPages
              ? () {
                  setState(() {
                    pageNumber++;
                  });
                  _fetchLeadsData();
                }
              : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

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
