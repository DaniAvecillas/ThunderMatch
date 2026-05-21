import 'package:flutter/material.dart';
import 'game_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D2137), Color(0xFF1B5E20), Color(0xFF0D2137)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),

                // ── Logo / Trophy icon ─────────────────────────────────
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.12),
                    border: Border.all(color: const Color(0xFFFFD700), width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFD700).withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.sports_soccer,
                      size: 64, color: Color(0xFFFFD700)),
                ),

                const SizedBox(height: 24),

                // ── Title ─────────────────────────────────────────────
                const Text(
                  'THUNDERMATCH',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFFFD700),
                    letterSpacing: 4,
                  ),
                ),
                const Text(
                  'Thunder Bay Sports Edition',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Colors.white70,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 8),
                Container(
                  width: 180,
                  height: 2,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.transparent, Color(0xFFFFD700), Colors.transparent],
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                const Text(
                  'Lakehead University  •  Thunder Bay, ON  •  CS5450',
                  style: TextStyle(fontSize: 12, color: Colors.white38),
                ),

                const SizedBox(height: 40),

                // ── Sports preview cards grid ─────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    children: [
                      'assets/images/soccer_ball.png',
                      'assets/images/basketball.png',
                      'assets/images/american_football.png',
                      'assets/images/tennis.png',
                      'assets/images/baseball.png',
                      'assets/images/olympic_rings.png',
                      'assets/images/trophy.png',
                      'assets/images/stadium.png',
                    ].map((path) => _PreviewCard(imagePath: path)).toList(),
                  ),
                ),

                const SizedBox(height: 40),

                // ── How to play ───────────────────────────────────────
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 28),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('How to Play',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFFD700))),
                      SizedBox(height: 8),
                      _HowToItem(icon: Icons.touch_app,
                          text: 'Tap any card to reveal it'),
                      _HowToItem(icon: Icons.compare,
                          text: 'Find its matching sports image'),
                      _HowToItem(icon: Icons.emoji_events,
                          text: 'Match all 8 pairs to win!'),
                      _HowToItem(icon: Icons.speed,
                          text: 'Fewer moves & less time = more score'),
                    ],
                  ),
                ),

                const SizedBox(height: 36),

                // ── Start Button ──────────────────────────────────────
                ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const GameScreen()),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD700),
                    foregroundColor: const Color(0xFF0D2137),
                    minimumSize: const Size(220, 56),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    elevation: 8,
                    shadowColor: const Color(0xFFFFD700).withOpacity(0.5),
                    textStyle: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.play_arrow_rounded, size: 28),
                      SizedBox(width: 8),
                      Text('START GAME'),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Small helper widgets ───────────────────────────────────────────────────

class _PreviewCard extends StatelessWidget {
  final String imagePath;
  const _PreviewCard({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white24),
      ),
      padding: const EdgeInsets.all(6),
      child: Image.asset(imagePath, fit: BoxFit.contain),
    );
  }
}

class _HowToItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _HowToItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.white60),
          const SizedBox(width: 10),
          Expanded(
              child: Text(text,
                  style: const TextStyle(color: Colors.white70, fontSize: 13))),
        ],
      ),
    );
  }
}
