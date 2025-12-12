// pages/analytics_page.dart
import 'package:flutter/material.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  String _selectedTimeRange = 'Last 30 Days';
  String _selectedReportType = 'User Demographics';

  final List<String> _timeRanges = [
    'Last 7 Days',
    'Last 30 Days',
    'Last 90 Days',
    'Last Year',
  ];
  final List<String> _reportTypes = [
    'User Demographics',
    'Regional Analysis',
    'Industry Trends',
    'Match Performance',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF000000),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Text(
            'Analytics & Reports',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Generate reports and analyze system data',
            style: TextStyle(
              color: const Color(0xFFB3B3B3),
              fontSize: 14,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 32),

          // Filters and Controls
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF333333)),
            ),
            child: Row(
              children: [
                // Time Range Filter
                _buildFilterDropdown(
                  value: _selectedTimeRange,
                  items: _timeRanges,
                  onChanged: (value) =>
                      setState(() => _selectedTimeRange = value!),
                  label: 'Time Range',
                ),
                const SizedBox(width: 16),

                // Report Type Filter
                _buildFilterDropdown(
                  value: _selectedReportType,
                  items: _reportTypes,
                  onChanged: (value) =>
                      setState(() => _selectedReportType = value!),
                  label: 'Report Type',
                ),
                const SizedBox(width: 16),

                // Export Button
                OutlinedButton(
                  onPressed: _exportReport,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF00FF88),
                    side: const BorderSide(color: Color(0xFF00FF88)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.download, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Export Report',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Refresh Button
                IconButton(
                  onPressed: () => setState(() {}),
                  icon: const Icon(Icons.refresh, color: Color(0xFF00FF88)),
                  tooltip: 'Refresh Data',
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Analytics Grid
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Top Row - Key Metrics
                  Row(
                    children: [
                      Expanded(
                        child: _MetricCard(
                          title: 'Total Users',
                          value: '1,247',
                          change: '+12.5%',
                          isPositive: true,
                          icon: Icons.people,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _MetricCard(
                          title: 'Active Matches',
                          value: '342',
                          change: '+8.3%',
                          isPositive: true,
                          icon: Icons.handshake,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _MetricCard(
                          title: 'Regional Coverage',
                          value: '78%',
                          change: '+5.2%',
                          isPositive: true,
                          icon: Icons.map,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _MetricCard(
                          title: 'Avg. Response Time',
                          value: '2.4h',
                          change: '-15%',
                          isPositive: true,
                          icon: Icons.schedule,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Middle Row - Charts
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // User Demographics Chart
                      Expanded(
                        flex: 2,
                        child: _ChartCard(
                          title: 'User Demographics',
                          child: _buildDemographicsChart(),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Regional Distribution
                      Expanded(
                        flex: 1,
                        child: _ChartCard(
                          title: 'Regional Distribution',
                          child: _buildRegionalChart(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Bottom Row - Additional Analytics
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Gender Distribution
                      Expanded(
                        child: _ChartCard(
                          title: 'Gender Distribution',
                          child: _buildGenderChart(),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Age Distribution
                      Expanded(
                        child: _ChartCard(
                          title: 'Age Distribution',
                          child: _buildAgeChart(),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Industry Breakdown
                      Expanded(
                        child: _ChartCard(
                          title: 'Industry Breakdown',
                          child: _buildIndustryChart(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Data Table
                  _ChartCard(
                    title: 'Detailed User Analytics',
                    child: _buildDataTable(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFB3B3B3),
            fontSize: 12,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 200,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D0D),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF333333)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF1A1A1A),
              style: const TextStyle(color: Colors.white, fontSize: 14),
              onChanged: onChanged,
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      item,
                      style: const TextStyle(fontFamily: 'Poppins'),
                    ),
                  ),
                );
              }).toList(),
              icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF666666)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDemographicsChart() {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _LegendItem(
                color: const Color(0xFF00FF88),
                label: 'Eastern Cape',
              ),
              _LegendItem(color: const Color(0xFF0099FF), label: 'Gauteng'),
              _LegendItem(
                color: const Color(0xFFFFAA00),
                label: 'KwaZulu-Natal',
              ),
              _LegendItem(
                color: const Color(0xFFFF4757),
                label: 'International',
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Chart Bars
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _ChartBar(
                  label: '18-25',
                  value: 0.15,
                  color: const Color(0xFF00FF88),
                ),
                _ChartBar(
                  label: '26-35',
                  value: 0.35,
                  color: const Color(0xFF00FF88),
                ),
                _ChartBar(
                  label: '36-45',
                  value: 0.25,
                  color: const Color(0xFF0099FF),
                ),
                _ChartBar(
                  label: '46-55',
                  value: 0.15,
                  color: const Color(0xFF0099FF),
                ),
                _ChartBar(
                  label: '55+',
                  value: 0.10,
                  color: const Color(0xFFFFAA00),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegionalChart() {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Pie Chart representation
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF333333), width: 8),
                ),
              ),
              const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '1,247',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  Text(
                    'Total Users',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Column(
            children: [
              _RegionalItem(
                region: 'Eastern Cape',
                count: '684',
                percentage: '55%',
              ),
              _RegionalItem(region: 'Gauteng', count: '312', percentage: '25%'),
              _RegionalItem(region: 'KZN', count: '187', percentage: '15%'),
              _RegionalItem(region: 'Other', count: '64', percentage: '5%'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGenderChart() {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00FF88),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.male, color: Colors.black, size: 30),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '58%',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                ),
                const Text(
                  'Male',
                  style: TextStyle(
                    color: Color(0xFFB3B3B3),
                    fontSize: 12,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0099FF),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.female, color: Colors.black, size: 30),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '42%',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                ),
                const Text(
                  'Female',
                  style: TextStyle(
                    color: Color(0xFFB3B3B3),
                    fontSize: 12,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAgeChart() {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Age Groups',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
              Text(
                '1,247 users',
                style: TextStyle(
                  color: Color(0xFFB3B3B3),
                  fontSize: 12,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _AgeBar(label: '18-25', value: 0.15),
          _AgeBar(label: '26-35', value: 0.35),
          _AgeBar(label: '36-45', value: 0.25),
          _AgeBar(label: '46-55', value: 0.15),
          _AgeBar(label: '55+', value: 0.10),
        ],
      ),
    );
  }

  Widget _buildIndustryChart() {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _IndustryItem(industry: 'Manufacturing', percentage: 45),
          _IndustryItem(industry: 'Technology', percentage: 25),
          _IndustryItem(industry: 'Logistics', percentage: 15),
          _IndustryItem(industry: 'Consulting', percentage: 10),
          _IndustryItem(industry: 'Other', percentage: 5),
        ],
      ),
    );
  }

  Widget _buildDataTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 24,
        dataRowMinHeight: 40,
        dataRowMaxHeight: 40,
        headingRowColor: MaterialStateProperty.all(const Color(0xFF0D0D0D)),
        columns: const [
          DataColumn(label: Text('Region', style: _TableHeaderStyle)),
          DataColumn(label: Text('Users', style: _TableHeaderStyle)),
          DataColumn(label: Text('Growth', style: _TableHeaderStyle)),
          DataColumn(label: Text('Matches', style: _TableHeaderStyle)),
          DataColumn(label: Text('Avg. Age', style: _TableHeaderStyle)),
          DataColumn(label: Text('Activity', style: _TableHeaderStyle)),
        ],
        rows: const [
          DataRow(
            cells: [
              DataCell(Text('Eastern Cape', style: _TableCellStyle)),
              DataCell(Text('684', style: _TableCellStyle)),
              DataCell(
                Text('+12.5%', style: TextStyle(color: Color(0xFF00FF88))),
              ),
              DataCell(Text('245', style: _TableCellStyle)),
              DataCell(Text('38.2', style: _TableCellStyle)),
              DataCell(
                Text('High', style: TextStyle(color: Color(0xFF00FF88))),
              ),
            ],
          ),
          DataRow(
            cells: [
              DataCell(Text('Gauteng', style: _TableCellStyle)),
              DataCell(Text('312', style: _TableCellStyle)),
              DataCell(
                Text('+8.3%', style: TextStyle(color: Color(0xFF00FF88))),
              ),
              DataCell(Text('156', style: _TableCellStyle)),
              DataCell(Text('41.5', style: _TableCellStyle)),
              DataCell(
                Text('Medium', style: TextStyle(color: Color(0xFFFFAA00))),
              ),
            ],
          ),
          DataRow(
            cells: [
              DataCell(Text('KwaZulu-Natal', style: _TableCellStyle)),
              DataCell(Text('187', style: _TableCellStyle)),
              DataCell(
                Text('+5.2%', style: TextStyle(color: Color(0xFF00FF88))),
              ),
              DataCell(Text('89', style: _TableCellStyle)),
              DataCell(Text('36.8', style: _TableCellStyle)),
              DataCell(
                Text('Medium', style: TextStyle(color: Color(0xFFFFAA00))),
              ),
            ],
          ),
          DataRow(
            cells: [
              DataCell(Text('International', style: _TableCellStyle)),
              DataCell(Text('64', style: _TableCellStyle)),
              DataCell(
                Text('+3.1%', style: TextStyle(color: Color(0xFF00FF88))),
              ),
              DataCell(Text('28', style: _TableCellStyle)),
              DataCell(Text('44.2', style: _TableCellStyle)),
              DataCell(Text('Low', style: TextStyle(color: Color(0xFFFF4757)))),
            ],
          ),
        ],
      ),
    );
  }

  void _exportReport() {
    // Export functionality would be implemented here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF00FF88).withOpacity(0.9),
        content: const Text(
          'Report exported successfully',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
          ),
        ),
      ),
    );
  }
}

// Supporting Widgets
class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final IconData icon;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF00FF88).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: const Color(0xFF00FF88), size: 20),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isPositive
                      ? const Color(0xFF00FF88).withOpacity(0.2)
                      : const Color(0xFFFF4757).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  change,
                  style: TextStyle(
                    color: isPositive
                        ? const Color(0xFF00FF88)
                        : const Color(0xFFFF4757),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFB3B3B3),
              fontSize: 14,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _ChartCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
              ),
            ),
          ),
          const Divider(height: 1, color: Color(0xFF333333)),
          child,
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFB3B3B3),
            fontSize: 12,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }
}

