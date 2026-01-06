import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductivityTrends extends StatelessWidget {
  const ProductivityTrends({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Color(0xFFe5e7eb),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Productivity Trends',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1a1a1a),
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Daily focus hours',
            style: GoogleFonts.inter(
              fontSize: 11,
              color: Color(0xFF9ca3af),
            ),
          ),
          SizedBox(height: 14),
          SizedBox(
            height: 100,
            child: BarChart(
              BarChartData(
                barGroups: [
                  _makeBarGroup(0, 3.5),
                  _makeBarGroup(1, 2.8),
                  _makeBarGroup(2, 4.8),
                  _makeBarGroup(3, 3.2),
                  _makeBarGroup(4, 4.2),
                  _makeBarGroup(5, 2.0),
                  _makeBarGroup(6, 3.5),
                ],
                borderData: FlBorderData(show: false),
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const titles = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
                        return Text(
                          titles[value.toInt()],
                          style: GoogleFonts.inter(
                            fontSize: 9,
                            color: Color(0xFF9ca3af),
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            '18 h logged this week',
            style: GoogleFonts.inter(
              fontSize: 11,
              color: Color(0xFF6b7280),
            ),
          ),
          Text(
            '+12% vs last week',
            style: GoogleFonts.inter(
              fontSize: 11,
              color: Color(0xFF10b981),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: Color(0xFF7c3aed),
          width: 5,
          borderRadius: BorderRadius.circular(2),
        ),
      ],
    );
  }
}
