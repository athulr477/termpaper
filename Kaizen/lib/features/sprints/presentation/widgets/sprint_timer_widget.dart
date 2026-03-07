import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/sprint_model.dart';

/// Sprint countdown timer widget (FR21)
class SprintTimerWidget extends StatefulWidget {
  final SprintModel sprint;

  const SprintTimerWidget({super.key, required this.sprint});

  @override
  State<SprintTimerWidget> createState() => _SprintTimerWidgetState();
}

class _SprintTimerWidgetState extends State<SprintTimerWidget> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _updateRemaining();
    _startTimerIfActive();
  }

  @override
  void didUpdateWidget(covariant SprintTimerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // When sprint status changes (e.g. planning → active), restart timer
    if (oldWidget.sprint.status != widget.sprint.status) {
      _timer?.cancel();
      _timer = null;
      _updateRemaining();
      _startTimerIfActive();
    }
  }

  void _startTimerIfActive() {
    if (widget.sprint.isActive && _timer == null) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        _updateRemaining();
      });
    }
  }

  void _updateRemaining() {
    final now = DateTime.now();
    final end = widget.sprint.endDate;
    setState(() {
      _remaining = end.isAfter(now) ? end.difference(now) : Duration.zero;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final days = _remaining.inDays;
    final hours = _remaining.inHours % 24;
    final minutes = _remaining.inMinutes % 60;
    final seconds = _remaining.inSeconds % 60;

    final totalDuration = widget.sprint.endDate
        .difference(widget.sprint.startDate)
        .inSeconds;
    final elapsed = totalDuration - _remaining.inSeconds;
    final progress = totalDuration > 0 ? elapsed / totalDuration : 0.0;

    return Column(
      children: [
        // Date range
        Row(
          children: [
            Icon(Icons.date_range, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 4),
            Text(
              '${_formatDate(widget.sprint.startDate)} → ${_formatDate(widget.sprint.endDate)}',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 12),

        if (widget.sprint.isActive) ...[
          // Countdown
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _TimeUnit(value: days, label: 'days'),
              _TimeUnit(value: hours, label: 'hrs'),
              _TimeUnit(value: minutes, label: 'min'),
              _TimeUnit(value: seconds, label: 'sec'),
            ],
          ),
          const SizedBox(height: 12),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 6,
              backgroundColor: AppColors.primaryBlue.withValues(alpha: 0.1),
            ),
          ),
        ] else if (widget.sprint.status == SprintStatus.planning) ...[
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.pending, color: Colors.amber, size: 18),
                SizedBox(width: 8),
                Text('Sprint not started yet'),
              ],
            ),
          ),
        ] else ...[
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.accentGreen.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.check_circle, color: AppColors.accentGreen, size: 18),
                SizedBox(width: 8),
                Text('Sprint completed'),
              ],
            ),
          ),
        ],
      ],
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day}/${date.month}/${date.year}';
}

class _TimeUnit extends StatelessWidget {
  final int value;
  final String label;

  const _TimeUnit({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            value.toString().padLeft(2, '0'),
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
