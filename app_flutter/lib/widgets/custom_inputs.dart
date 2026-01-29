import 'package:flutter/material.dart';

// --- WIDGET MEJORADO PARA NÚMEROS ---
class CustomNumField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData? icon; // ✨ Nuevo: Icono opcional para más estilo
  final String? suffix; // ✨ Nuevo: Para poner "hrs" o "%" al final

  const CustomNumField({
    super.key, 
    required this.controller, 
    required this.label,
    this.icon,
    this.suffix
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12), // Bordes redondeados modernos
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1), // Sombra muy sutil
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade600),
          
          // Icono principal (si se envía)
          prefixIcon: icon != null 
              ? Icon(icon, color: Colors.indigo.shade300, size: 20) 
              : null,
              
          // Texto al final (ej: "hrs")
          suffixText: suffix,
          suffixStyle: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold),
          
          border: InputBorder.none, // Quitamos el borde por defecto
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          
          // Borde solo al enfocar
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.indigo, width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none, // Invisible cuando no se usa
          ),
        ),
      ),
    );
  }
}

// --- WIDGET MEJORADO PARA DROPDOWNS ---
class CustomDropdown extends StatelessWidget {
  final String label;
  final String value;
  final Map<String, String> items;
  final Function(String?) onChanged;
  final IconData? icon; // ✨ Nuevo

  const CustomDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        isExpanded: true,
        icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.indigo),
        style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87, fontSize: 15),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade600),
          prefixIcon: icon != null 
              ? Icon(icon, color: Colors.indigo.shade300, size: 20) 
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.indigo, width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        // Personalización del menú desplegable
        dropdownColor: Colors.white,
        items: items.keys.map((k) => DropdownMenuItem(
          value: k, 
          child: Text(k),
        )).toList(),
        onChanged: onChanged,
      ),
    );
  }
}