-- =======================================================
-- SCRIPT DE CREACIÓN DE BASE DE DATOS - EXAMEN IA
-- Autor: Steven
-- Sistema: PostgreSQL
-- =======================================================

-- 1. (Opcional) Creación de la Base de Datos
-- Ejecutar solo si la base de datos no existe.
-- CREATE DATABASE escuela_db;

-- 2. Estructura de la Tabla 'predicciones'
-- Se utiliza JSONB para flexibilidad en los datos de entrada del modelo.
CREATE TABLE IF NOT EXISTS predicciones (
    id SERIAL PRIMARY KEY,
    student_data JSONB NOT NULL,       -- Guarda el JSON completo (edad, horas, etc.)
    nota_predicha FLOAT NOT NULL,      -- Resultado de la inferencia de la IA
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Fecha automática del servidor
);

-- 3. Comentarios descriptivos (Buenas prácticas)
COMMENT ON TABLE predicciones IS 'Tabla que almacena el historial de inferencias realizadas por el modelo de IA.';
COMMENT ON COLUMN predicciones.student_data IS 'Datos crudos de entrada enviados desde Flutter en formato JSON.';
COMMENT ON COLUMN predicciones.nota_predicha IS 'Resultado numérico de la predicción (0-100).';

-- 4. Datos de prueba (Seed Data)
-- Insertamos un registro de prueba para verificar funcionamiento.
INSERT INTO predicciones (student_data, nota_predicha)
VALUES (
    '{"age": 20, "gender": "male", "study_hours": 5, "course": "bca"}', 
    85.5
);

-- 5. Verificación
SELECT * FROM predicciones;