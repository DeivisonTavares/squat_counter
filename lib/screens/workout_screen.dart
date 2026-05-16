import 'package:flutter/material.dart';
import '../services/squat_detector.dart';
import 'summary_screen.dart';

class WorkoutScreen extends StatefulWidget {
  final int totalSeries;
  final int repsPerSeries;

  const WorkoutScreen({
    super.key,
    required this.totalSeries,
    required this.repsPerSeries,
  });

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  late final SquatDetector _detector;

  int _currentSeries = 1;
  int _currentReps = 0;
  int _completedSeries = 0;
  late final DateTime _startTime;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _detector = SquatDetector(onRepDetected: _onRep);
    _detector.start();
  }

  @override
  void dispose() {
    _detector.stop();
    super.dispose();
  }

  void _onRep() {
    setState(() {
      _currentReps++;
    });

    if (_currentReps >= widget.repsPerSeries) {
      _completeSeries();
    }
  }

  void _completeSeries() {
    _detector.stop();

    final newCompleted = _completedSeries + 1;

    if (newCompleted >= widget.totalSeries) {
      _finish(newCompleted);
      return;
    }

    setState(() {
      _completedSeries = newCompleted;
      _currentSeries = _currentSeries + 1;
      _currentReps = 0;
    });

    _detector.start();
  }

  void _finish(int completedSeries) {
    final duration = DateTime.now().difference(_startTime).inSeconds;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => SummaryScreen(
          totalReps: completedSeries * widget.repsPerSeries,
          totalSeries: completedSeries,
          durationSeconds: duration,
        ),
      ),
    );
  }

  void _skipSeries() => _completeSeries();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final progress = _currentReps / widget.repsPerSeries;

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        title: Text('Série $_currentSeries de ${widget.totalSeries}'),
        centerTitle: true,
        backgroundColor: cs.surface,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Progresso geral das séries
            LinearProgressIndicator(
              value: (_currentSeries - 1) / widget.totalSeries,
              minHeight: 6,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            Text(
              '$_completedSeries de ${widget.totalSeries} séries completas',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const Spacer(),

            // Contador de reps
            Text(
              '$_currentReps',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 120,
                    fontWeight: FontWeight.bold,
                    color: cs.primary,
                  ),
            ),
            Text(
              'de ${widget.repsPerSeries} repetições',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 32),

            // Progresso da série atual
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 16,
                backgroundColor: cs.surfaceContainerHighest,
                color: cs.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${(progress * 100).toStringAsFixed(0)}%',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const Spacer(),

            // Instrução
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, size: 20),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Segure o celular na mão com a tela voltada para você e faça os agachamentos.',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            OutlinedButton(
              onPressed: _skipSeries,
              child: const Text('Pular série'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
