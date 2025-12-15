import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:audioplayers/audioplayers.dart';

/// Pantalla de slash animada que se muestra al iniciar la aplicación.
/// Anima el icono con fade-in y escala, luego navega a la pantalla principal.
class SlashScreen extends StatefulWidget {
  static const String name = 'slash';

  const SlashScreen({super.key});

  @override
  State<SlashScreen> createState() => _SlashScreenState();
}

class _SlashScreenState extends State<SlashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();

    // Inicializa el reproductor de audio
    _audioPlayer = AudioPlayer();

    // Reproduce el sonido del splash (cambiar nombre si es diferente)
    _playSlashSound();

    // Configura el controlador de animación (duración: 2 segundos)
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Animación de desvanecimiento (fade-in): de 0 a 1 en los primeros 1.5 segundos
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.75, curve: Curves.easeIn),
      ),
    );

    // Animación de escala: de 0.5 a 1.0 simultáneamente con el fade
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.75, curve: Curves.easeOut),
      ),
    );

    // Inicia la animación
    _animationController.forward();

    // Navega a la pantalla principal después de 3 segundos
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        context.go('/');
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  // Función para reproducir el sonido del splash
  Future<void> _playSlashSound() async {
    try {
      debugPrint('Reproduciendo sonido del splash...');
      // Asegura volumen máximo (intento seguro; algunos dispositivos pueden ignorarlo)
      try {
        await _audioPlayer.setVolume(1.0);
      } catch (_) {}
      // Ajusta ReleaseMode por si acaso
      try {
        await _audioPlayer.setReleaseMode(ReleaseMode.stop);
      } catch (_) {}

      // Reproduce el archivo correcto dentro de assets/sonido/
      await _audioPlayer.play(AssetSource('sonido/sonido.mp3'));
      debugPrint('Se inició la reproducción del asset: assets/sonido/sonido.mp3');
    } catch (e) {
      debugPrint('Error al reproducir sonido: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/icono/slash.png',
                      width: 150,
                      height: 150,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
