import 'package:flutter/material.dart';

class StatsBar extends StatelessWidget {
  final int moves;
  final int matches;
  final int totalPairs;
  final String elapsed;
  final int score;

  const StatsBar({
    super.key,
    required this.moves,
    required this.matches,
    required this.totalPairs,
    required this.elapsed,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatItem(
                  icon: Icons.touch_app,
                  label: 'Moves',
                  value: '$moves'),
              _divider(),
              _StatItem(
                  icon: Icons.compare,
                  label: 'Pairs',
                  value: '$matches / $totalPairs'),
              _divider(),
              _StatItem(
                  icon: Icons.timer_outlined,
                  label: 'Time',
                  value: elapsed),
              _divider(),
              _StatItem(
                  icon: Icons.star_outline,
                  label: 'Score',
                  value: '$score'),
            ],
          ),
          const SizedBox(height: 8),
          // progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: totalPairs > 0 ? matches / totalPairs : 0,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF69F0AE)),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        width: 1, height: 36, color: Colors.white12);
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: const Color(0xFFFFD700)),
            const SizedBox(width: 3),
            Text(label,
                style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white38,
                    letterSpacing: 0.5)),
          ],
        ),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
      ],
    );
  }
}
