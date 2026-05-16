import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sensors_plus/sensors_plus.dart';

// Máquina de estados: STANDING -> SQUATTING -> STANDING = 1 rep
enum _Phase { standing, squatting }

class SquatDetector {
  final VoidCallback onRepDetected;

  // Threshold do eixo Z do acelerômetro (smartphone na mão, tela para frente).
  // Queda abaixo de 6.5 m/s² = descida; subida acima de 8.5 m/s² = subida concluída.
  static const double _downThreshold = 6.5;
  static const double _upThreshold = 8.5;

  // Debounce: ignora eventos por 600 ms após contabilizar uma rep.
  static const Duration _debounce = Duration(milliseconds: 600);

  _Phase _phase = _Phase.standing;
  DateTime _lastRep = DateTime.fromMillisecondsSinceEpoch(0);
  StreamSubscription<AccelerometerEvent>? _sub;

  SquatDetector({required this.onRepDetected});

  void start() {
    _sub = accelerometerEventStream(samplingPeriod: SensorInterval.gameInterval)
        .listen(_onAccelerometer);
  }

  void stop() {
    _sub?.cancel();
    _sub = null;
  }

  void _onAccelerometer(AccelerometerEvent event) {
    // Usa o eixo Z: representa a direção perpendicular à tela do celular.
    // Com o celular na posição vertical (em pé), Z ≈ 9.8 (gravidade).
    // Ao agachar, o movimento para baixo reduz momentaneamente o Z percebido.
    final z = event.z;

    switch (_phase) {
      case _Phase.standing:
        if (z < _downThreshold) {
          _phase = _Phase.squatting;
        }
      case _Phase.squatting:
        if (z > _upThreshold) {
          final now = DateTime.now();
          if (now.difference(_lastRep) > _debounce) {
            _lastRep = now;
            onRepDetected();
          }
          _phase = _Phase.standing;
        }
    }
  }
}
