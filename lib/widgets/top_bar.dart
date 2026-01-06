import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TopBar extends StatelessWidget {
  const TopBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Color(0xFFFAFAFA), // Light background for top bar
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '✕ Equa',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1a1a1a),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.notifications_none, color: Color(0xFF666666), size: 20),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    onPressed: () {},
                  ),
                  SizedBox(width: 12),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF7c3aed),
                          Color(0xFF8b5cf6),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'A',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12),
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFFF0F0F0),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Color(0xFFE0E0E0),
                width: 1,
              ),
            ),
            child: TextField(
              style: GoogleFonts.inter(fontSize: 14, color: Color(0xFF1a1a1a)),
              decoration: InputDecoration(
                hintText: 'Search or type a command',
                hintStyle: GoogleFonts.inter(
                  fontSize: 13,
                  color: Color(0xFF999999),
                ),
                prefixIcon: Icon(Icons.search, color: Color(0xFF999999), size: 18),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Text(
                    '⌘ F',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: Color(0xFF999999),
                    ),
                  ),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
