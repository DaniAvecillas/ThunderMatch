/// Represents a single memory card in the game.
class CardModel {
  final int id;           // unique ID per card (0..N-1)
  final int pairId;       // cards with the same pairId form a match
  final String imagePath; // asset path to the sports image
  final String label;     // human-readable name shown on flip/match

  bool isFlipped;         // face-up?
  bool isMatched;         // permanently revealed?

  CardModel({
    required this.id,
    required this.pairId,
    required this.imagePath,
    required this.label,
    this.isFlipped = false,
    this.isMatched = false,
  });

  CardModel copyWith({bool? isFlipped, bool? isMatched}) {
    return CardModel(
      id: id,
      pairId: pairId,
      imagePath: imagePath,
      label: label,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}
