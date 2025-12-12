// lib/pages/application_tracking_page.dart
import 'package:admin/widgets/application_details_modal.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ApplicationTrackingPage extends StatefulWidget {
  const ApplicationTrackingPage({super.key});

  @override
  State<ApplicationTrackingPage> createState() =>
      _ApplicationTrackingPageState();
}

class _ApplicationTrackingPageState extends State<ApplicationTrackingPage> {
  // ---------------- EXPANDED SAMPLE DATA WITH EXTRA FIELDS ----------------
  final List<Application> _applications = [
    Application(
      id: 'APP-001',
      businessName: 'Tech Innovations Ltd',
      applicantName: 'John Smith',
      industry: 'Technology',
      region: 'Buffalo City Metro',
      municipality: 'East London',
      funder: 'NYDA',
      submittedDate: DateTime.now().subtract(const Duration(days: 2)),
      status: ApplicationStatus.underReview,
      amount: 500000,
      opportunitiesMatched: 4,
      submitted: true,
      missingRequirements: false,
      timesViewed: 10,
    ),
    Application(
      id: 'APP-002',
      businessName: 'Green Energy Solutions',
      applicantName: 'Sarah Johnson',
      industry: 'Renewable Energy',
      region: 'Chris Hani District',
      municipality: 'Cofimvaba',
      funder: 'SEFA',
      submittedDate: DateTime.now().subtract(const Duration(days: 5)),
      status: ApplicationStatus.pending,
      amount: 750000,
      opportunitiesMatched: 3,
      submitted: true,
      missingRequirements: true,
      timesViewed: 6,
    ),
    Application(
      id: 'APP-003',
      businessName: 'Urban Farming Co-op',
      applicantName: 'Mike Chen',
      industry: 'Agriculture',
      region: 'OR Tambo District',
      municipality: 'Mthatha',
      funder: 'NEF',
      submittedDate: DateTime.now().subtract(const Duration(days: 1)),
      status: ApplicationStatus.approved,
      amount: 300000,
      opportunitiesMatched: 2,
      submitted: true,
      missingRequirements: false,
      timesViewed: 14,
    ),
    Application(
      id: 'APP-004',
      businessName: 'Creative Design Studio',
      applicantName: 'Emma Wilson',
      industry: 'Creative',
      region: 'Nelson Mandela Bay',
      municipality: 'Gqeberha',
      funder: 'Other',
      submittedDate: DateTime.now().subtract(const Duration(days: 7)),
      status: ApplicationStatus.rejected,
      amount: 200000,
      opportunitiesMatched: 5,
      submitted: true,
      missingRequirements: true,
      timesViewed: 3,
    ),
    Application(
      id: 'APP-005',
      businessName: 'Digital Marketing Pro',
      applicantName: 'David Brown',
      industry: 'Technology',
      region: 'Sarah Baartman District',
      municipality: 'Komani',
      funder: 'NYDA',
      submittedDate: DateTime.now().subtract(const Duration(days: 3)),
      status: ApplicationStatus.underReview,
      amount: 450000,
      opportunitiesMatched: 3,
      submitted: true,
      missingRequirements: false,
      timesViewed: 8,
    ),
    Application(
      id: 'APP-006',
      businessName: 'Organic Food Hub',
      applicantName: 'Lisa Green',
      industry: 'Agriculture',
      region: 'Amathole District',
      municipality: 'Zwelitsha',
      funder: 'SEFA',
      submittedDate: DateTime.now().subtract(const Duration(days: 10)),
      status: ApplicationStatus.pending,
      amount: 600000,
      opportunitiesMatched: 4,
      submitted: true,
      missingRequirements: true,
      timesViewed: 5,
    ),
    Application(
      id: 'APP-007',
      businessName: 'Solar Power Systems',
      applicantName: 'Robert Taylor',
      industry: 'Renewable Energy',
      region: 'Joe Gqabi District',
      municipality: 'Aliwal North',
      funder: 'NEF',
      submittedDate: DateTime.now().subtract(const Duration(days: 4)),
      status: ApplicationStatus.approved,
      amount: 850000,
      opportunitiesMatched: 6,
      submitted: true,
      missingRequirements: false,
      timesViewed: 12,
    ),
    Application(
      id: 'APP-008',
      businessName: 'Artisan Crafts Collective',
      applicantName: 'Maria Garcia',
      industry: 'Creative',
      region: 'Alfred Nzo District',
      municipality: 'Queenstown',
      funder: 'Other',
      submittedDate: DateTime.now().subtract(const Duration(days: 6)),
      status: ApplicationStatus.rejected,
      amount: 150000,
      opportunitiesMatched: 2,
      submitted: true,
      missingRequirements: false,
      timesViewed: 4,
    ),
    Application(
      id: 'APP-009',
      businessName: 'Mobile App Developers',
      applicantName: 'James Wilson',
      industry: 'Technology',
      region: 'Buffalo City Metro',
      municipality: 'East London',
      funder: 'NYDA',
      submittedDate: DateTime.now().subtract(const Duration(days: 8)),
      status: ApplicationStatus.underReview,
      amount: 350000,
      opportunitiesMatched: 3,
      submitted: true,
      missingRequirements: true,
      timesViewed: 9,
    ),
    Application(
      id: 'APP-010',
      businessName: 'Aquaculture Farm',
      applicantName: 'Patricia Lee',
      industry: 'Agriculture',
      region: 'OR Tambo District',
      municipality: 'Mthatha',
      funder: 'SEFA',
      submittedDate: DateTime.now().subtract(const Duration(days: 12)),
      status: ApplicationStatus.pending,
      amount: 700000,
      opportunitiesMatched: 5,
      submitted: true,
      missingRequirements: false,
      timesViewed: 7,
    ),
    Application(
      id: 'APP-011',
      businessName: 'Wind Energy Project',
      applicantName: 'Thomas Clark',
      industry: 'Renewable Energy',
      region: 'Chris Hani District',
      municipality: 'Cofimvaba',
      funder: 'NEF',
      submittedDate: DateTime.now().subtract(const Duration(days: 9)),
      status: ApplicationStatus.approved,
      amount: 1200000,
      opportunitiesMatched: 7,
      submitted: true,
      missingRequirements: false,
      timesViewed: 15,
    ),
    Application(
      id: 'APP-012',
      businessName: 'Fashion Design Studio',
      applicantName: 'Sophia Martinez',
      industry: 'Creative',
      region: 'Nelson Mandela Bay',
      municipality: 'Gqeberha',
      funder: 'Other',
      submittedDate: DateTime.now().subtract(const Duration(days: 11)),
      status: ApplicationStatus.rejected,
      amount: 250000,
      opportunitiesMatched: 3,
      submitted: true,
      missingRequirements: true,
      timesViewed: 6,
    ),
    Application(
      id: 'APP-013',
      businessName: 'IT Support Services',
      applicantName: 'Kevin Johnson',
      industry: 'Technology',
      region: 'Sarah Baartman District',
      municipality: 'Komani',
      funder: 'NYDA',
      submittedDate: DateTime.now().subtract(const Duration(days: 15)),
      status: ApplicationStatus.underReview,
      amount: 400000,
      opportunitiesMatched: 4,
      submitted: true,
      missingRequirements: false,
      timesViewed: 11,
    ),
    Application(
      id: 'APP-014',
      businessName: 'Poultry Farming Enterprise',
      applicantName: 'Nancy White',
      industry: 'Agriculture',
      region: 'Amathole District',
      municipality: 'Zwelitsha',
      funder: 'SEFA',
      submittedDate: DateTime.now().subtract(const Duration(days: 13)),
      status: ApplicationStatus.pending,
      amount: 550000,
      opportunitiesMatched: 3,
      submitted: true,
      missingRequirements: true,
      timesViewed: 8,
    ),
    Application(
      id: 'APP-015',
      businessName: 'Biofuel Production',
      applicantName: 'Daniel Harris',
      industry: 'Renewable Energy',
      region: 'Joe Gqabi District',
      municipality: 'Aliwal North',
      funder: 'NEF',
      submittedDate: DateTime.now().subtract(const Duration(days: 14)),
      status: ApplicationStatus.approved,
      amount: 950000,
      opportunitiesMatched: 6,
      submitted: true,
      missingRequirements: false,
      timesViewed: 13,
    ),
  ];

