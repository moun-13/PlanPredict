# 🌱 PlantDoc Vision — Intelligent Plant Disease Detection using Deep Learning

<p align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart)
![Python](https://img.shields.io/badge/Python-3.11-3776AB?style=for-the-badge&logo=python)
![FastAPI](https://img.shields.io/badge/FastAPI-0.115+-009688?style=for-the-badge&logo=fastapi)
![TensorFlow](https://img.shields.io/badge/TensorFlow-2.x-FF6F00?style=for-the-badge&logo=tensorflow)

</p>

<h3 align="center">
🌿 AI-Powered Mobile Application for Real-Time Plant Disease Detection
</h3>

---

# 📖 Project Overview

PlantDoc Vision is a modern Artificial Intelligence application designed to automatically detect plant diseases from leaf images.

The project combines **Mobile Development**, **Computer Vision**, **Deep Learning**, and **REST API Development** to provide farmers, researchers and students with a fast and intelligent diagnosis tool.

Users simply capture or upload a photo of a plant leaf, and the application analyzes it using a Convolutional Neural Network (CNN) trained with TensorFlow. The prediction is processed by a FastAPI backend and displayed through an intuitive Flutter interface.

The system provides:

- 🌱 Disease identification
- 🤖 AI-powered prediction
- 📊 Confidence score
- 💊 Treatment recommendation
- ⚡ Real-time inference

---

# 📑 Table of Contents

- Project Overview
- Features
- Supported Plants
- AI Prediction Pipeline
- Technical Architecture
- Technologies
- Project Structure
- Installation
- Running the Application
- Machine Learning Model
- Future Improvements
- Contribution
- Author

---

# ✨ Features

## 📸 Image Acquisition

- Capture image using device camera
- Import image from gallery
- Automatic image preprocessing

---

## 🤖 AI Disease Detection

- TensorFlow Deep Learning model
- CNN image classifier
- Real-time prediction
- Confidence score

---

## 💊 Smart Recommendations

After prediction the application provides:

- Disease description
- Treatment recommendation
- Prevention advice

---

## 🌍 Cross Platform

Developed using Flutter.

Supported platforms:

- Android
- iOS
- Windows
- Linux
- macOS
- Web

---

# 🌿 Supported Plants

| Plant | Status |
|--------|--------|
| 🍅 Tomato | Healthy |
| 🍅 Tomato | Early Blight |
| 🥔 Potato | Healthy |
| 🥔 Potato | Early Blight |

---

# 🤖 AI Prediction Pipeline

```text
Leaf Image
      │
      ▼
Image Preprocessing
      │
      ▼
TensorFlow CNN Model
      │
      ▼
Prediction
      │
      ▼
Confidence Score
      │
      ▼
Treatment Recommendation
```

---

# 🏗 Technical Architecture

```text
                Flutter Mobile Application
                        │
                        │ HTTP REST
                        ▼
                FastAPI Backend Server
                        │
        ┌───────────────┼────────────────┐
        ▼               ▼                ▼
 Image Processing   TensorFlow CNN   Prediction API
        │
        ▼
 Prediction Result
```

---

# 🛠 Technologies Used

## 📱 Frontend

- Flutter
- Dart
- Material Design
- HTTP Package
- Image Picker

---

## ⚙ Backend

- Python
- FastAPI
- TensorFlow
- NumPy
- Pillow
- Uvicorn

---

## 🤖 Artificial Intelligence

- Deep Learning
- Convolutional Neural Network (CNN)
- TensorFlow / Keras
- Image Classification

---

# 📂 Project Structure

```text
PlantDocVision/

│
├── lib/
│   ├── screens/
│   ├── services/
│   ├── widgets/
│   ├── models/
│   └── main.dart
│
├── plantdoc_backend/
│   ├── main.py
│   ├── train_model.py
│   ├── model.h5
│   ├── requirements.txt
│   └── utils.py
│
├── android/
├── ios/
├── linux/
├── macos/
├── windows/
├── web/
│
├── assets/
│
├── pubspec.yaml
│
└── README.md
```

---

# 📦 Installation

## 1️⃣ Clone Repository

```bash
git clone https://github.com/yourusername/PlantDocVision.git

cd PlantDocVision
```

---

# ⚙ Backend Installation

Create virtual environment

```bash
python -m venv venv
```

Activate

Windows

```bash
venv\Scripts\activate
```

Linux / macOS

```bash
source venv/bin/activate
```

Install dependencies

```bash
pip install -r requirements.txt
```

Run API

```bash
uvicorn main:app --reload
```

---

# 📱 Flutter Installation

Install packages

```bash
flutter pub get
```

Run application

```bash
flutter run
```

---

# 🚀 Running the Application

1. Start FastAPI backend

```bash
uvicorn main:app --reload
```

2. Launch Flutter application

```bash
flutter run
```

3. Capture or import a plant leaf image

4. Receive:

- Disease prediction
- Confidence score
- Recommended treatment

---

# 🧠 Machine Learning Model

The application uses a Convolutional Neural Network (CNN) trained with TensorFlow.

### Model Classes

| Class | Description |
|--------|-------------|
| Potato Healthy | Healthy potato leaf |
| Potato Early Blight | Potato disease |
| Tomato Healthy | Healthy tomato leaf |
| Tomato Early Blight | Tomato disease |

---

# 📈 Future Improvements

- 🌿 Support additional plant species
- ☁ Deploy API on cloud
- 📱 Offline prediction
- 🌍 Multilingual interface
- 📊 Prediction history
- 🔥 Explainable AI (Grad-CAM)
- 🎯 Object Detection using YOLO
- 👨‍🌾 Farmer recommendation system

---

# 🤝 Contribution

Contributions are welcome.

```bash
Fork the project

Create your Feature Branch

git checkout -b feature/NewFeature

Commit your changes

git commit -m "Add New Feature"

Push

git push origin feature/NewFeature

Open a Pull Request
```

---

# 👨‍💻 Author

**Mohamed Mimoune**

🎓 Computer Engineering Student

Specialization:

- Artificial Intelligence
- Machine Learning
- Deep Learning
- Computer Vision
- Mobile Development
- Backend Development

LinkedIn:
> www.linkedin.com/in/mohamed-mimoune

GitHub:
> https://github.com/moun-13

---

# ⭐ If you like this project

Please consider giving it a ⭐ on GitHub.

It helps the project gain visibility and supports future improvements.

---

<p align="center">

Made with ❤️ using Flutter • FastAPI • TensorFlow

</p>
