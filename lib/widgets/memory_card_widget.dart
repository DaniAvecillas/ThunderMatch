import 'dart:math';
import 'package:flutter/material.dart';
import '../models/card_model.dart';

class MemoryCardWidget extends StatefulWidget {
  final CardModel card;
  final VoidCallback onTap;

  const MemoryCardWidget({
    super.key,
    required this.card,
    required this.onTap,
  });

  @override
  State<MemoryCardWidget> createState() => _MemoryCardWidgetState();
}

class _MemoryCardWidgetState extends State<MemoryCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // If card starts flipped (shouldn't happen normally), jump to end
    if (widget.card.isFlipped || widget.card.isMatched) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(MemoryCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final shouldBeFlipped =
        widget.card.isFlipped || widget.card.isMatched;
    final wasFlipped =
        oldWidget.card.isFlipped || oldWidget.card.isMatched;

    if (shouldBeFlipped && !wasFlipped) {
      _controller.forward();
    } else if (!shouldBeFlipped && wasFlipped) {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (_, __) {
          // Flip angle in radians
          final angle = _animation.value * pi;
          // Show back face when angle <= π/2, front face after
          final showFront = angle > pi / 2;

          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateY(angle),
            alignment: Alignment.center,
            child: showFront
                ? Transform(
                    // Counter-rotate the front face to cancel the parent rotation
                    transform: Matrix4.identity()..rotateY(pi),
                    alignment: Alignment.center,
                    child: _FrontFace(
                      card: widget.card,
                    ),
                  )
                : _BackFace(isMatched: widget.card.isMatched),
          );
        },
      ),
    );
  }
}

// ── Front (image) face ─────────────────────────────────────────────────────

class _FrontFace extends StatelessWidget {
  final CardModel card;
  const _FrontFace({required this.card});

  @override
  Widget build(BuildContext context) {
    final isMatched = card.isMatched;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isMatched
            ? const Color(0xFF1B5E20).withOpacity(0.85)
            : const Color(0xFF0D2D50),
        border: Border.all(
          color: isMatched
              ? const Color(0xFF69F0AE)
              : const Color(0xFF90CAF9),
          width: isMatched ? 2.5 : 1.5,
        ),
        boxShadow: isMatched
            ? [
                BoxShadow(
                  color: const Color(0xFF69F0AE).withOpacity(0.4),
                  blurRadius: 10,
                  spreadRadius: 1,
                )
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Image.asset(
                card.imagePath,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.medium,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Text(
              card.label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color:
                    isMatched ? const Color(0xFF69F0AE) : Colors.white70,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Back (question mark) face ───────────────────────────────────────────────

class _BackFace extends StatelessWidget {
  final bool isMatched;
  const _BackFace({this.isMatched = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFF42A5F5), width: 1.5),
      ),
      child: Stack(
        children: [
          // Field pattern
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CustomPaint(painter: _FieldPatternPainter()),
            ),
          ),
          // Question mark
          const Center(
            child: Text(
              '?',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: Color(0xFFFFD700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Paints subtle diagonal lines on the card back (jersey pattern)
class _FieldPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.04)
      ..strokeWidth = 1;

    for (double i = -size.height; i < size.width + size.height; i += 12) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i + size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
