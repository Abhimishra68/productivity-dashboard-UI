import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const BottomNav({
    Key? key,
    required this.selectedIndex,
    required this.onItemSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFFAFAFA),
        border: Border(
          top: BorderSide(
            color: Color(0xFFE0E0E0),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: onItemSelected,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Color(0xFFFAFAFA),
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 24),
              activeIcon: Icon(Icons.home, size: 24),
              label: 'Overview',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined, size: 24),
              activeIcon: Icon(Icons.assignment, size: 24),
              label: 'Projects',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined, size: 24),
              activeIcon: Icon(Icons.calendar_today, size: 24),
              label: 'Calendar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.lightbulb_outline, size: 24),
              activeIcon: Icon(Icons.lightbulb, size: 24),
              label: 'Insights',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined, size: 24),
              activeIcon: Icon(Icons.bar_chart, size: 24),
              label: 'Analytics',
            ),
          ],
          selectedItemColor: Color(0xFF7c3aed),
          unselectedItemColor: Color(0xFF999999),
          selectedLabelStyle: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Color(0xFF7c3aed),
          ),
          unselectedLabelStyle: GoogleFonts.inter(
            fontSize: 11,
            color: Color(0xFF999999),
          ),
        ),
      ),
    );
  }
}
