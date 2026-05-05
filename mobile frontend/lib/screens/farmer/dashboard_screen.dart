import 'package:flutter/material.dart';
import '../../config/colors.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OliveColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Aperçu de la saison',
              style: TextStyle(
                fontFamily: 'Work Sans',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: OliveColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            // KPIs Grid
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.5,
              children: [
                _KpiCard(
                  title: 'Arbres analysés',
                  value: '142',
                  icon: Icons.park,
                  color: OliveColors.primary,
                ),
                _KpiCard(
                  title: 'Taux de santé',
                  value: '87%',
                  icon: Icons.health_and_safety,
                  color: OliveColors.accent,
                ),
                _KpiCard(
                  title: 'Traitements',
                  value: '3',
                  icon: Icons.medical_services,
                  color: OliveColors.warning,
                ),
                _KpiCard(
                  title: 'Alertes météo',
                  value: '1',
                  icon: Icons.warning_amber,
                  color: OliveColors.danger,
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Health Distribution Chart
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: OliveColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: OliveColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Répartition par état de santé',
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: OliveColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 200,
                    child: Stack(
                      children: [
                        PieChart(
                          PieChartData(
                            sectionsSpace: 2,
                            centerSpaceRadius: 60,
                            sections: [
                              PieChartSectionData(
                                color: OliveColors.accent,
                                value: 87,
                                title: '',
                                radius: 20,
                              ),
                              PieChartSectionData(
                                color: OliveColors.danger,
                                value: 8,
                                title: '',
                                radius: 20,
                              ),
                              PieChartSectionData(
                                color: OliveColors.warning,
                                value: 5,
                                title: '',
                                radius: 20,
                              ),
                            ],
                          ),
                        ),
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '87%',
                                style: TextStyle(
                                  fontFamily: 'Work Sans',
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: OliveColors.accent,
                                ),
                              ),
                              const Text(
                                'Sains',
                                style: TextStyle(
                                  fontFamily: 'Work Sans',
                                  fontSize: 12,
                                  color: OliveColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _ChartLegend(color: OliveColors.accent, label: 'Sain (87%)'),
                      _ChartLegend(color: OliveColors.danger, label: 'Malade (8%)'),
                      _ChartLegend(color: OliveColors.warning, label: 'À risque (5%)'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Monthly Evolution Chart Placeholder
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: OliveColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: OliveColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Évolution mensuelle',
                    style: TextStyle(
                      fontFamily: 'Work Sans',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: OliveColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 200,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: 20,
                          getDrawingHorizontalLine: (value) {
                            return FlLine(color: OliveColors.border, strokeWidth: 1);
                          },
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                const months = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin'];
                                if (value.toInt() >= 0 && value.toInt() < months.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      months[value.toInt()],
                                      style: const TextStyle(color: OliveColors.textSecondary, fontSize: 12),
                                    ),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 20,
                              reservedSize: 40,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  value.toInt().toString(),
                                  style: const TextStyle(color: OliveColors.textSecondary, fontSize: 12),
                                );
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        minX: 0,
                        maxX: 5,
                        minY: 0,
                        maxY: 100,
                        lineBarsData: [
                          LineChartBarData(
                            spots: const [
                              FlSpot(0, 60),
                              FlSpot(1, 65),
                              FlSpot(2, 70),
                              FlSpot(3, 85),
                              FlSpot(4, 82),
                              FlSpot(5, 87),
                            ],
                            isCurved: true,
                            color: OliveColors.accent,
                            barWidth: 3,
                            isStrokeCapRound: true,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(
                              show: true,
                              color: OliveColors.accent.withOpacity(0.1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80), // Bottom spacing for nav bar
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: OliveColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: OliveColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Work Sans',
                  fontSize: 12,
                  color: OliveColors.textSecondary,
                ),
              ),
              Icon(icon, size: 16, color: color),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Work Sans',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartLegend extends StatelessWidget {
  final Color color;
  final String label;

  const _ChartLegend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Work Sans',
            fontSize: 10,
            color: OliveColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
