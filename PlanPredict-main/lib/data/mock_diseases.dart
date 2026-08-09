import '../models/disease_guide_item.dart';

final List<DiseaseGuideItem> mockDiseases = [
  DiseaseGuideItem(
    id: '1',
    plantType: 'Tomate',
    diseaseName: 'Mildiou (Early Blight)',
    imageUrl: 'https://images.unsplash.com/photo-1592841200221-a6898f307baa?auto=format&fit=crop&q=80&w=400',
    symptoms: [
      'Taches brunes avec anneaux concentriques sur les feuilles basses',
      'Jaunissement progressif du feuillage',
      'Lésions sombres sur les tiges'
    ],
    causes: [
      'Champignon Alternaria solani',
      'Temps chaud et très humide',
      'Feuillage mouillé de façon prolongée'
    ],
    prevention: [
      'Arroser au pied, jamais sur les feuilles',
      'Espaces suffisants entre les plants pour aérer',
      'Rotation des cultures (3-4 ans)'
    ],
    recommendations: [
      'Couper et brûler (ou jeter) les feuilles atteintes',
      'Traiter à la bouillie bordelaise ou fongicide cuprique',
      'Nettoyer soigneusement les outils de taille'
    ],
  ),
  DiseaseGuideItem(
    id: '2',
    plantType: 'Pomme de terre',
    diseaseName: 'Mildiou (Late Blight)',
    imageUrl: 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?auto=format&fit=crop&q=80&w=400',
    symptoms: [
      'Taches d\'aspect huileux ou brûlé sur les feuilles',
      'Duvet blanc sous les feuilles par temps humide',
      'Tiges brunissantes et pourriture des tubercules'
    ],
    causes: [
      'Agent pathogène Phytophthora infestans',
      'Temps frais et très humide (printemps/automne)',
      'Tubercules infectés restés dans le sol'
    ],
    prevention: [
      'Utiliser des plants certifiés sains',
      'Butter correctement les plants pour protéger les tubercules',
      'Détruire les repousses spontanées'
    ],
    recommendations: [
      'Arracher immédiatement les plants gravement atteints',
      'Pulvériser un fongicide préventif avant les pluies continues',
      'Récolter par temps sec et stocker au sec'
    ],
  ),
  DiseaseGuideItem(
    id: '3',
    plantType: 'Tomate',
    diseaseName: 'Septoriose (Septoria Leaf Spot)',
    imageUrl: 'https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?auto=format&fit=crop&q=80&w=400',
    symptoms: [
      'Très petites taches rondes (1-2mm) à centre grisâtre',
      'Bordure des taches brun foncé',
      'Chute prématurée des feuilles inférieures'
    ],
    causes: [
      'Champignon Septoria lycopersici',
      'Éclaboussures de pluie ou d\'arrosage depuis le sol',
      'Humidité stagnante'
    ],
    prevention: [
      'Pailler le sol sous les plants',
      'Tuteurer pour éloigner le feuillage du sol',
      'Éviter de travailler parmi les plants humides'
    ],
    recommendations: [
      'Retirer les premières feuilles du bas dès l\'apparition',
      'Appliquer un traitement fongicide (soufre ou cuivre)',
      'Retirer tous les débris en fin de saison'
    ],
  ),
  DiseaseGuideItem(
    id: '4',
    plantType: 'Maïs',
    diseaseName: 'Rouille commune (Common Rust)',
    imageUrl: 'https://images.unsplash.com/photo-1601646738910-18e32c81d3ee?auto=format&fit=crop&q=80&w=400',
    symptoms: [
      'Pustules allongées, rouge brique à brunes sur les feuilles',
      'Pustules présentes sur les deux faces de la feuille',
      'Dessèchement précoce des feuilles en cas de forte attaque'
    ],
    causes: [
      'Champignon Puccinia sorghi',
      'Températures modérées (16-25°C) et forte humidité',
      'Spores transportées par le vent'
    ],
    prevention: [
      'Choisir des variétés hybrides résistantes',
      'Éviter les semis trop tardifs',
      'Éliminer l\'Oxalis (hôte intermédiaire de certaines rouilles)'
    ],
    recommendations: [
      'Souvent peu impactant sur le rendement, surveillance requise',
      'Application de fongicide uniquement en cas d\'attaque sévère avant floraison'
    ],
  ),
  DiseaseGuideItem(
    id: '5',
    plantType: 'Pomme de terre',
    diseaseName: 'Gale commune (Common Scab)',
    imageUrl: 'https://images.unsplash.com/photo-1598442085799-74c05cb831e5?auto=format&fit=crop&q=80&w=400',
    symptoms: [
      'Lésions liégeuses en relief ou en creux sur la peau du tubercule',
      'Taches circulaires, parfois confluentes',
      'N\'affecte pas le feuillage'
    ],
    causes: [
      'Bactérie Streptomyces scabies',
      'Sols secs, chauds, légers ou très calcaires (pH élevé)',
      'Manque d\'eau lors de la formation des tubercules'
    ],
    prevention: [
      'Maintenir une bonne humidité du sol durant la tubérisation (2 à 6 semaines)',
      'Éviter d\'apporter des fumiers frais ou de la chaux',
      'Utiliser des variétés peu sensibles'
    ],
    recommendations: [
      'Maladie surtout esthétique, le tubercule reste comestible après épluchage',
      'Améliorer la rétention en eau du sol avec du compost bien mûr'
    ],
  ),
];