class _ChartBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _ChartBar({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: FractionallySizedBox(
              heightFactor: value,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFB3B3B3),
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

class _RegionalItem extends StatelessWidget {
  final String region;
  final String count;
  final String percentage;

  const _RegionalItem({
    required this.region,
    required this.count,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            region,
            style: const TextStyle(
              color: Color(0xFFB3B3B3),
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
          Text(
            '$count ($percentage)',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

class _AgeBar extends StatelessWidget {
  final String label;
  final double value;

  const _AgeBar({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFFB3B3B3),
                fontSize: 12,
                fontFamily: 'Poppins',
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: value,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF00FF88),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${(value * 100).toInt()}%',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

class _IndustryItem extends StatelessWidget {
  final String industry;
  final int percentage;

  const _IndustryItem({required this.industry, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              industry,
              style: const TextStyle(
                color: Color(0xFFB3B3B3),
                fontSize: 12,
                fontFamily: 'Poppins',
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: percentage / 100,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF0099FF),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$percentage%',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

// Table Styles
const _TableHeaderStyle = TextStyle(
  color: Color(0xFF00FF88),
  fontSize: 14,
  fontWeight: FontWeight.w600,
  fontFamily: 'Poppins',
);

const _TableCellStyle = TextStyle(
  color: Colors.white,
  fontSize: 14,
  fontFamily: 'Poppins',
);