  // ---------------- FILTER STATE ----------------
  String _searchQuery = '';
  String _selectedIndustry = 'All Sectors';
  String _selectedRegion = 'All Districts';
  String _selectedMunicipality = 'All Municipalities';
  String _selectedFunder = 'All Funders';
  ApplicationStatusFilter _selectedStatusFilter =
      ApplicationStatusFilter.allStatuses;
  DateFilter _selectedDateFilter = DateFilter.allTime;

  final List<String> _industries = const [
    'All Sectors',
    'Technology',
    'Agriculture',
    'Renewable Energy',
    'Creative',
  ];

  final List<String> _regions = const [
    'All Districts',
    'Buffalo City Metro',
    'Nelson Mandela Bay',
    'OR Tambo District',
    'Chris Hani District',
    'Joe Gqabi District',
    'Amathole District',
    'Sarah Baartman District',
    'Alfred Nzo District',
  ];

  final List<String> _municipalities = const [
    'All Municipalities',
    'East London',
    'Gqeberha',
    'Mthatha',
    'Cofimvaba',
    'Queenstown',
    'Komani',
    'Aliwal North',
    'Zwelitsha',
  ];

  final List<String> _funders = const [
    'All Funders',
    'NYDA',
    'SEFA',
    'NEF',
    'Other',
  ];

