import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // 👈 necesario para context.go()

class FullscreenLoader extends StatefulWidget {
  final List<Color>? palette;
  final Duration messageInterval;
  final double ringSize;
  final VoidCallback? onFinish; // ✅ se puede usar o se llama context.go('/') por defecto

  const FullscreenLoader({
    super.key,
    this.palette,
    this.messageInterval = const Duration(seconds: 8),
    this.ringSize = 140,
    this.onFinish,
  });

  @override
  State<FullscreenLoader> createState() => _FullscreenLoaderState();
}

class _FullscreenLoaderState extends State<FullscreenLoader> {
  late Stream<String> _messageStream;
  late StreamSubscription<String> _subscription;
  String _currentMessage = 'Inicializando...';

  @override
  void initState() {
    super.initState();
    _messageStream = _getLoadingMessages();
    _subscription = _messageStream.listen((msg) {
      setState(() => _currentMessage = msg);
    }, onDone: () {
      // 🔹 Cuando terminan todos los mensajes
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        if (widget.onFinish != null) {
          widget.onFinish!();
        } else {
          context.go('/'); // 👈 redirige automáticamente al home
        }
      });
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  List<Color> get _effectivePalette {
    return widget.palette ??
        const [
          Color.fromARGB(255, 31, 27, 154),
          Color.fromARGB(255, 27, 194, 216),
          Color.fromARGB(255, 117, 116, 115),
        ];
  }

  Stream<String> _getLoadingMessages() async* {
    final messages = <String>[
      'Estableciendo elementos de comunicación',
      'Conectando a la API de TheMovieDB',
      'Obteniendo las películas que actualmente se proyectan',
      'Obteniendo los próximos estrenos',
      'Obteniendo las películas mejor valoradas',
      'Obteniendo las mejores películas mexicanas',
      'Todo listo............ comencemos',
    ];

    for (final msg in messages) {
      yield msg;
      await Future.delayed(widget.messageInterval);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = _effectivePalette;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.0,
          colors: [
            palette.first.withOpacity(0.18),
            Colors.black,
          ],
          stops: const [0.0, 1.0],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: widget.ringSize,
              height: widget.ringSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: -math.pi / 2,
                    child: ShaderMask(
                      shaderCallback: (rect) {
                        return SweepGradient(
                          startAngle: 0.0,
                          endAngle: math.pi * 2,
                          colors: palette,
                          stops: List.generate(
                            palette.length,
                            (i) => i / (palette.length - 1),
                          ),
                        ).createShader(rect);
                      },
                      blendMode: BlendMode.srcATop,
                      child: SizedBox(
                        width: widget.ringSize,
                        height: widget.ringSize,
                        child: CircularProgressIndicator(
                          strokeWidth: 10,
                          value: null,
                          backgroundColor: Colors.white.withOpacity(0.08),
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: widget.ringSize * 0.62,
                    height: widget.ringSize * 0.62,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.45),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Cargando...',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.95),
                            fontSize: widget.ringSize * 0.11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: widget.ringSize * 0.28,
                          height: 4,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: palette),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                _currentMessage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
