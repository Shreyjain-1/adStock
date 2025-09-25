/*import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:adstack/data/data.dart'; // your dummy data

class SimpleLineGraph extends StatelessWidget {
  const SimpleLineGraph({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 200,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: true),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true),
            ),
          ),
          borderData: FlBorderData(
            show: true,
            border: const Border(
              left: BorderSide(color: Colors.black),
              bottom: BorderSide(color: Colors.black),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: dummyData.map((point) => FlSpot(point.x, point.y)).toList(),
              isCurved: false, // simple straight lines
              color: Colors.blue,
              barWidth: 2,
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(show: false), // remove gradient for safety
            ),
          ],
        ),
      ),
    );
  }
}*/

