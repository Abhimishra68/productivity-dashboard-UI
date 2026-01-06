import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RemindersSection extends StatelessWidget {
  const RemindersSection({Key? key}) : super(key: key);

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Reminders',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1a1a1a),
                ),
              ),
              Row(
                children: [
                  Icon(Icons.chevron_left, color: Color(0xFFd1d5db), size: 18),
                  Icon(Icons.chevron_right, color: Color(0xFFd1d5db), size: 18),
                ],
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            'What\'s coming up next:',
            style: GoogleFonts.inter(
              fontSize: 11,
              color: Color(0xFF9ca3af),
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xFFf9fafb),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Color(0xFFe5e7eb),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.event, color: Color(0xFFfbbf24), size: 16),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today\'s Meeting',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1a1a1a),
                        ),
                      ),
                      Text(
                        'Review campaign results with team.',
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          color: Color(0xFF9ca3af),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
