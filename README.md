# 🎓 Sistema de Predicción de Rendimiento Escolar con IA

![Flutter](https://img.shields.io/badge/Flutter-3.10-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.9-3776AB?style=for-the-badge&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)

Este proyecto es una solución **Full Stack** desarrollada como Examen de Inteligencia Artificial. El sistema predice la nota final de un estudiante basándose en variables demográficas, académicas y de hábitos personales utilizando un modelo de Regresión Lineal.

La arquitectura implementa un patrón **Cliente-Servidor** desacoplado:
1.  **Frontend:** App móvil en Flutter (Android).
2.  **Backend:** API REST en Flask (Python).
3.  **Base de Datos:** PostgreSQL contenerizado en Docker.

---

## 🚀 Características Principales

* **Predicción en Tiempo Real:** Inferencia inmediata basada en 11 variables de entrada.
* **Historial Persistente:** Almacenamiento automático de cada predicción en base de datos.
* **Interfaz Moderna:** Diseño tipo Dashboard con validaciones y feedback visual.
* **Arquitectura Escalable:** Separación de lógica de entrenamiento (MLOps) y lógica de servicio (API).

---

## 📂 Estructura del Proyecto

El repositorio está organizado siguiendo buenas prácticas de ingeniería de software:

```text
/
├── app_flutter/           # 📱 Código Fuente de la App Móvil
│   ├── lib/
│   │   ├── config/        # Constantes y Configuración (URL Backend)
│   │   ├── screens/       # Pantallas (Predicción e Historial)
│   │   ├── services/      # Lógica de conexión HTTP
│   │   └── widgets/       # Componentes UI reutilizables
│   └── pubspec.yaml       # Dependencias de Flutter
│
├── backend/               # 🧠 Lógica del Servidor e IA
│   ├── data/              # Dataset original (.csv)
│   ├── models/            # Archivos binarios generados (.pkl)
│   ├── train/             # Script de entrenamiento (train_model.py)
│   ├── backend_server.py  # Servidor Flask (API)
│   └── requirements.txt   # Dependencias de Python
│
├── database/              # 🗄️ Documentación de BD
│   └── schema.sql         # Script SQL de creación de tablas
│
├── docker-compose.yml     # 🐳 Orquestación de infraestructura
└── README.md              # Documentación del proyecto


🛠️ Requisitos Previos
Asegúrate de tener instalado en tu equipo:

Docker Desktop (Debe estar corriendo).

Python 3.9+.

Flutter SDK.

Ngrok (Para exponer el servidor local).

⚙️ Guía de Instalación y Ejecución
Sigue estos pasos estrictamente para desplegar el sistema completo.

Paso 1: Infraestructura (Base de Datos)
Levantamos PostgreSQL usando Docker Compose.
# En la raíz del proyecto
docker-compose up -d

Verificación: Ejecuta docker ps. Debe existir un contenedor llamado escuela_postgres en el puerto 5435.

Credenciales: User: admin | Pass: admin | DB: escuela_db.


Paso 2: Backend y Entrenamiento IA
Debemos entrenar el modelo localmente para generar los archivos .pkl (no incluidos en el repo por seguridad).

cd backend

# 1. Crear y activar entorno virtual (Recomendado)
python -m venv venv
# Windows: venv\Scripts\activate
# Linux/Mac: source venv/bin/activate

# 2. Instalar librerías
pip install -r requirements.txt

# 3. ⚠️ ENTRENAR LA IA (Vital: genera modelo_final.pkl)
python train/train_model.py

# 4. Iniciar el Servidor
python backend_server.py

Debe aparecer: 🚀 Servidor escuchando en http://0.0.0.0:5000

Paso 3: Exponer Servidor (Ngrok)
En una nueva terminal, exponemos el puerto 5000 a internet.

ngrok http 5000

Copia la URL HTTPS generada (Ejemplo: https://a1b2-c3d4.ngrok-free.app).

Paso 4: Configurar y Ejecutar App Móvil
Abre el archivo app_flutter/lib/config/app_constants.dart.

Actualiza la variable serverUrl con tu URL de Ngrok del Paso 3.

static const String serverUrl = '[https://TU-URL-DE-NGROK.ngrok-free.app](https://TU-URL-DE-NGROK.ngrok-free.app)';

Ejecuta la aplicación en tu dispositivo conectado:

cd app_flutter
flutter pub get
flutter run

🗄️ Base de Datos (PostgreSQL)
El sistema crea automáticamente la tabla necesaria al iniciar el backend. Sin embargo, para referencia o creación manual, la estructura es:

Archivo: database/schema.sql

CREATE TABLE IF NOT EXISTS predicciones (
    id SERIAL PRIMARY KEY,
    student_data JSONB NOT NULL,       -- Datos de entrada (JSON Completo)
    nota_predicha FLOAT NOT NULL,      -- Resultado de la IA
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Fecha de registro
);

Puedes conectarte y visualizar los datos usando pgAdmin 4:

Host: localhost

Port: 5435

Maintenance DB: escuela_db

📡 Documentación de API
El backend expone los siguientes endpoints REST:

1. Realizar Predicción
URL: /predict

Método: POST

Body (JSON):
{
  "age": 20,
  "gender": "male",
  "study_hours": 5.0,
  "course": "bca",
  ... (resto de variables)
}
Respuesta: {"score": 85.5}

2. Obtener Historial
URL: /history

Método: GET

Respuesta: Lista de los últimos 10 registros con fecha formateada.

👨‍💻 Autor
Steven Examen de Inteligencia Artificial

