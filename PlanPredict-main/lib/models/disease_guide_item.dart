class DiseaseGuideItem {
  final String id;
  final String plantType; // e.g. "Tomate", "Pomme de terre", "Maïs"
  final String diseaseName;
  final String imageUrl;
  final List<String> symptoms;
  final List<String> causes;
  final List<String> prevention;
  final List<String> recommendations;

  DiseaseGuideItem({
    required this.id,
    required this.plantType,
    required this.diseaseName,
    required this.imageUrl,
    required this.symptoms,
    required this.causes,
    required this.prevention,
    required this.recommendations,
  });
}
