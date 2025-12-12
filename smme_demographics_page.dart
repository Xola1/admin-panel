import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SmmeDemographicsPage extends StatelessWidget {
  const SmmeDemographicsPage({super.key});

  // ---------- MOCK DATA ----------

  List<_ProvinceSlice> get _provinceData => const [
    _ProvinceSlice('EC', 48),
    _ProvinceSlice('GP', 22),
    _ProvinceSlice('WC', 12),
    _ProvinceSlice('KZN', 10),
    _ProvinceSlice('Other', 8),
  ];

  List<_StageStat> get _stageData => const [
    _StageStat('Idea', 18),
    _StageStat('Startup', 32),
    _StageStat('Growth', 28),
    _StageStat('Scaling', 22),
  ];

  List<_SectorStat> get _sectorData => const [
    _SectorStat('Agriculture', 24),
    _SectorStat('Retail', 19),
    _SectorStat('Manufacturing', 15),
    _SectorStat('Services', 14),
    _SectorStat('ICT', 11),
    _SectorStat('Other', 17),
  ];

  final List<String> _ageBands = const ['18–24', '25–34', '35–44', '45+'];
  final List<double> _male = const [30, 36, 20, 10];
  final List<double> _female = const [40, 34, 22, 8];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text(
          'SMME Demographics (Charts Demo)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        const Text(
          'Breakdown by province, district, age group, gender, business stage, registration status, and sector.',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 24),

        // Row 1: Province + Gender/Age + Business Stage
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            SizedBox(
              width: 360,
              child: _AnalyticsCard(
                title: 'Province Distribution',
                subtitle: 'Share of registered SMMEs by province.',
                child: _buildProvincePieChart(),
              ),
            ),
            SizedBox(
              width: 420,
              child: _AnalyticsCard(
                title: 'Gender & Age Groups',
                subtitle: 'Male / female distribution across age bands.',
                child: _buildGenderAgeBarChart(),
              ),
            ),
            SizedBox(
              width: 360,
              child: _AnalyticsCard(
                title: 'Business Stage',
                subtitle: 'Idea • Startup • Growth • Scaling.',
                child: _buildStageBarChart(),
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Row 2: Industry sectors
        _AnalyticsCard(
          title: 'Industry Sectors',
          subtitle: 'Sector exposure of SMMEs using the platform.',
          child: SizedBox(height: 260, child: _buildSectorHorizontalBars()),
        ),
      ],
    );
  }

  // ---------- CHART WIDGETS ----------

  Widget _buildProvincePieChart() {
    final total = _provinceData.fold<double>(0, (sum, e) => sum + e.percent);

    return SizedBox(
      height: 220,
      child: Row(
        children: [
          Expanded(
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 32,
                borderData: FlBorderData(show: false),
                sections: _provinceData.asMap().entries.map((entry) {
                  final index = entry.key;
                  final data = entry.value;
                  final percent = data.percent / total * 100;

                  final List<Color> palette = [
                    const Color(0xFF00C896),
                    const Color(0xFF2DD8A7),
                    const Color(0xFF38BDF8),
                    const Color(0xFFF97316),
                    const Color(0xFFA855F7),
                  ];

                  return PieChartSectionData(
                    color: palette[index % palette.length],
                    value: data.percent,
                    radius: 60,
                    title: '${percent.toStringAsFixed(0)}%',
                    titleStyle: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _provinceData
                .map(
                  (p) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      '${p.code}: ${p.percent.toStringAsFixed(0)}%',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStageBarChart() {
    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (v) =>
                FlLine(color: Colors.white10, strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32,
                getTitlesWidget: (value, meta) => Text(
                  '${value.toInt()}%',
                  style: const TextStyle(fontSize: 9, color: Colors.grey),
                ),
                interval: 10,
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= _stageData.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      _stageData[index].label,
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          barGroups: _stageData.asMap().entries.map((entry) {
            final index = entry.key;
            final data = entry.value;
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: data.percent,
                  width: 18,
                  borderRadius: BorderRadius.circular(4),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00C896), Color(0xFF2DD8A7)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ],
            );
          }).toList(),
          maxY: 40,
        ),
      ),
    );
  }

  Widget _buildGenderAgeBarChart() {
    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              // ✅ FIX: use getTooltipColor instead of tooltipBgColor
              getTooltipColor: (group) => const Color(0xFF11111F),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final ageLabel = _ageBands[group.x.toInt()];
                final gender = rodIndex == 0 ? 'Male' : 'Female';
                final value = rod.toY;
                return BarTooltipItem(
                  '$ageLabel\n$gender: ${value.toStringAsFixed(0)}%',
                  const TextStyle(fontSize: 11, color: Colors.white),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32,
                getTitlesWidget: (value, meta) => Text(
                  '${value.toInt()}%',
                  style: const TextStyle(fontSize: 9, color: Colors.grey),
                ),
                interval: 10,
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= _ageBands.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      _ageBands[index],
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (v) =>
                FlLine(color: Colors.white10, strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          barGroups: List.generate(_ageBands.length, (index) {
            return BarChartGroupData(
              x: index,
              barsSpace: 4,
              barRods: [
                BarChartRodData(
                  toY: _male[index],
                  width: 8,
                  borderRadius: BorderRadius.circular(4),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF38BDF8), Color(0xFF0EA5E9)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                BarChartRodData(
                  toY: _female[index],
                  width: 8,
                  borderRadius: BorderRadius.circular(4),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFA855F7), Color(0xFFEC4899)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ],
            );
          }),
          maxY: 50,
        ),
      ),
    );
  }

  Widget _buildSectorHorizontalBars() {
    final maxValue = _sectorData.fold<double>(
      0,
      (max, s) => s.percent > max ? s.percent : max,
    );

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        barTouchData: BarTouchData(enabled: true),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          getDrawingHorizontalLine: (v) =>
              FlLine(color: Colors.white10, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 80,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= _sectorData.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Text(
                    _sectorData[index].label,
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                    textAlign: TextAlign.right,
                  ),
                );
              },
            ),
          ),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, meta) => Text(
                '${value.toInt()}%',
                style: const TextStyle(fontSize: 9, color: Colors.grey),
              ),
              interval: 10,
            ),
          ),
        ),
        barGroups: _sectorData.asMap().entries.map((entry) {
          final index = entry.key;
          final data = entry.value;
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: data.percent,
                width: 14,
                borderRadius: BorderRadius.circular(4),
                gradient: const LinearGradient(
                  colors: [Color(0xFF00C896), Color(0xFF22C55E)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ],
          );
        }).toList(),
        maxY: maxValue + 10,
      ),
    );
  }
}

// ---------- SMALL HELPER MODELS & CARD WIDGET ----------

class _ProvinceSlice {
  final String code;
  final double percent;
  const _ProvinceSlice(this.code, this.percent);
}

class _StageStat {
  final String label;
  final double percent;
  const _StageStat(this.label, this.percent);
}

class _SectorStat {
  final String label;
  final double percent;
  const _SectorStat(this.label, this.percent);
}

class _AnalyticsCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const _AnalyticsCard({
    required this.title,
    this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF1E1E2A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