  // ---------------- DERIVED DATA & REPORTS ----------------
  List<Application> get _filteredApplications {
    final now = DateTime.now();

    DateTime? fromDate;
    switch (_selectedDateFilter) {
      case DateFilter.allTime:
        fromDate = null;
        break;
      case DateFilter.today:
        fromDate = DateTime(now.year, now.month, now.day);
        break;
      case DateFilter.last7Days:
        fromDate = now.subtract(const Duration(days: 7));
        break;
      case DateFilter.last30Days:
        fromDate = now.subtract(const Duration(days: 30));
        break;
      case DateFilter.thisYear:
        fromDate = DateTime(now.year, 1, 1);
        break;
    }

    return _applications.where((app) {
      final matchesSearch =
          _searchQuery.isEmpty ||
          app.id.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          app.businessName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          app.applicantName.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesIndustry = _selectedIndustry == 'All Sectors'
          ? true
          : app.industry == _selectedIndustry;

      final matchesRegion = _selectedRegion == 'All Districts'
          ? true
          : app.region == _selectedRegion;

      final matchesMunicipality = _selectedMunicipality == 'All Municipalities'
          ? true
          : app.municipality == _selectedMunicipality;

      final matchesFunder = _selectedFunder == 'All Funders'
          ? true
          : app.funder == _selectedFunder;

      final matchesStatus = switch (_selectedStatusFilter) {
        ApplicationStatusFilter.allStatuses => true,
        ApplicationStatusFilter.pending =>
          app.status == ApplicationStatus.pending,
        ApplicationStatusFilter.underReview =>
          app.status == ApplicationStatus.underReview,
        ApplicationStatusFilter.approved =>
          app.status == ApplicationStatus.approved,
        ApplicationStatusFilter.rejected =>
          app.status == ApplicationStatus.rejected,
        ApplicationStatusFilter.missingRequirements => app.missingRequirements,
      };

      final matchesDate =
          fromDate == null || app.submittedDate.isAfter(fromDate);

      return matchesSearch &&
          matchesIndustry &&
          matchesRegion &&
          matchesMunicipality &&
          matchesFunder &&
          matchesStatus &&
          matchesDate;
    }).toList();
  }

  int get _totalMatches => _filteredApplications.fold(
    0,
    (sum, app) => sum + app.opportunitiesMatched,
  );

