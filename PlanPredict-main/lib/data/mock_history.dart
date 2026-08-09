import '../models/history_item.dart';

final List<HistoryItem> mockHistory = [
  HistoryItem(
    id: '1',
    plantName: 'Tomate de jardin',
    diseaseName: 'Tomato Early Blight',
    dateTime: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    confidence: 0.985,
    severity: Severity.high,
    status: VisualStatus.detected,
    imageUrl: 'https://images.unsplash.com/photo-1592841200221-a6898f307baa?auto=format&fit=crop&q=80&w=400',
    symptoms: [
      'Taches brunes ou noires sur les feuilles',
      'Anneaux concentriques dans les taches',
      'Jaunissement autour des taches'
    ],
    aiAnalysis: 'L\'IA a détecté avec une très forte confiance (98.5%) des motifs typiques d\'Alternaria solani sur les feuilles. Les anneaux concentriques caractéristiques sont clairement visibles.',
    recommendations: 'Retirez immédiatement les feuilles infectées. Appliquez un fongicide à base de cuivre tous les 7 à 10 jours.',
    prevention: 'Assurez une bonne circulation de l\'air. Évitez de mouiller les feuilles lors de l\'arrosage. Pratiquez la rotation des cultures.',
  ),
  HistoryItem(
    id: '2',
    plantName: 'Pomme de terre (Monna Lisa)',
    diseaseName: 'Potato healthy',
    dateTime: DateTime.now().subtract(const Duration(days: 3, hours: 5)),
    confidence: 0.999,
    severity: Severity.low,
    status: VisualStatus.healthy,
    imageUrl: 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?auto=format&fit=crop&q=80&w=400',
    symptoms: [
      'Aucun symptôme visible',
      'Feuillage vert et vigoureux'
    ],
    aiAnalysis: 'L\'analyse ne révèle aucune anomalie pigmentaire ou structurelle. Le feuillage présente une coloration uniforme typique d\'une plante en bonne santé.',
    recommendations: 'Continuez votre routine d\'entretien actuelle.',
    prevention: 'Maintenez un arrosage régulier sans excès. Inspectez visuellement une fois par semaine.',
  ),
  HistoryItem(
    id: '3',
    plantName: 'Tomate cerise',
    diseaseName: 'Tomato Septoria leaf spot',
    dateTime: DateTime.now().subtract(const Duration(days: 7, hours: 14)),
    confidence: 0.852,
    severity: Severity.moderate,
    status: VisualStatus.watch,
    imageUrl: 'https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?auto=format&fit=crop&q=80&w=400',
    symptoms: [
      'Petites taches circulaires',
      'Centre des taches gris ou beige',
      'Bordure des taches foncée'
    ],
    aiAnalysis: 'Détection de petites lésions caractéristiques de Septoria lycopersici. La maladie semble en être à son stade initial.',
    recommendations: 'Retirez les feuilles du bas touchées. Utilisez un traitement préventif bio à base de bicarbonate.',
    prevention: 'Paillez le sol pour éviter les éclaboussures de terre sur les feuilles inférieures. Espacez bien les plants.',
  ),
];
