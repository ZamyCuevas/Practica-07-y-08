import 'package:cinemapedia_220296_/config/router/app_router.dart';
import 'package:cinemapedia_220296_/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Esta es la función principal de la app, o sea, donde todo comienza.
// Aquí se preparan las configuraciones iniciales antes de mostrar la interfaz:
// se cargan las variables de entorno, se configura Riverpod y se arranca la aplicación.

Future<void> main() async {
  // Primero cargamos las variables de entorno desde el archivo .env.
  // Ahí guardamos cosas importantes como las API keys o configuraciones privadas.
  await dotenv.load(fileName: '.env');

  // Luego iniciamos la app dentro de un ProviderScope.
  // Esto es necesario para poder usar Riverpod en toda la aplicación.
  runApp(const ProviderScope(child: MainApp()));
}

// Este es el widget principal (el “corazón” de la app).
// Aquí se define el tema visual y la configuración de rutas de navegación.
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // Configuración de las rutas con GoRouter.
      // GoRouter es quien se encarga de manejar toda la navegación entre pantallas.
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false, // Oculta la etiqueta de “debug”
      theme: AppTheme().getTheme(), // Aplica el tema general de la app.
    );
  }
}
