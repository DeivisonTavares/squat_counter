import 'package:flutter/material.dart';
import 'config_screen.dart';

class SummaryScreen extends StatelessWidget {
  final int totalReps;
  final int totalSeries;
  final int durationSeconds;

  const SummaryScreen({
    super.key,
    required this.totalReps,
    required this.totalSeries,
    required this.durationSeconds,
  });

  String get _formattedDuration {
    final m = durationSeconds ~/ 60;
    final s = durationSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(Icons.emoji_events, size: 80, color: cs.primary),
              const SizedBox(height: 16),
              Text(
                'Treino concluído!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 40),
              _StatCard(
                icon: Icons.repeat,
                label: 'Repetições totais',
                value: '$totalReps',
              ),
              const SizedBox(height: 16),
              _StatCard(
                icon: Icons.layers,
                label: 'Séries completadas',
                value: '$totalSeries',
              ),
              const SizedBox(height: 16),
              _StatCard(
                icon: Icons.timer,
                label: 'Duração',
                value: _formattedDuration,
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const ConfigScreen()),
                  (_) => false,
                ),
                icon: const Icon(Icons.refresh),
                label: const Text('Novo treino'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32, color: cs.primary),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodyMedium),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
