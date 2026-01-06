import 'package:flutter/material.dart';

import '../widgets/header.dart';
import '../widgets/stat_cards.dart';
import '../widgets/balance_chart.dart';
import '../widgets/productivity_trends.dart';
import '../widgets/timer_widget.dart';
import '../widgets/reminders_section.dart';
import '../widgets/ai_insights.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1a0f3c),
              Color(0xFF2d1b69),
              Color(0xFF1a0f3c),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Header(),
                SizedBox(height: 24),
                StatCards(),
                SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          ProductivityTrends(),
                          SizedBox(height: 16),
                          TimerWidget(),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          BalanceChart(),
                          SizedBox(height: 16),
                          RemindersSection(),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                AIInsights(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
