class AppConstants {
  // ⚠️ CAMBIA ESTO CADA VEZ QUE REINICIES NGROK
  static const String serverUrl = 'https://shawanda-lacklustre-adrian.ngrok-free.dev';

  // --- LAS 7 VARIABLES CATEGÓRICAS (Mapas) ---
  static const Map<String, String> genderMap = {'Masculino': 'male', 'Femenino': 'female', 'Otro': 'other'};
  
  static const Map<String, String> courseMap = {
    'Diploma': 'diploma', 'BCA': 'bca', 'B.Sc': 'b.sc', 
    'B.Tech': 'b.tech', 'BBA': 'bba', 'BA': 'ba', 'B.Com': 'b.com'
  };
  
  static const Map<String, String> internetMap = {'Sí': 'yes', 'No': 'no'};
  
  static const Map<String, String> sleepQMap = {'Pobre': 'poor', 'Promedio': 'average', 'Buena': 'good'};
  
  static const Map<String, String> methodMap = {
    'Clases': 'coaching', 'Videos Online': 'online videos', 
    'Mixto': 'mixed', 'Autónomo': 'self-study', 'Grupal': 'group study'
  };
  
  static const Map<String, String> facilityMap = {'Baja': 'low', 'Media': 'medium', 'Alta': 'high'};
  
  static const Map<String, String> difficultyMap = {'Difícil': 'hard', 'Moderado': 'moderate', 'Fácil': 'easy'};
}