import tensorflow as tf
from tensorflow.keras import layers, models
# py: ignore [missing-import]
# pyrefly: ignore [missing-import]
import matplotlib.pyplot as plt

AUTOTUNE = tf.data.AUTOTUNE


def preprocess(image, label):
    image = tf.keras.applications.mobilenet_v2.preprocess_input(image)
    return image, label


# chemin dataset
dataset_path = "dataset"

# charger dataset
train_dataset = tf.keras.preprocessing.image_dataset_from_directory(
    dataset_path,
    validation_split=0.2,
    subset="training",
    seed=123,
    image_size=(224, 224),
    batch_size=32,
)

val_dataset = tf.keras.preprocessing.image_dataset_from_directory(
    dataset_path,
    validation_split=0.2,
    subset="validation",
    seed=123,
    image_size=(224, 224),
    batch_size=32,
)

class_names = train_dataset.class_names

# normalisation et performances du pipeline
train_dataset = (
    train_dataset.map(preprocess)
    .cache()
    .shuffle(1000)
    .prefetch(buffer_size=AUTOTUNE)
)

val_dataset = (
    val_dataset.map(preprocess)
    .cache()
    .prefetch(buffer_size=AUTOTUNE)
)

print("Classes:", class_names)

# modèle MobileNetV2
base_model = tf.keras.applications.MobileNetV2(
    input_shape=(224, 224, 3),
    include_top=False,
    weights="imagenet",
)

base_model.trainable = False

model = models.Sequential(
    [
        base_model,
        layers.GlobalAveragePooling2D(),
        layers.Dense(128, activation="relu"),
        layers.Dropout(0.5),
        layers.Dense(len(class_names), activation="softmax"),
    ]
)

model.compile(
    optimizer="adam",
    loss="sparse_categorical_crossentropy",
    metrics=["accuracy"],
)

history = model.fit(
    train_dataset,
    validation_data=val_dataset,
    epochs=5,
)

model.save("plant_model.h5")

print("Modèle sauvegardé : plant_model.h5")
