import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';
import '../screens/result_screen.dart';
import '../models/prediction.dart';
import '../models/history_item.dart';
import '../data/mock_history.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  File? _selectedImage;
  bool _isLoading = false;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> analyzeImage() async {
    if (_selectedImage == null) return;

    setState(() {
      _isLoading = true;
    });

    final response = await ApiService.predictImage(_selectedImage!);

    setState(() {
      _isLoading = false;
    });

    if (response != null) {
      final prediction = Prediction.fromJson(response);

      // Save to history
      final isHealthy = prediction.className.toLowerCase().contains('healthy');
      final newItem = HistoryItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        plantName: prediction.className.contains('Tomato') ? 'Tomate' : (prediction.className.contains('Potato') ? 'Pomme de terre' : 'Plante analysée'),
        diseaseName: prediction.className,
        dateTime: DateTime.now(),
        confidence: prediction.confidence,
        severity: isHealthy ? Severity.low : Severity.high,
        status: isHealthy ? VisualStatus.healthy : VisualStatus.detected,
        imageUrl: '',
        localImagePath: _selectedImage!.path,
        symptoms: isHealthy ? ['Aucun symptôme détecté'] : ['Signes potentiels d\'infection'],
        aiAnalysis: 'L\'IA a analysé la photo et a détecté cette classification avec un indice de confiance de ${(prediction.confidence * 100).toStringAsFixed(1)}%.',
        recommendations: prediction.advice,
        prevention: isHealthy ? 'Continuez votre entretien régulier.' : 'Surveillez l\'évolution et appliquez le traitement recommandé.',
      );
      
      mockHistory.insert(0, newItem);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(prediction: prediction),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF2E7D32),
              Color(0xFF66BB6A),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [

                const SizedBox(height: 25),

                const Text(
                  "PlantDoc Vision 🌿",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                // Image Card
                GestureDetector(
                  onTap: () => pickImage(ImageSource.gallery),
                  child: Container(
                    height: 250,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white30),
                    ),
                    child: _selectedImage != null
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.file(
                        _selectedImage!,
                        fit: BoxFit.cover,
                      ),
                    )
                        : const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_photo_alternate_outlined,
                          size: 60,
                          color: Colors.white,
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Touchez pour ajouter une image",
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // Buttons Row
                Row(
                  children: [

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => pickImage(ImageSource.gallery),
                        icon: const Icon(Icons.photo),
                        label: const Text("Galerie"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.green[800],
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => pickImage(ImageSource.camera),
                        icon: const Icon(Icons.camera_alt),
                        label: const Text("Caméra"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.green[800],
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // Analyze Button
                _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: analyzeImage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1565C0), // Bleu
                      foregroundColor: Colors.white, // Texte blanc
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 8,
                    ),
                    child: const Text(
                      "Analyser la plante",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}