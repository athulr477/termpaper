import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../tasks/data/models/task_model.dart';
import '../../data/models/sprint_model.dart';

class BurndownChart extends StatelessWidget {
  final SprintModel sprint;
  final List<TaskModel> tasks;

  const BurndownChart({
    super.key,
    required this.sprint,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    final totalPoints = tasks.fold<int>(
      0, (sum, t) => sum + (t.storyPoints ?? 1),
    );
    final durationDays = sprint.endDate.difference(sprint.startDate).inDays;
    if (durationDays <= 0 || totalPoints == 0) {
      return const SizedBox.shrink();
    }

    // Ideal burndown line — straight line from totalPoints to 0
    final idealSpots = List.generate(durationDays + 1, (day) {
      final remaining = totalPoints - (totalPoints / durationDays * day);
      return FlSpot(day.toDouble(), remaining.clamp(0, totalPoints.toDouble()));
    });

    // Actual burndown — count done tasks per day
    final Map<int, int> pointsDonePerDay = {};
    for (final task in tasks) {
      if (task.status == TaskStatus.done) {
        final day = task.updatedAt != null
            ? task.updatedAt!.difference(sprint.startDate).inDays.clamp(0, durationDays)
            : durationDays;
        pointsDonePerDay[day] = (pointsDonePerDay[day] ?? 0) + (task.storyPoints ?? 1);
      }
    }

    int cumulativeDone = 0;
    final actualSpots = <FlSpot>[FlSpot(0, totalPoints.toDouble())];
    for (int day = 1; day <= durationDays; day++) {
      cumulativeDone += pointsDonePerDay[day] ?? 0;
      final remaining = (totalPoints - cumulativeDone).clamp(0, totalPoints);
      actualSpots.add(FlSpot(day.toDouble(), remaining.toDouble()));
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gridColor = isDark ? Colors.white12 : Colors.black12;
    final labelColor = isDark ? Colors.white54 : Colors.black45;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Burndown Chart',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _Legend(color: Colors.blue, label: 'Ideal'),
                const SizedBox(width: 16),
                _Legend(color: Colors.green, label: 'Actual'),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    getDrawingHorizontalLine: (_) => FlLine(
                      color: gridColor, strokeWidth: 0.5,
                    ),
                    getDrawingVerticalLine: (_) => FlLine(
                      color: gridColor, strokeWidth: 0.5,
                    ),
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: (durationDays / 4).ceilToDouble(),
                        getTitlesWidget: (value, _) => Text(
                          'D${value.toInt()}',
                          style: TextStyle(fontSize: 10, color: labelColor),
                        ),
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: (totalPoints / 4).ceilToDouble(),
                        getTitlesWidget: (value, _) => Text(
                          '${value.toInt()}',
                          style: TextStyle(fontSize: 10, color: labelColor),
                        ),
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: idealSpots,
                      isCurved: false,
                      color: Colors.blue,
                      barWidth: 1.5,
                      dashArray: [5, 5],
                      dotData: const FlDotData(show: false),
                    ),
                    LineChartBarData(
                      spots: actualSpots,
                      isCurved: true,
                      color: Colors.green,
                      barWidth: 2.5,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: Colors.green.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 16, height: 3, color: color),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
