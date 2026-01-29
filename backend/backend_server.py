import os
import json
import joblib
import pandas as pd
import psycopg2
from flask import Flask, request, jsonify
from flask_cors import CORS
from psycopg2.extras import RealDictCursor
from datetime import datetime

app = Flask(__name__)
CORS(app, resources={r"/*": {"origins": "*"}}) 

# --- RUTAS ---
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
MODEL_PATH = os.path.join(BASE_DIR, 'models', 'modelo_final.pkl')
ENCODER_PATH = os.path.join(BASE_DIR, 'models', 'codificadores.pkl')

model = None
encoders = None

# --- CONFIG DB ---
db_config = {
    "host": "localhost",
    "port": 5435,
    "database": "escuela_db",
    "user": "admin",
    "password": "admin"
}

def load_artifacts():
    global model, encoders
    if os.path.exists(MODEL_PATH):
        model = joblib.load(MODEL_PATH)
        encoders = joblib.load(ENCODER_PATH)
        print("✅ Modelos cargados.")
    else:
        print("⚠️ Modelos no encontrados. Ejecuta train_model.py")

def init_db():
    try:
        conn = psycopg2.connect(**db_config)
        cur = conn.cursor()
        # LA CLAVE ESTÁ AQUÍ: DEFAULT CURRENT_TIMESTAMP
        cur.execute("""
            CREATE TABLE IF NOT EXISTS predicciones (
                id SERIAL PRIMARY KEY,
                student_data JSONB,
                nota_predicha FLOAT,
                fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
        """)
        conn.commit()
        conn.close()
        print("✅ Base de datos conectada.")
    except Exception as e:
        print(f"❌ Error DB: {e}")

REQUIRED_COLS = [
    'age', 'gender', 'course', 'study_hours', 'class_attendance', 
    'internet_access', 'sleep_hours', 'sleep_quality', 
    'study_method', 'facility_rating', 'exam_difficulty'
]

@app.route('/predict', methods=['POST'])
def predict():
    if not model: return jsonify({"error": "Modelo no cargado"}), 500
    data = request.json
    
    try:
        input_df = pd.DataFrame([data])
        for col, le in encoders.items():
            if col in input_df:
                input_df[col] = le.transform(input_df[col])
        
        input_df = input_df[REQUIRED_COLS]
        
        pred = float(model.predict(input_df)[0])
        pred = max(0, min(100, pred))

        conn = psycopg2.connect(**db_config)
        cur = conn.cursor()
        # No enviamos fecha aquí, Postgres la pone sola
        cur.execute(
            "INSERT INTO predicciones (student_data, nota_predicha) VALUES (%s, %s)",
            (json.dumps(data), pred)
        )
        conn.commit()
        conn.close()

        return jsonify({"score": round(pred, 2)})
    except Exception as e:
        print(f"Error: {e}")
        return jsonify({"error": str(e)}), 400

@app.route('/history', methods=['GET'])
def history():
    try:
        conn = psycopg2.connect(**db_config, cursor_factory=RealDictCursor)
        cur = conn.cursor()
        cur.execute("SELECT * FROM predicciones ORDER BY fecha DESC LIMIT 10")
        rows = cur.fetchall()
        conn.close()

        # Convertimos la fecha a String para que Flutter la entienda
        for row in rows:
            if row.get('fecha'):
                row['fecha'] = row['fecha'].strftime("%Y-%m-%d %H:%M:%S")

        return jsonify(rows)
    except Exception as e:
        print(e)
        return jsonify([])

if __name__ == "__main__":
    load_artifacts()
    init_db()
    app.run(host='0.0.0.0', port=5000)