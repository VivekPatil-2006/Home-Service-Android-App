import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsSampleData {
  static int totalUsers = 1200;
  static int totalProviders = 85;
  static int totalServices = 34;
  static int totalBookings = 420;
  static int activeProviders = 67;
  static int inactiveProviders = 18;
  static List<BarChartGroupData> monthlyBookings = [
    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 30, color: Colors.deepPurple)]),
    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 42, color: Colors.deepPurple)]),
    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 55, color: Colors.deepPurple)]),
    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 60, color: Colors.deepPurple)]),
    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 80, color: Colors.deepPurple)]),
    BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 75, color: Colors.deepPurple)]),
  ];
}