  int get _submittedCount =>
      _filteredApplications.where((a) => a.submitted).length;

  int get _approvedCount => _filteredApplications
      .where((a) => a.status == ApplicationStatus.approved)
      .length;

  int get _rejectedCount => _filteredApplications
      .where((a) => a.status == ApplicationStatus.rejected)
      .length;

  int get _missingRequirementsCount =>
      _filteredApplications.where((a) => a.missingRequirements).length;

  int get _totalViews =>
      _filteredApplications.fold(0, (sum, app) => sum + app.timesViewed);

  String get _topRegion {
    if (_filteredApplications.isEmpty) return 'N/A';

    final Map<String, int> counts = {};
    for (final app in _filteredApplications) {
      counts[app.region] = (counts[app.region] ?? 0) + 1;
    }
    String top = counts.keys.first;
    int max = counts[top]!;
    counts.forEach((region, count) {
      if (count > max) {
        max = count;
        top = region;
      }
    });
    return '$top ($max applications)';
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredApplications;

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    const Text(
                      'Application Management',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Track, filter and analyse SMME funding applications across Eastern Cape districts and funders',
                      style: TextStyle(
                        color: const Color(0xFFB3B3B3),
                        fontSize: 14,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Filters and Search
                    _buildFiltersSection(),
                    const SizedBox(height: 24),

                    // Summary cards (top row)
                    SizedBox(
                      height: 120,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildStatCard(
                            title: 'Opportunities Matched',
                            value: _totalMatches.toString(),
                            subtitle: 'Across filtered applications',
                            width: 200,
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            title: 'Applications Submitted',
                            value: _submittedCount.toString(),
                            subtitle: 'Within selected filters',
                            width: 200,
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            title: 'Approved / Rejected',
                            value: '$_approvedCount / $_rejectedCount',
                            subtitle: 'Successful vs declined',
                            width: 200,
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            title: 'Missing Requirements',
                            value: _missingRequirementsCount.toString(),
                            subtitle: 'Need follow-up',
                            width: 200,
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            title: 'Top District',
                            value: _topRegion,
                            subtitle: 'Most applications',
                            width: 450,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Summary cards (second row) - REMOVED Match/View Ratio
                    SizedBox(
                      height: 150,
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              title: 'Total Views',
                              value: _totalViews.toString(),
                              subtitle: 'Frequently viewed applications',
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Removed Match/View Ratio card
                          Expanded(
                            child:
                                Container(), // Empty container to maintain layout
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Main content area - Use fixed height instead of Expanded
                    _buildMainContent(filtered, constraints),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFiltersSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E1E1E)),
      ),
      child: Column(
        children: [
          // First row of filters
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 1000) {
                // Desktop layout
                return Row(
                  children: [
                    Expanded(flex: 2, child: _buildSearchField()),
                    const SizedBox(width: 12),
                    Expanded(child: _buildStatusDropdown()),
                    const SizedBox(width: 12),
                    Expanded(child: _buildIndustryDropdown()),
                  ],
                );
              } else {
                // Mobile/tablet layout - stacked
                return Column(
                  children: [
                    _buildSearchField(),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _buildStatusDropdown()),
                        const SizedBox(width: 12),
                        Expanded(child: _buildIndustryDropdown()),
                      ],
                    ),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 12),

          // Second row of filters
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 1000) {
                // Desktop layout
                return Row(
                  children: [
                    Expanded(child: _buildRegionDropdown()),
                    const SizedBox(width: 12),
                    Expanded(child: _buildMunicipalityDropdown()),
                    const SizedBox(width: 12),
                    Expanded(child: _buildFunderDropdown()),
                    const SizedBox(width: 12),
                    Expanded(child: _buildDateFilterDropdown()),
                    const SizedBox(width: 12),
                    _buildExportButton(),
                  ],
                );
              } else {
                // Mobile/tablet layout - stacked
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _buildRegionDropdown()),
                        const SizedBox(width: 12),
                        Expanded(child: _buildMunicipalityDropdown()),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _buildFunderDropdown()),
                        const SizedBox(width: 12),
                        Expanded(child: _buildDateFilterDropdown()),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildExportButton(),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(
    List<Application> filtered,
    BoxConstraints constraints,
  ) {
    final screenHeight = constraints.maxHeight;
    final contentHeight = screenHeight * 0.6;

    return LayoutBuilder(
      builder: (context, innerConstraints) {
        if (innerConstraints.maxWidth > 1200) {
          // Desktop layout - side by side
          return SizedBox(
            height: contentHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildApplicationsTable(filtered)),
                const SizedBox(width: 16),
                Expanded(flex: 2, child: _buildChartsPanel(filtered)),
              ],
            ),
          );
        } else {
          // Mobile/tablet layout - stacked
          return Column(
            children: [
              SizedBox(
                height: contentHeight * 0.6,
                child: _buildApplicationsTable(filtered),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: contentHeight * 0.4,
                child: _buildChartsPanel(filtered),
              ),
            ],
          );
        }
      },
    );
  }

  // ---------------- EXTRACTED FILTER WIDGETS ----------------
  Widget _buildSearchField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Search',
          style: TextStyle(
            color: Color(0xFFB3B3B3),
            fontSize: 11,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          onChanged: (value) {
            setState(() => _searchQuery = value);
          },
          decoration: InputDecoration(
            hintText: 'Search by business, applicant or ID…',
            hintStyle: const TextStyle(color: Color(0xFFB3B3B3)),
            prefixIcon: const Icon(Icons.search, color: Color(0xFFB3B3B3)),
            filled: true,
            fillColor: const Color(0xFF1A1A1A),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusDropdown() {
    return _buildDropdown<ApplicationStatusFilter>(
      label: 'Status',
      value: _selectedStatusFilter,
      items: const {
        ApplicationStatusFilter.allStatuses: 'All Statuses',
        ApplicationStatusFilter.pending: 'Pending',
        ApplicationStatusFilter.underReview: 'Under Review',
        ApplicationStatusFilter.approved: 'Approved',
        ApplicationStatusFilter.rejected: 'Rejected',
        ApplicationStatusFilter.missingRequirements: 'Missing Requirements',
      },
      onChanged: (value) {
        if (value != null) {
          setState(() => _selectedStatusFilter = value);
        }
      },
    );
  }

  Widget _buildIndustryDropdown() {
    return _buildSimpleDropdown(
      label: 'Sector',
      value: _selectedIndustry,
      items: _industries,
      onChanged: (value) {
        if (value != null) {
          setState(() => _selectedIndustry = value);
        }
      },
    );
  }

  Widget _buildRegionDropdown() {
    return _buildSimpleDropdown(
      label: 'District',
      value: _selectedRegion,
      items: _regions,
      onChanged: (value) {
        if (value != null) {
          setState(() => _selectedRegion = value);
        }
      },
    );
  }

  Widget _buildMunicipalityDropdown() {
    return _buildSimpleDropdown(
      label: 'Municipality',
      value: _selectedMunicipality,
      items: _municipalities,
      onChanged: (value) {
        if (value != null) {
          setState(() => _selectedMunicipality = value);
        }
      },
    );
  }

  Widget _buildFunderDropdown() {
    return _buildSimpleDropdown(
      label: 'Funder',
      value: _selectedFunder,
      items: _funders,
      onChanged: (value) {
        if (value != null) {
          setState(() => _selectedFunder = value);
        }
      },
    );
  }

  Widget _buildDateFilterDropdown() {
    return _buildDropdown<DateFilter>(
      label: 'Date range',
      value: _selectedDateFilter,
      items: const {
        DateFilter.allTime: 'All Time',
        DateFilter.today: 'Today',
        DateFilter.last7Days: 'Last 7 Days',
        DateFilter.last30Days: 'Last 30 Days',
        DateFilter.thisYear: 'This Year',
      },
      onChanged: (value) {
        if (value != null) {
          setState(() => _selectedDateFilter = value);
        }
      },
    );
  }

  Widget _buildExportButton() {
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              // TODO: implement export of filtered data
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF7A00),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.download, size: 18),
            label: const Text('Export Data', style: TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }

  // ---------------- TABLE - REMOVED BUSINESS/APPLICANT COLUMN ----------------
  Widget _buildApplicationsTable(List<Application> applications) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E1E1E)),
      ),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: const Color(0xFF1E1E1E)),
              ),
            ),
            child: const Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'Application ID',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Business Name',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Sector',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'District',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Funder',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Amount',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Status',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Actions',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Table Body
          applications.isEmpty
              ? const SizedBox(
                  height: 200,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Text(
                        'No applications found for current filters',
                        style: TextStyle(
                          color: Colors.white70,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox(
                  height: 400,
                  child: ListView.builder(
                    itemCount: applications.length,
                    itemBuilder: (context, index) {
                      final application = applications[index];
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: const Color(0xFF1E1E1E)),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text(
                                application.id,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                application.businessName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                application.industry,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                application.region,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                application.funder,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                'R ${application.amount.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: _buildStatusBadge(application.status),
                            ),
                            Expanded(
                              flex: 2,
                              child: Row(
                                children: [
                                  IconButton(
                                    onPressed: () =>
                                        _showApplicationDetails(application),
                                    icon: const Icon(
                                      Icons.visibility,
                                      color: Color(0xFF4D9EFF),
                                      size: 18,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      // could open a quick analytics summary for that single app
                                    },
                                    icon: const Icon(
                                      Icons.bar_chart,
                                      color: Color(0xFFFF7A00),
                                      size: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  // ---------------- CHART PANEL - REMOVED TIMELINE CHART ----------------
  Widget _buildChartsPanel(List<Application> apps) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E1E1E)),
      ),
      child: Column(
        children: [
          // Fixed header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: const Color(0xFF1E1E1E)),
              ),
            ),
            child: const Row(
              children: [
                Text(
                  'Analytics & Trends',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Applications by District
                  const Text(
                    'Applications by District',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(height: 180, child: _buildRegionBarChart(apps)),
                  const SizedBox(height: 20),

                  // Applications by Funder
                  const Text(
                    'Applications by Funder',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(height: 180, child: _buildFunderBarChart(apps)),
                  const SizedBox(height: 20),

                  // Status Distribution
                  const Text(
                    'Status Distribution',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(height: 200, child: _buildStatusPieChart(apps)),
                  const SizedBox(height: 20),

                  // Removed Applications Over Time chart

                  // Additional Analytics
                  const Text(
                    'Funding Distribution',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 180,
                    child: _buildFundingDistributionChart(apps),
                  ),
                  const SizedBox(height: 20),

                  // Sector Analysis
                  const Text(
                    'Sector Analysis',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(height: 180, child: _buildSectorAnalysisChart(apps)),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- ENHANCED CHART METHODS ----------------
  Widget _buildRegionBarChart(List<Application> apps) {
    if (apps.isEmpty) {
      return const Center(
        child: Text(
          'No data for current filters',
          style: TextStyle(color: Colors.white70, fontFamily: 'Poppins'),
        ),
      );
    }

    final Map<String, int> regionCounts = {};
    for (final app in apps) {
      regionCounts[app.region] = (regionCounts[app.region] ?? 0) + 1;
    }

    final regions = regionCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return BarChart(
      BarChartData(
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final region = regions[group.x.toInt()];
              return BarTooltipItem(
                '${region.key}\n${region.value} applications',
                const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontFamily: 'Poppins',
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= regions.length)
                  return const SizedBox();

                final regionName = regions[index].key;
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    regionName.split(' ').first,
                    style: const TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 10,
                      fontFamily: 'Poppins',
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: regions.asMap().entries.map((entry) {
          final index = entry.key;
          final region = entry.value;
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: region.value.toDouble(),
                width: 18,
                color: const Color(0xFFFF7A00),
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFunderBarChart(List<Application> apps) {
    if (apps.isEmpty) {
      return const Center(
        child: Text(
          'No data for current filters',
          style: TextStyle(color: Colors.white70, fontFamily: 'Poppins'),
        ),
      );
    }

    final Map<String, int> funderCounts = {};
    for (final app in apps) {
      funderCounts[app.funder] = (funderCounts[app.funder] ?? 0) + 1;
    }

    final funders = funderCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final counts = funders.map((e) => e.value.toDouble()).toList();

    return BarChart(
      BarChartData(
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final funder = funders[group.x.toInt()];
              return BarTooltipItem(
                '${funder.key}\n${funder.value} applications',
                const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontFamily: 'Poppins',
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= funders.length)
                  return const SizedBox.shrink();
                return Text(
                  funders[index].key,
                  style: const TextStyle(
                    color: Color(0xFFB3B3B3),
                    fontSize: 10,
                    fontFamily: 'Poppins',
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(funders.length, (index) {
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: counts[index],
                color: const Color(0xFF4D9EFF),
                width: 16,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildStatusPieChart(List<Application> apps) {
    if (apps.isEmpty) {
      return const Center(
        child: Text(
          'No data for current filters',
          style: TextStyle(color: Colors.white70, fontFamily: 'Poppins'),
        ),
      );
    }

    final Map<ApplicationStatus, int> statusCounts = {};
    for (final app in apps) {
      statusCounts[app.status] = (statusCounts[app.status] ?? 0) + 1;
    }

    final total = statusCounts.values.fold<int>(0, (sum, v) => sum + v);
    final colors = [
      const Color(0xFFB3B3B3), // pending
      const Color(0xFF4D9EFF), // underReview
      const Color(0xFFFF7A00), // additionalInfo
      const Color(0xFF9C27B0), // siteVisit
      const Color(0xFF00D27F), // approved
      const Color(0xFFFF4D4D), // rejected
    ];

    int colorIndex = 0;
    return PieChart(
      PieChartData(
        centerSpaceRadius: 40,
        sectionsSpace: 2,
        sections: statusCounts.entries.map((entry) {
          final percentage = (entry.value / total * 100).toStringAsFixed(0);
          final color = colors[colorIndex % colors.length];
          colorIndex++;
          return PieChartSectionData(
            value: entry.value.toDouble(),
            title: '$percentage%',
            radius: 50,
            color: color,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          );
        }).toList(),
      ),
    );
  }

  // REMOVED _buildTimelineChart method

  // NEW CHARTS
  Widget _buildFundingDistributionChart(List<Application> apps) {
    if (apps.isEmpty) {
      return const Center(
        child: Text(
          'No data for current filters',
          style: TextStyle(color: Colors.white70, fontFamily: 'Poppins'),
        ),
      );
    }

    final Map<String, double> funderAmounts = {};
    for (final app in apps) {
      funderAmounts[app.funder] = (funderAmounts[app.funder] ?? 0) + app.amount;
    }

    final funders = funderAmounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return BarChart(
      BarChartData(
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final funder = funders[group.x.toInt()];
              return BarTooltipItem(
                '${funder.key}\nR ${(funder.value / 1000000).toStringAsFixed(1)}M',
                const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontFamily: 'Poppins',
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= funders.length)
                  return const SizedBox.shrink();
                return Text(
                  funders[index].key,
                  style: const TextStyle(
                    color: Color(0xFFB3B3B3),
                    fontSize: 10,
                    fontFamily: 'Poppins',
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(funders.length, (index) {
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: funders[index].value / 1000000, // Convert to millions
                color: const Color(0xFF00D27F),
                width: 16,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildSectorAnalysisChart(List<Application> apps) {
    if (apps.isEmpty) {
      return const Center(
        child: Text(
          'No data for current filters',
          style: TextStyle(color: Colors.white70, fontFamily: 'Poppins'),
        ),
      );
    }

    final Map<String, int> sectorCounts = {};
    for (final app in apps) {
      sectorCounts[app.industry] = (sectorCounts[app.industry] ?? 0) + 1;
    }

    final sectors = sectorCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return BarChart(
      BarChartData(
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final sector = sectors[group.x.toInt()];
              return BarTooltipItem(
                '${sector.key}\n${sector.value} applications',
                const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontFamily: 'Poppins',
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= sectors.length)
                  return const SizedBox();

                final sectorName = sectors[index].key;
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    sectorName.length > 8
                        ? sectorName.substring(0, 8) + '..'
                        : sectorName,
                    style: const TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 10,
                      fontFamily: 'Poppins',
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: sectors.asMap().entries.map((entry) {
          final index = entry.key;
          final sector = entry.value;
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: sector.value.toDouble(),
                width: 18,
                color: const Color(0xFF9C27B0),
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // ---------------- SMALL HELPERS ----------------
  Widget _buildSimpleDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFB3B3B3),
            fontSize: 11,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonFormField<String>(
            dropdownColor: const Color(0xFF1A1A1A),
            value: value,
            items: items
                .map(
                  (item) => DropdownMenuItem(
                    value: item,
                    child: Text(
                      item,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
            onChanged: onChanged,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.transparent,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down, color: Color(0xFFB3B3B3)),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T value,
    required Map<T, String> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFB3B3B3),
            fontSize: 11,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonFormField<T>(
            dropdownColor: const Color(0xFF1A1A1A),
            value: value,
            items: items.entries
                .map(
                  (entry) => DropdownMenuItem(
                    value: entry.key,
                    child: Text(
                      entry.value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
            onChanged: onChanged,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.transparent,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down, color: Color(0xFFB3B3B3)),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    double? width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E1E1E)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFB3B3B3),
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF808080),
              fontSize: 11,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(ApplicationStatus status) {
    final Map<ApplicationStatus, Map<String, Object>> statusConfig = {
      ApplicationStatus.pending: {
        'color': const Color(0xFFB3B3B3),
        'text': 'Pending',
      },
      ApplicationStatus.underReview: {
        'color': const Color(0xFF4D9EFF),
        'text': 'Under Review',
      },
      ApplicationStatus.additionalInfo: {
        'color': const Color(0xFFFF7A00),
        'text': 'Additional Info',
      },
      ApplicationStatus.siteVisit: {
        'color': const Color(0xFF9C27B0),
        'text': 'Site Visit',
      },
      ApplicationStatus.approved: {
        'color': const Color(0xFF00D27F),
        'text': 'Approved',
      },
      ApplicationStatus.rejected: {
        'color': const Color(0xFFFF4D4D),
        'text': 'Rejected',
      },
    };

    final config = statusConfig[status]!;
    final Color color = config['color'] as Color;
    final String text = config['text'] as String;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w500,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }

  void _showApplicationDetails(Application application) {
    showDialog(
      context: context,
      builder: (context) => ApplicationDetailsModal(application: application),
    );
  }
}

// ---------------- ENUMS & MODEL ----------------
enum ApplicationStatus {
  pending,
  underReview,
  additionalInfo,
  siteVisit,
  approved,
  rejected,
}

enum ApplicationStatusFilter {
  allStatuses,
  pending,
  underReview,
  approved,
  rejected,
  missingRequirements,
}

enum DateFilter { allTime, today, last7Days, last30Days, thisYear }

class Application {
  final String id;
  final String businessName;
  final String applicantName;
  final String industry;
  final String region;
  final String municipality;
  final String funder;
  final DateTime submittedDate;
  final ApplicationStatus status;
  final double amount;
  final int opportunitiesMatched;
  final bool submitted;
  final bool missingRequirements;
  final int timesViewed;

  Application({
    required this.id,
    required this.businessName,
    required this.applicantName,
    required this.industry,
    required this.region,
    required this.municipality,
    required this.funder,
    required this.submittedDate,
    required this.status,
    required this.amount,
    required this.opportunitiesMatched,
    required this.submitted,
    required this.missingRequirements,
    required this.timesViewed,
  });
}
