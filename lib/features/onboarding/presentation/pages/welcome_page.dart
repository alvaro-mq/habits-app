import 'package:flutter/material.dart';
import 'package:habits_app/core/config/theme/app_theme.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Sección superior: Título de la app
              Text(
                'HabitQuest', // Nombre gamificado para tu app
                style: textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              // Sección central: Mascota/Imagen
              Expanded(
                child: Center(
                  child: Image.asset(
                    'assets/images/habit_mascot.png',
                    // Asegúrate de tener una imagen en esta ruta.
                    // Puedes descargar un ícono amigable de flaticon.com o similar.
                    height: 250,
                    errorBuilder: (context, error, stackTrace) {
                      // Placeholder en caso de que la imagen no cargue
                      return const Icon(
                        Icons.emoji_events_rounded,
                        size: 150,
                        color: AppTheme.primaryColor,
                      );
                    },
                  ),
                ),
              ),

              // Sección inferior: Botones de acción
              Column(
                children: [
                  _WelcomeButton(
                    text: 'EMPEZAR AHORA',
                    onPressed: () {
                      // TODO: Navegar a la pantalla de registro
                      print('Botón de Registro presionado');
                    },
                    isPrimary: true,
                  ),
                  const SizedBox(height: 16),
                  _WelcomeButton(
                    text: 'YA TENGO UNA CUENTA',
                    onPressed: () {
                      // TODO: Navegar a la pantalla de login
                      print('Botón de Login presionado');
                    },
                    isPrimary: false,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget interno para los botones personalizados
class _WelcomeButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;

  const _WelcomeButton({
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        backgroundColor: isPrimary ? AppTheme.primaryColor : Colors.white,
        foregroundColor: isPrimary ? Colors.white : AppTheme.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isPrimary
              ? BorderSide.none
              : const BorderSide(color: AppTheme.primaryColor, width: 2),
        ),
        elevation: isPrimary ? 4 : 0,
        shadowColor: isPrimary ? AppTheme.primaryColor.withOpacity(0.4) : Colors.transparent,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}