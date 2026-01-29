import 'package:flutter/material.dart';
import '../config/app_constants.dart';
import '../services/api_service.dart';
import '../widgets/custom_inputs.dart';
import 'history_screen.dart';

class PredictScreen extends StatefulWidget {
  const PredictScreen({super.key});
  @override
  State<PredictScreen> createState() => _PredictScreenState();
}

class _PredictScreenState extends State<PredictScreen> {
  final ApiService _apiService = ApiService();

  // --- 1. CONTROLADORES VACÍOS (Para que el usuario escriba) ---
  final _ageCtrl = TextEditingController();
  final _studyHrsCtrl = TextEditingController();
  final _attendanceCtrl = TextEditingController();
  final _sleepHrsCtrl = TextEditingController();

  // --- VARIABLES CATEGÓRICAS (Valores por defecto para Dropdowns) ---
  String selGender = 'Masculino';
  String selCourse = 'BCA';
  String selInternet = 'Sí';
  String selSleepQ = 'Promedio';
  String selMethod = 'Autónomo';
  String selFacility = 'Media';
  String selDifficulty = 'Moderado';

  double? predictionResult;
  bool isLoading = false;

  @override
  void dispose() {
    _apiService.dispose();
    _ageCtrl.dispose();
    _studyHrsCtrl.dispose();
    _attendanceCtrl.dispose();
    _sleepHrsCtrl.dispose();
    super.dispose();
  }

  // --- VALIDACIÓN DE CAMPOS VACÍOS ---
  bool _validateInputs() {
    if (_ageCtrl.text.isEmpty || 
        _studyHrsCtrl.text.isEmpty || 
        _attendanceCtrl.text.isEmpty || 
        _sleepHrsCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Por favor completa todos los campos numéricos'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        )
      );
      return false;
    }
    return true;
  }

  Future<void> _calculate() async {
    // 1. Validamos antes de enviar
    if (!_validateInputs()) return;
    if (isLoading) return;
    
    // 2. Ocultar teclado para ver mejor el resultado
    FocusScope.of(context).unfocus();

    setState(() => isLoading = true);

    try {
      final data = {
        "age": int.parse(_ageCtrl.text),
        "gender": AppConstants.genderMap[selGender],
        "course": AppConstants.courseMap[selCourse],
        "study_hours": double.parse(_studyHrsCtrl.text),
        "class_attendance": double.parse(_attendanceCtrl.text),
        "internet_access": AppConstants.internetMap[selInternet],
        "sleep_hours": double.parse(_sleepHrsCtrl.text),
        "sleep_quality": AppConstants.sleepQMap[selSleepQ],
        "study_method": AppConstants.methodMap[selMethod],
        "facility_rating": AppConstants.facilityMap[selFacility],
        "exam_difficulty": AppConstants.difficultyMap[selDifficulty]
      };

      final score = await _apiService.predictScore(data);
      setState(() => predictionResult = score);
      
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red)
        );
      }
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Predicción Escolar', style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
            child: FilledButton.tonalIcon(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())),
              icon: const Icon(Icons.history, size: 20),
              label: const Text("Historial"),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.indigo.shade50,
                foregroundColor: Colors.indigo,
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildResultCard(),
            const SizedBox(height: 25),
            
            // --- SECCIÓN 1 ---
            _buildSectionTitle('👤 Datos Personales'),
            Row(children: [
              Expanded(child: CustomNumField(
                controller: _ageCtrl, 
                label: 'Edad', 
                icon: Icons.cake_outlined // Icono agregado
              )),
              const SizedBox(width: 15),
              Expanded(child: CustomDropdown(
                label: 'Género', 
                value: selGender, 
                items: AppConstants.genderMap, 
                onChanged: (v) => setState(() => selGender = v!),
                icon: Icons.wc,
              )),
            ]),

            // --- SECCIÓN 2 ---
            const SizedBox(height: 10),
            _buildSectionTitle('📚 Información Académica'),
            CustomDropdown(
              label: 'Curso Actual', 
              value: selCourse, 
              items: AppConstants.courseMap, 
              onChanged: (v) => setState(() => selCourse = v!),
              icon: Icons.school_outlined,
            ),
            Row(children: [
              Expanded(child: CustomNumField(
                controller: _studyHrsCtrl, 
                label: 'Hrs Estudio', 
                icon: Icons.timer_outlined,
                suffix: "h" // Sufijo "h"
              )),
              const SizedBox(width: 15),
              Expanded(child: CustomNumField(
                controller: _attendanceCtrl, 
                label: 'Asistencia', 
                icon: Icons.check_circle_outline,
                suffix: "%" // Sufijo "%"
              )),
            ]),
            CustomDropdown(
              label: 'Método de Estudio', 
              value: selMethod, 
              items: AppConstants.methodMap, 
              onChanged: (v) => setState(() => selMethod = v!),
              icon: Icons.lightbulb_outline,
            ),

            // --- SECCIÓN 3 ---
            const SizedBox(height: 10),
            _buildSectionTitle('🏠 Hábitos y Entorno'),
            Row(children: [
              Expanded(child: CustomNumField(
                controller: _sleepHrsCtrl, 
                label: 'Hrs Sueño', 
                icon: Icons.bedtime_outlined,
                suffix: "h"
              )),
              const SizedBox(width: 15),
              Expanded(child: CustomDropdown(label: 'Calidad Sueño', value: selSleepQ, items: AppConstants.sleepQMap, onChanged: (v) => setState(() => selSleepQ = v!))),
            ]),
            CustomDropdown(
              label: 'Acceso Internet', 
              value: selInternet, 
              items: AppConstants.internetMap, 
              onChanged: (v) => setState(() => selInternet = v!),
              icon: Icons.wifi,
            ),
            Row(children: [
              Expanded(child: CustomDropdown(label: 'Instalaciones', value: selFacility, items: AppConstants.facilityMap, onChanged: (v) => setState(() => selFacility = v!))),
              const SizedBox(width: 15),
              Expanded(child: CustomDropdown(label: 'Dificultad Examen', value: selDifficulty, items: AppConstants.difficultyMap, onChanged: (v) => setState(() => selDifficulty = v!))),
            ]),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: isLoading ? null : _calculate,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                elevation: 5,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: isLoading
                  ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('CALCULAR PROBABILIDAD', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1)),
            ),
            const SizedBox(height: 30), // Espacio extra al final
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 5),
      child: Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
    );
  }

  Widget _buildResultCard() {
    if (predictionResult == null) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade200)),
        child: Row(
          children: [
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.indigo.shade50, shape: BoxShape.circle), child: const Icon(Icons.analytics_outlined, color: Colors.indigo)),
            const SizedBox(width: 15),
            const Expanded(child: Text("Ingresa los datos para predecir el rendimiento.", style: TextStyle(color: Colors.grey))),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF3F51B5), Color(0xFF7986CB)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.indigo.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: [
          const Text('NOTA ESTIMADA', style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text('${predictionResult?.toStringAsFixed(1)}', style: const TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
            child: const Text('Basado en IA', style: TextStyle(color: Colors.white, fontSize: 12)),
          )
        ],
      ),
    );
  }
}