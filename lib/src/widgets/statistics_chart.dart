import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/course.dart';

class StatisticsChart extends StatelessWidget {
  final List<Course> courses;

  const StatisticsChart({super.key, required this.courses});

  @override
  Widget build(BuildContext context) {
    if (courses.isEmpty) {
      return const Center(child: Text('No data for chart'));
    }

    // Group courses by semester and calculate GPA for each
    final Map<String, List<Course>> semesterCourses = {};
    for (var course in courses) {
      if (!semesterCourses.containsKey(course.semester)) {
        semesterCourses[course.semester] = [];
      }
      semesterCourses[course.semester]!.add(course);
    }

    final List<MapEntry<String, double>> semesterGpas = [];
    semesterCourses.forEach((semester, courseList) {
      double totalPoints = 0;
      int totalCredits = 0;
      for (var course in courseList) {
        // Assuming you have a helper to get points from grade
        // For simplicity, let's assume a basic mapping or use your GradeScale logic
        // You might need to import DefaultGradeScales here
        // totalPoints += DefaultGradeScales.getPointsByLetter(course.grade) * course.credits;
        // totalCredits += course.credits;
      }
      // double gpa = totalCredits > 0 ? totalPoints / totalCredits : 0.0;
      // semesterGpas.add(MapEntry(semester, gpa));
    });

    // Sort semesters (logic depends on your semester naming convention)
    // semesterGpas.sort((a, b) => a.key.compareTo(b.key));

    return AspectRatio(
      aspectRatio: 1.70,
      child: Padding(
        padding: const EdgeInsets.only(
          right: 18,
          left: 12,
          top: 24,
          bottom: 12,
        ),
        child: LineChart(
          LineChartData(
            gridData: FlGridData(
              show: true,
              drawVerticalLine: true,
              horizontalInterval: 1,
              verticalInterval: 1,
            ),
            titlesData: FlTitlesData(
              show: true,
              rightTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  interval: 1,
                  getTitlesWidget: (value, meta) {
                    // Map index to semester name
                    return Text(value.toInt().toString());
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 1,
                  reservedSize: 42,
                ),
              ),
            ),
            borderData: FlBorderData(
              show: true,
              border: Border.all(color: const Color(0xff37434d)),
            ),
            minX: 0,
            maxX: 10, // Adjust based on data
            minY: 0,
            maxY: 4,
            lineBarsData: [
              LineChartBarData(
                spots: const [
                  FlSpot(0, 3.0),
                  FlSpot(1, 3.5),
                  FlSpot(2, 3.2),
                  FlSpot(3, 3.8),
                ], // Replace with actual data points
                isCurved: true,
                color: Colors.blue,
                barWidth: 5,
                isStrokeCapRound: true,
                dotData: FlDotData(
                  show: false,
                ),
                belowBarData: BarAreaData(
                  show: true,
                  color: Colors.blue.withOpacity(0.3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
