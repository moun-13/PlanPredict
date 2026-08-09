from fastapi import FastAPI, File, UploadFile, HTTPException
from fastapi.middleware.cors import CORSMiddleware
import numpy as np
from PIL import Image
import io
import tensorflow as tf
from pathlib import Path

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

MODEL_PATH = Path(__file__).resolve().parent / "plant_model.h5"

# Charger modèle
try:
    model = tf.keras.models.load_model(MODEL_PATH)
except Exception as e:
    model = None
    print(f"Erreur lors du chargement du modèle ({MODEL_PATH}): {e}")

# noms des classes
class_names = [
    "Potato_Early_blight",
    "Potato_healthy",
    "Tomato_Early_blight",
    "Tomato_healthy"
]

# conseils pour chaque maladie
advice_dict = {
    "Potato_Early_blight": "Réduire l'humidité et utiliser un fongicide.",
    "Potato_healthy": "La plante est saine. Continuer l'entretien normal.",
    "Tomato_Early_blight": "Retirer les feuilles infectées et appliquer un traitement antifongique.",
    "Tomato_healthy": "La plante est saine. Aucun traitement nécessaire."
}

@app.get("/")
def home():
    return {"message": "PlantDoc Backend running"}

@app.post("/predict")
async def predict(file: UploadFile = File(...)):
    if model is None:
        raise HTTPException(
            status_code=503,
            detail="Modèle non chargé côté serveur. Vérifiez que 'plant_model.h5' existe.",
        )

    # Accepter image/*, application/octet-stream (Flutter) ou content_type manquant
    if file.content_type and not (
        file.content_type.startswith("image/") or file.content_type == "application/octet-stream"
    ):
        raise HTTPException(
            status_code=400,
            detail=f"Le fichier envoyé doit être une image (reçu: {file.content_type}).",
        )

    contents = await file.read()
    if not contents:
        raise HTTPException(
            status_code=400,
            detail="Le fichier est vide ou n'a pas été envoyé correctement.",
        )
    try:
        image = Image.open(io.BytesIO(contents)).convert("RGB")
    except Exception as e:
        raise HTTPException(
            status_code=400,
            detail=f"Impossible de lire l'image envoyée: {str(e)}",
        )

    image = image.resize((224, 224))

    img_array = np.array(image)
    img_array = tf.keras.applications.mobilenet_v2.preprocess_input(img_array)
    img_array = np.expand_dims(img_array, axis=0)

    predictions = model.predict(img_array)

    predicted_index = np.argmax(predictions)
    confidence = float(np.max(predictions))

    predicted_class = class_names[predicted_index]

    # récupérer conseil
    advice = advice_dict.get(predicted_class, "Aucun conseil disponible")

    return {
        "class": predicted_class.replace("_", " "),
        "confidence": confidence,
        "advice": advice
    }