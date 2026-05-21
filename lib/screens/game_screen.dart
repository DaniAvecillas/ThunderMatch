import 'package:flutter/material.dart';
import '../utils/game_provider.dart';
import '../widgets/memory_card_widget.dart';
import '../widgets/stats_bar.dart';
import 'win_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = GameProvider();
    _provider.addListener(_onGameUpdate);
    _provider.startGame();
  }

  void _onGameUpdate() {
    if (!mounted) return;
    setState(() {});

    // Navigate to win screen when game is won
    if (_provider.status == GameStatus.won) {
      _provider.removeListener(_onGameUpdate);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => WinScreen(
            moves: _provider.moves,
            elapsed: _provider.elapsed,
            score: _provider.score,
            onPlayAgain: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const GameScreen()),
              );
            },
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _provider.removeListener(_onGameUpdate);
    _provider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D2137), Color(0xFF163020), Color(0xFF0D2137)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── App bar ─────────────────────────────────────────────
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new,
                          color: Colors.white70),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'THUNDERMATCH',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFFFD700),
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh_rounded,
                          color: Colors.white70),
                      onPressed: () {
                        _provider.startGame();
                      },
                      tooltip: 'Restart',
                    ),
                  ],
                ),
              ),

              // ── Stats bar ───────────────────────────────────────────
              StatsBar(
                moves: _provider.moves,
                matches: _provider.matches,
                totalPairs: _provider.totalPairs,
                elapsed: _provider.elapsedFormatted,
                score: _provider.score,
              ),

              const SizedBox(height: 8),

              // ── Game grid ───────────────────────────────────────────
              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: GridView.builder(
                    itemCount: _provider.cards.length,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (ctx, index) {
                      final card = _provider.cards[index];
                      return MemoryCardWidget(
                        card: card,
                        onTap: () => _provider.onCardTap(index),
                      );
                    },
                  ),
                ),
              ),

              // ── Restart button ──────────────────────────────────────
              Padding(
                padding: const EdgeInsets.only(bottom: 14, top: 4),
                child: TextButton.icon(
                  onPressed: _provider.startGame,
                  icon: const Icon(Icons.refresh_rounded,
                      color: Colors.white54, size: 18),
                  label: const Text('Restart',
                      style: TextStyle(color: Colors.white54, fontSize: 13)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
