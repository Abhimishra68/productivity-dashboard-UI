import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';

class BalanceChart extends StatelessWidget {
  const BalanceChart({Key? key}) : super(key: key);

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
            'Work-Life Balance',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1a1a1a),
            ),
          ),
          SizedBox(height: 16),
          Center(
            child: SizedBox(
              width: 120,
              height: 120,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      color: Color(0xFF7c3aed),
                      value: 65,
                      radius: 40,
                      showTitle: false,
                    ),
                    PieChartSectionData(
                      color: Color(0xFF8b5cf6).withOpacity(0.35),
                      value: 35,
                      radius: 40,
                      showTitle: false,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _BalanceLegend(
                color: Color(0xFF7c3aed),
                label: 'Work',
                value: '65%',
              ),
              _BalanceLegend(
                color: Color(0xFF8b5cf6),
                label: 'Life',
                value: '35%',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BalanceLegend extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _BalanceLegend({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 11,
            color: Color(0xFF9ca3af),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1a1a1a),
          ),
        ),
      ],
    );
  }
}
