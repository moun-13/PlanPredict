enum Severity { low, moderate, high }
enum VisualStatus { healthy, watch, detected }

class HistoryItem {
  final String id;
  final String plantName;
  final String diseaseName;
  final DateTime dateTime;
  final double confidence;
  final Severity severity;
  final VisualStatus status;
  final String imageUrl;
  final String? localImagePath;
  final List<String> symptoms;
  final String aiAnalysis;
  final String recommendations;
  final String prevention;

  HistoryItem({
    required this.id,
    required this.plantName,
    required this.diseaseName,
    required this.dateTime,
    required this.confidence,
    required this.severity,
    required this.status,
    required this.imageUrl,
    this.localImagePath,
    required this.symptoms,
    required this.aiAnalysis,
    required this.recommendations,
    required this.prevention,
  });
}
