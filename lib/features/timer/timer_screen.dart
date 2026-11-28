
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:studymate/core/theme/app_colors.dart';
import 'package:studymate/features/timer/timer_view_model.dart';
import 'package:studymate/features/timer/study_statistics_view_model.dart';

class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }

    return '${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TimerViewModel>(
      builder: (context, timer, child) {
        final progress = timer.totalSeconds == 0
            ? 0.0
            : timer.remainingSeconds / timer.totalSeconds;

        return Scaffold(
          backgroundColor: AppColors.cream,
          appBar: AppBar(
            title: const Text('Study Timer'),
            backgroundColor: AppColors.cream,
            elevation: 0,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  const Text(
                    'Stay focused and make it count!',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Timer mode selector
                  Row(
                    children: [
                      _ModeButton(
                        label: 'Focus',
                        selected: timer.mode == TimerMode.focus,
                        onTap: () => timer.changeMode(TimerMode.focus),
                      ),
                      const SizedBox(width: 8),
                      _ModeButton(
                        label: 'Short Break',
                        selected: timer.mode == TimerMode.shortBreak,
                        onTap: () => timer.changeMode(TimerMode.shortBreak),
                      ),
                      const SizedBox(width: 8),
                      _ModeButton(
                        label: 'Long Break',
                        selected: timer.mode == TimerMode.longBreak,
                        onTap: () => timer.changeMode(TimerMode.longBreak),
                      ),
                    ],
                  ),

                  const SizedBox(height: 36),

                  // Circular timer
                  SizedBox(
                    width: 260,
                    height: 260,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox.expand(
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 12,
                            backgroundColor: AppColors.softPink,
                            valueColor:
                                const AlwaysStoppedAnimation<Color>(
                              AppColors.primary,
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              timer.formattedTime,
                              style: const TextStyle(
                                fontSize: 52,
                                fontWeight: FontWeight.bold,
                                color: AppColors.text,
                              ),
                            ),
                            Text(
                              timer.mode == TimerMode.focus
                                  ? 'FOCUS TIME'
                                  : timer.mode == TimerMode.shortBreak
                                      ? 'SHORT BREAK'
                                      : 'LONG BREAK',
                              style: const TextStyle(
                                color: AppColors.muted,
                                letterSpacing: 2,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Timer controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OutlinedButton(
                        onPressed: timer.resetTimer,
                        child: const Text('Reset'),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        onPressed: timer.isRunning
                            ? timer.pauseTimer
                            : timer.startTimer,
                        icon: Icon(
                          timer.isRunning
                              ? Icons.pause
                              : Icons.play_arrow,
                        ),
                        label: Text(
                          timer.isRunning ? 'Pause' : 'Start',
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: timer.stopTimer,
                        child: const Text('Stop'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 36),

                  // Statistics
                  Consumer<StudyStatisticsViewModel>(
                    builder: (context, statistics, child) {
                      final daily = statistics.dailyStudySeconds;
                      final weekly = statistics.weeklyStudySeconds;
                      final totalSessions =
                          statistics.totalFocusSessions;
                      final average = statistics.averageStudySeconds;
                      final weeklyData =
                          statistics.weeklyDailyStudySeconds;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Study Statistics',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.text,
                            ),
                          ),
                          const SizedBox(height: 16),

                          Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  title: 'Today',
                                  value: _formatDuration(daily),
                                  icon: Icons.today,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatCard(
                                  title: 'This Week',
                                  value: _formatDuration(weekly),
                                  icon: Icons.calendar_month,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  title: 'Focus Sessions',
                                  value: '$totalSessions',
                                  icon: Icons.check_circle_outline,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatCard(
                                  title: 'Average / Active Day',
                                  value: _formatDuration(average),
                                  icon: Icons.trending_up,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Last 7 Days',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.text,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  height: 150,
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.end,
                                    children: List.generate(7, (index) {
                                      final maxSeconds = weeklyData.fold<int>(
                                        0,
                                        (a, b) => a > b ? a : b,
                                      );

                                      final barHeight = maxSeconds == 0
                                          ? 0.0
                                          : (weeklyData[index] /
                                                  maxSeconds) *
                                              100;

                                      final day = DateTime.now().subtract(
                                        Duration(days: 6 - index),
                                      );

                                      const labels = [
                                        'Mon',
                                        'Tue',
                                        'Wed',
                                        'Thu',
                                        'Fri',
                                        'Sat',
                                        'Sun',
                                      ];

                                      return Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Container(
                                              height: barHeight,
                                              width: 16,
                                              decoration: BoxDecoration(
                                                color: AppColors.primary,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              labels[day.weekday - 1],
                                              style: const TextStyle(
                                                fontSize: 10,
                                                color: AppColors.muted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: 22,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor:
              selected ? AppColors.primary : AppColors.card,
          foregroundColor:
              selected ? Colors.white : AppColors.text,
          side: BorderSide(
            color: selected ? AppColors.primary : Colors.transparent,
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11),
        ),
      ),
    );
  }
}
