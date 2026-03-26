import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:hrms_crm/app/screen/Dashboard/dashbord_uihelpher/dashbord_uihelpher.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/leads/action_button/action_button.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/leads/date_selactor/date_selactor.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/leads/menubar/menubar.dart';
import 'package:hrms_crm/app/screen/Dashboard/facebook/leads/top_heder/top_heder.dart';

// ---------------- GLOBAL STATE ----------------
List<Map<String, dynamic>> _rows = [];
bool isLoading = true;
String search = "";
int pageNumber = 1;
int pageSize = 6;
int totalPages = 1;

// ---------------- MAIN WIDGET ----------------
class LeadsDashboardApp extends StatefulWidget {
  @override
  _LeadsDashboardPageState createState() => _LeadsDashboardPageState();
}

class _LeadsDashboardPageState extends State<LeadsDashboardApp> {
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

  DateTime? _startDate;
  DateTime? _endDate;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _fetchLeadsData();
  }

  // ---------------- DATE FORMATTERS ----------------
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/' 
        '${date.year}';
  }

  String _formatApiDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // ---------------- API CALL ----------------
  Future<void> _fetchLeadsData() async {
    setState(() => isLoading = true);

    final from = _startDate ?? DateTime(2025, 9, 1);
    final to = _endDate ?? DateTime(2025, 9, 5);
    final url =
        'https://apicrmsocialinsider.par-ken.com/api/getapi/all-leads-paginated'
        '?pageNumber=$pageNumber'
        '&pageSize=$pageSize'
        '&fromDate=${_formatApiDate(from)}'
        '&toDate=${_formatApiDate(to)}';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body); 

        totalPages = data['totalPages'] ?? 1;
        final List leads = data['data'] ?? [];

        _rows = leads.map<Map<String, dynamic>>((e) => {
          'name': e['fullName'] ?? '',
          'email': e['email'] ?? '',
          'phone': e['phone'] ?? '',
          'form': e['formName'],
          'pageId': e['pageId'],
          'pageName': e['pageName'],
          'created': e['createdTime'],
          'leadgen': e['leadgenId'],
          'campaign': e['campaignId'],
          'formId': e['formId'],
          'fields': e['fields'] ?? [],
        }).toList();
      }
    } catch (e) {
      debugPrint("API ERROR: $e");
    }

    setState(() => isLoading = false);
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    final isLarge = MediaQuery.of(context).size.width >= 1000;

    return Scaffold(
      key: _scaffoldKey,
      drawer: isLarge ? null : Drawer(child: MenuSidebar(isLarge: isLarge)),
      body: Row(
        children: [
          if (isLarge) MenuSidebar(isLarge: isLarge),
          Expanded(
            child: Column(
              children: [
                TopHeader(
                  isLarge: isLarge,
                  selectedCompany: selectedCompany,
                  companyList: companyList,
                  onCompanyChanged: (v) => setState(() => selectedCompany = v),
                  onMenuPressed: () => _scaffoldKey.currentState!.openDrawer(),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(10),
                    child: _buildMainCard(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- MAIN CARD ----------------
  Widget _buildMainCard(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 0,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: SocialAccountDropdown(
              selected: selectedAccount,
              onChanged: (v) => setState(() => selectedAccount = v),
            ),
          ),

          DateRangePicker(
            startDate: _startDate,
            endDate: _endDate,
            onStartDateChanged: (d) => setState(() => _startDate = d),
            onEndDateChanged: (d) => setState(() => _endDate = d),
            onShowLeads: _fetchLeadsData,
            formatDate: _formatDate,
          ),

          Padding(
  padding: const EdgeInsets.all(10),
  child: Row(
    children: [
      const Text(
        "Leads",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      const Spacer(),
      SizedBox(
        width: 250,
        child: TextField(
          decoration: InputDecoration(
            hintText: "Search",
            prefixIcon: const Icon(Icons.search),
            isDense: true,

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.5,
              ),
            ),
          ),
          onChanged: (v) => setState(() => search = v.toLowerCase()),
        ),
      ),
    ],
  ),
),


          _buildTable(),
          _buildPagination(),
        ],
      ),
    );
  }

  // ---------------- TABLE ----------------
  Widget _buildTable() {
    final filtered = _rows.where((r) {
      if (search.isEmpty) return true;
      return [
        r['name'],
        r['email'],
        r['phone'],
      ].any((v) => v.toString().toLowerCase().contains(search));
    }).toList();

    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.all(30),
        child: CircularProgressIndicator(),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Full Name')),
          DataColumn(label: Text('Email')),
          DataColumn(label: Text('Phone')),
          DataColumn(label: Text('Action')),
        ],
        rows: filtered.map((r) {
          return DataRow(cells: [
            DataCell(Text(r['name'] ?? '')),
            DataCell(Text(r['email'] ?? '')),
            DataCell(Text(r['phone'] ?? '')),
            DataCell(
              InkWell(
                onTap: () => showLeadDetailsPopup(context, r),
                child: const Icon(Icons.remove_red_eye_outlined,
                    color: Colors.blue),
              ),
            ),
          ]);
        }).toList(),
      ),
    );
  }

  // ---------------- PAGINATION ----------------
  Widget _buildPagination() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text("Page $pageNumber / $totalPages"),
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: pageNumber > 1
              ? () {
                  pageNumber--;
                  _fetchLeadsData();
                }
              : null,
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: pageNumber < totalPages
              ? () {
                  pageNumber++;
                  _fetchLeadsData();
                }
              : null,
        ),
      ],
    );
  }
}
