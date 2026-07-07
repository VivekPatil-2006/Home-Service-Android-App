import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'models/analytics_sample_data.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D28D9),
        title: const Text('Admin Dashboard', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                double cardWidth = (constraints.maxWidth - 32) / 3;
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _StatCard(title: 'Total Users', value: AnalyticsSampleData.totalUsers.toString(), icon: Icons.people, color: Colors.deepPurple, width: cardWidth),
                    _StatCard(title: 'Providers', value: AnalyticsSampleData.totalProviders.toString(), icon: Icons.handyman, color: Colors.orange, width: cardWidth),
                    _StatCard(title: 'Services', value: AnalyticsSampleData.totalServices.toString(), icon: Icons.design_services, color: Colors.green, width: cardWidth),
                    _StatCard(title: 'Bookings', value: AnalyticsSampleData.totalBookings.toString(), icon: Icons.book_online, color: Colors.blue, width: cardWidth),
                    _StatCard(title: 'Active', value: AnalyticsSampleData.activeProviders.toString(), icon: Icons.check_circle, color: Colors.teal, width: cardWidth),
                    _StatCard(title: 'Inactive', value: AnalyticsSampleData.inactiveProviders.toString(), icon: Icons.cancel, color: Colors.red, width: cardWidth),
                  ],
                );
              },
            ),
            const SizedBox(height: 32),
            const Text('Monthly Bookings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true, reservedSize: 28),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(months[value.toInt()], style: const TextStyle(fontSize: 12)),
                          );
                        },
                        reservedSize: 32,
                      ),
                    ),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: AnalyticsSampleData.monthlyBookings,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final double width;

  const _StatCard({required this.title, required this.value, required this.icon, required this.color, required this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 10),
              Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: color)),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}
