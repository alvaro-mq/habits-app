import 'package:flutter/material.dart';

class AppTheme {
  // 1. Definimos la nueva paleta de colores basada en morado.
  static const Color primaryColor = Color(0xFF7B4BDB); // Morado vibrante
  static const Color accentColor = Color(0xFFFFC107); // Amarillo dorado para acentos
  static const Color backgroundColor = Color(0xFFF5F3F9); // Fondo lavanda muy claro

  static final ThemeData lightTheme = ThemeData(
    // 2. Usamos el nuevo color primario como "semilla" para generar el esquema.
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      secondary: accentColor, // Definimos el color secundario/acento
      background: backgroundColor, // Establecemos el color de fondo
    ),
    useMaterial3: true,
    fontFamily: 'Nunito', // Una fuente redondeada y amigable
    scaffoldBackgroundColor: backgroundColor, // Aseguramos que el fondo del Scaffold use nuestro color.
  );
}