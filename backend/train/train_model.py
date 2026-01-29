import pandas as pd
import json
import os
from pathlib import Path
import joblib
from sklearn.linear_model import LinearRegression
from sklearn.preprocessing import LabelEncoder

def entrenar_modelo_sklearn():
    print("--- INICIANDO ENTRENAMIENTO SCIKIT-LEARN ---")

    # --- PASO 0: CONFIGURACIÓN DE CARPETAS ---
    # Usamos la lógica robusta de Pathlib que ya corregimos
    current_dir = Path(__file__).resolve().parent
    backend_root = current_dir.parent  # Subimos de 'train' a 'backend'
    
    # Rutas definitivas
    output_folder = backend_root / 'models'
    archivo_csv = backend_root / 'data' / 'Exam_Score_Prediction.csv'

    # Creamos la carpeta 'models' si no existe
    if not output_folder.exists():
        output_folder.mkdir(parents=True, exist_ok=True)
        print(f"📂 Carpeta creada: {output_folder}")
    else:
        print(f"📂 Carpeta verificada: {output_folder}")

    # --- PASO 1: CARGA DE DATOS ---
    if not archivo_csv.exists():
        print(f"❌ Error: No se encontró el archivo '{archivo_csv}'")
        return

    df = pd.read_csv(archivo_csv)
    print("✅ CSV cargado correctamente.")

    # --- PASO 2: LIMPIEZA DE DATOS ---
    if 'student_id' in df.columns:
        df = df.drop(columns=['student_id'])
    
    # --- PASO 3: PREPROCESAMIENTO (Codificación) ---
    categorical_cols = [
        'gender', 'course', 'internet_access', 'sleep_quality', 
        'study_method', 'facility_rating', 'exam_difficulty'
    ]

    # Diccionarios para exportar
    encoders_map_json = {}  # Para guardar en JSON (texto plano)
    encoders_obj = {}       # Para guardar en PKL (objetos Python)

    print("🔄 Codificando variables categóricas...")
    for col in categorical_cols:
        le = LabelEncoder()
        df[col] = le.fit_transform(df[col])
        
        # Guardamos el objeto para el backend
        encoders_obj[col] = le
        
        # Guardamos el diccionario legible para ver qué número es cada texto
        # Ejemplo: {'male': 1, 'female': 0}
        mapping = {label: int(idx) for idx, label in enumerate(le.classes_)}
        encoders_map_json[col] = mapping

    # Definir X (Entradas) e y (Salida)
    X = df.drop(columns=['exam_score'])
    y = df['exam_score']

    # --- PASO 4: ENTRENAMIENTO DEL MODELO ---
    print("🧠 Entrenando Regresión Lineal...")
    model = LinearRegression()
    model.fit(X, y)

    # --- PASO 5: EXPORTACIÓN DE ARTEFACTOS ---
    
    # 1. Exportar JSON de Mappings (Súper útil para configurar el Frontend)
    json_path = output_folder / 'mappings.json'
    with open(json_path, 'w', encoding='utf-8') as f:
        json.dump(encoders_map_json, f, indent=4, ensure_ascii=False)
    print(f"✅ Mappings exportados a: {json_path}")

    # 2. Exportar Objetos .pkl para el Backend
    model_path = output_folder / 'modelo_final.pkl'
    encoders_path = output_folder / 'codificadores.pkl'

    joblib.dump(model, model_path)
    joblib.dump(encoders_obj, encoders_path)

    print(f"✅ Modelo PKL guardado en: {model_path}")
    print(f"✅ Encoders PKL guardados en: {encoders_path}")
    
    print("\n--- RESUMEN DE VARIABLES USADAS ---")
    print(X.columns.tolist())
    print("\n--- PROCESO TERMINADO ---")

if __name__ == "__main__":
    entrenar_modelo_sklearn()