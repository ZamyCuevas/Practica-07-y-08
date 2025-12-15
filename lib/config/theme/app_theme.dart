import 'package:flutter/material.dart';

// Esta clase se encarga del tema visual de la app.
// Aquí definimos los colores, estilos y en general cómo se va a ver todo.
// Es como el “look & feel” de la aplicación, para que todo se vea bonito y consistente.

class AppTheme {
  // Esta función crea y devuelve el tema completo que usará la app.
  // Se activa Material Design 3 (la versión más nueva del estilo de Android)
  // y se usa un color base (en este caso azul) para generar toda la paleta.
  // Así toda la app mantiene el mismo estilo visual.
  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: const Color(0xFF2862F5),
  );
}
