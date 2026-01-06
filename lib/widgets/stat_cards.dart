import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StatCards extends StatelessWidget {
  const StatCards({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _StatCard(
            icon: Icons.assignment_outlined,
            iconColor: Color(0xFF333333),
            iconBgColor: Color(0xFFe5e7eb),
            title: '12',
            subtitle: 'projects',
            description: 'In Progress',
          ),
          SizedBox(width: 12),
          _StatCard(
            icon: Icons.check_circle_outline,
            iconColor: Color(0xFF7c3aed),
            iconBgColor: Color(0xFF7c3aed).withOpacity(0.15),
            title: '48',
            subtitle: 'tasks',
            description: 'Completed',
          ),
          SizedBox(width: 12),
          _StatCard(
            icon: Icons.hourglass_bottom_outlined,
            iconColor: Color(0xFF0891B2),
            iconBgColor: Color(0xFF06B6D4).withOpacity(0.15),
            title: '18',
            subtitle: 'days',
            description: 'Activity time',
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String title;
  final String subtitle;
  final String description;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFFe5e7eb),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: iconColor, size: 16),
          ),
          SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1a1a1a),
                ),
              ),
              SizedBox(width: 2),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  color: Color(0xFF9ca3af),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            description,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: Color(0xFF6b7280),
            ),
          ),
        ],
      ),
    );
  }
}
