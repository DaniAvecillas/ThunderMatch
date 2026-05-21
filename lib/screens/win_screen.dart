import 'package:flutter/material.dart';

class WinScreen extends StatelessWidget {
  final int moves;
  final int elapsed;
  final int score;
  final VoidCallback onPlayAgain;

  const WinScreen({
    super.key,
    required this.moves,
    required this.elapsed,
    required this.score,
    required this.onPlayAgain,
  });

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  String _getRating() {
    if (score >= 900) return '🏆 Champion';
    if (score >= 700) return '🥇 All-Star';
    if (score >= 500) return '🥈 Pro';
    if (score >= 300) return '🥉 Amateur';
    return '🎽 Rookie';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D2137), Color(0xFF1B5E20), Color(0xFF0D2137)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  // ── Trophy animation ─────────────────────────────────
                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFD700).withOpacity(0.15),
                      border: Border.all(
                          color: const Color(0xFFFFD700), width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD700).withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Image.asset('assets/images/trophy.png',
                        fit: BoxFit.contain, width: 90, height: 90),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'YOU WIN!',
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFFFD700),
                      letterSpacing: 6,
                    ),
                  ),

                  const SizedBox(height: 6),
                  Text(
                    _getRating(),
                    style: const TextStyle(fontSize: 22, color: Colors.white70),
                  ),

                  const SizedBox(height: 32),

                  // ── Stats cards ──────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      children: [
                        _StatCard(
                            icon: Icons.touch_app,
                            label: 'Moves',
                            value: '$moves'),
                        const SizedBox(width: 12),
                        _StatCard(
                            icon: Icons.timer,
                            label: 'Time',
                            value: _formatTime(elapsed)),
                        const SizedBox(width: 12),
                        _StatCard(
                            icon: Icons.star,
                            label: 'Score',
                            value: '$score'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ── Play again ───────────────────────────────────────
                  ElevatedButton(
                    onPressed: onPlayAgain,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: const Color(0xFF0D2137),
                      minimumSize: const Size(200, 52),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                      elevation: 8,
                      shadowColor:
                          const Color(0xFFFFD700).withOpacity(0.5),
                      textStyle: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w900),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.refresh_rounded, size: 24),
                        SizedBox(width: 8),
                        Text('PLAY AGAIN'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextButton(
                    onPressed: () =>
                        Navigator.popUntil(context, (r) => r.isFirst),
                    child: const Text('Back to Home',
                        style: TextStyle(color: Colors.white54, fontSize: 14)),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatCard(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFFFFD700), size: 24),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Colors.white)),
            Text(label,
                style: const TextStyle(fontSize: 11, color: Colors.white54)),
          ],
        ),
      ),
    );
  }
}
