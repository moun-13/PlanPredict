class Prediction {
  final String   className;
  final double   confidence;
  final String   advice ;

  Prediction({
    required this.className,
    required this.confidence,
    required this.advice,
    });

  factory Prediction.fromJson(Map<String, dynamic> json) {
    return Prediction(
      className: json['class'] ?? '',
      confidence: (json['confidence'] as num).toDouble(),
      advice: json['advice'] ?? '',
    );
  }
}