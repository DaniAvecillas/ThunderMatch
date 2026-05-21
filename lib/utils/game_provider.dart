import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/card_model.dart';

/// All sports cards available in the deck.
const List<Map<String, String>> _sportCards = [
  {'imagePath': 'assets/images/soccer_ball.png',      'label': 'Soccer'},
  {'imagePath': 'assets/images/basketball.png',       'label': 'Basketball'},
  {'imagePath': 'assets/images/american_football.png','label': 'Football'},
  {'imagePath': 'assets/images/tennis.png',           'label': 'Tennis'},
  {'imagePath': 'assets/images/baseball.png',         'label': 'Baseball'},
  {'imagePath': 'assets/images/olympic_rings.png',    'label': 'Olympics'},
  {'imagePath': 'assets/images/trophy.png',           'label': 'Trophy'},
  {'imagePath': 'assets/images/stadium.png',          'label': 'Stadium'},
];

enum GameStatus { idle, playing, won }

class GameProvider extends ChangeNotifier {
  // ── State ────────────────────────────────────────────────────────────────
  List<CardModel> _cards = [];
  int _flippedCount = 0;   // number of face-up unmatched cards this turn
  int? _firstIndex;        // index of the first flipped card
  bool _isLocked = false;  // prevent tapping during mismatch animation
  int _moves = 0;
  int _matches = 0;
  int _elapsedSeconds = 0;
  int _score = 0;
  GameStatus _status = GameStatus.idle;
  Timer? _timer;

  // ── Getters ──────────────────────────────────────────────────────────────
  List<CardModel> get cards     => _cards;
  int              get moves    => _moves;
  int              get matches  => _matches;
  int              get elapsed  => _elapsedSeconds;
  int              get score    => _score;
  GameStatus       get status   => _status;
  bool             get isLocked => _isLocked;

  int get totalPairs => _sportCards.length;

  String get elapsedFormatted {
    final m = _elapsedSeconds ~/ 60;
    final s = _elapsedSeconds % 60;
    return '${m.toString().padLeft(2,'0')}:${s.toString().padLeft(2,'0')}';
  }

  // ── Public API ───────────────────────────────────────────────────────────

  /// Creates and shuffles a new deck, resets all counters.
  void startGame() {
    _timer?.cancel();
    _moves = 0;
    _matches = 0;
    _elapsedSeconds = 0;
    _score = 0;
    _firstIndex = null;
    _isLocked = false;
    _status = GameStatus.playing;

    // Build one pair per sport card
    final List<CardModel> deck = [];
    for (int i = 0; i < _sportCards.length; i++) {
      deck.add(CardModel(
        id: i * 2,
        pairId: i,
        imagePath: _sportCards[i]['imagePath']!,
        label: _sportCards[i]['label']!,
      ));
      deck.add(CardModel(
        id: i * 2 + 1,
        pairId: i,
        imagePath: _sportCards[i]['imagePath']!,
        label: _sportCards[i]['label']!,
      ));
    }
    deck.shuffle();
    _cards = deck;

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _elapsedSeconds++;
      notifyListeners();
    });

    notifyListeners();
  }

  /// Called when the user taps a card at [index].
  void onCardTap(int index) {
    if (_isLocked) return;
    if (_status != GameStatus.playing) return;

    final card = _cards[index];
    if (card.isFlipped || card.isMatched) return;

    // Flip this card
    _cards[index] = card.copyWith(isFlipped: true);
    _flippedCount++;
    notifyListeners();

    if (_flippedCount == 1) {
      // First card of the turn
      _firstIndex = index;
    } else {
      // Second card — evaluate
      _moves++;
      _isLocked = true;
      final first = _cards[_firstIndex!];
      final second = _cards[index];

      if (first.pairId == second.pairId) {
        // ✅ Match
        _cards[_firstIndex!] = first.copyWith(isMatched: true, isFlipped: true);
        _cards[index]        = second.copyWith(isMatched: true, isFlipped: true);
        _matches++;
        _score += _computeMatchScore();
        _resetTurn(delay: 300);

        if (_matches == totalPairs) {
          _endGame();
        }
      } else {
        // ❌ No match — flip back after a delay
        _resetTurn(delay: 1000);
      }
    }
  }

  // ── Private helpers ──────────────────────────────────────────────────────

  int _computeMatchScore() {
    // Bonus for finding match quickly
    const base = 100;
    final speedBonus = (_elapsedSeconds < 30) ? 50 : (_elapsedSeconds < 60) ? 25 : 0;
    return base + speedBonus;
  }

  void _resetTurn({required int delay}) {
    Future.delayed(Duration(milliseconds: delay), () {
      // If no match, flip both cards back down
      for (int i = 0; i < _cards.length; i++) {
        if (_cards[i].isFlipped && !_cards[i].isMatched) {
          _cards[i] = _cards[i].copyWith(isFlipped: false);
        }
      }
      _flippedCount = 0;
      _firstIndex = null;
      _isLocked = false;
      notifyListeners();
    });
  }

  void _endGame() {
    _timer?.cancel();
    _status = GameStatus.won;
    // Time bonus: faster = more points
    final timeBonus = (_elapsedSeconds < 60) ? 500
        : (_elapsedSeconds < 120) ? 250
        : (_elapsedSeconds < 180) ? 100
        : 0;
    _score += timeBonus;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
