import 'package:flutter/material.dart';

import '../domain/models.dart';
import 'ability_assignment_dialog.dart' show abilityLabels;
import 'fantasy_ui.dart';

/// Historical, confirmed starting values. The current ability scores and all
/// rule calculations remain owned by the hero and the domain layer.
class StartingAbilityOriginPanel extends StatelessWidget {
  const StartingAbilityOriginPanel({super.key, required this.hero});

  final HeroCharacter hero;

  @override
  Widget build(BuildContext context) {
    final origin = hero.startingAbilityOrigin;
    if (origin == null) return const SizedBox.shrink();

    final startingScores = origin.startingScores;
    final rolledScores = origin.rolledScores;
    final methodLabel = switch (origin.method) {
      'standardArray' => 'Standardsatz',
      'pointBuy' => 'Punktekauf (27 Punkte)',
      'randomRoll' => 'Gewürfelt (4W6)',
      _ => 'Gespeicherte Attributmethode',
    };

    return ExpansionTile(
      key: ValueKey('starting-ability-origin-${hero.id}'),
      title: const Text(
        'Startwerte der Attribute',
        style: TextStyle(
          color: FantasyPalette.gold,
          fontFamily: 'serif',
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        methodLabel,
        style: const TextStyle(color: FantasyPalette.muted),
      ),
      childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      expandedAlignment: Alignment.centerLeft,
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Gespeicherte Werte bei der Erstellung. Aktuelle Attribute können '
          'inzwischen abweichen.',
          style: TextStyle(color: FantasyPalette.muted),
        ),
        const SizedBox(height: 10),
        Text('Hintergrund: ${origin.background}'),
        const SizedBox(height: 8),
        for (final ability in abilityNames)
          _StartingScoreComparison(
            ability: ability,
            base: origin.baseScores[ability]!,
            backgroundIncrease: origin.increases[ability] ?? 0,
            starting: startingScores[ability]!,
            current: hero.abilities[ability],
          ),
        if (origin.diceRolls.isNotEmpty) ...[
          const Divider(),
          const Text(
            'Gespeicherte Würfelwürfe',
            style: TextStyle(
              color: FantasyPalette.gold,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Je Wurf zählt die Summe der drei höchsten W6.',
            style: TextStyle(color: FantasyPalette.muted),
          ),
          for (var index = 0; index < origin.diceRolls.length; index++)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '${index + 1}. Wurf: ${origin.diceRolls[index].join(' · ')} '
                '→ ${rolledScores[index]}',
                key: ValueKey('starting-ability-origin-roll-$index'),
              ),
            ),
        ],
      ],
    );
  }
}

    
/// Read-only contrast of the recorded starting score and today's hero score.
/// It does not infer the cause of a change or modify either value.
class _StartingScoreComparison extends StatelessWidget {
  const _StartingScoreComparison({
    required this.ability,
    required this.base,
    required this.backgroundIncrease,
    required this.starting,
    required this.current,
  });

  final String ability;
  final int base;
  final int backgroundIncrease;
  final int starting;
  final int? current;

  String get _comparison {
    final value = current;
    if (value == null) return 'Aktuell: nicht bestätigt.';
    if (value < 1 || value > 30) {
      return 'Aktuell: ungültiger Wert (kein Vergleich).';
    }
    final difference = value - starting;
    if (difference == 0) return 'Aktuell: $value (unverändert).';
    final signed = difference > 0 ? '+$difference' : '$difference';
    return 'Aktuell: $value (Abweichung zum Start: $signed).';
  }

  @override
  Widget build(BuildContext context) {
    final startLabel =
        '${abilityLabels[ability]}: Basis $base '
        '+ Hintergrund $backgroundIncrease '
        '= Startwert $starting.';
    final currentLabel = _comparison;
    return Semantics(
      container: true,
      label: '$startLabel $currentLabel',
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                startLabel,
                key: ValueKey('starting-ability-origin-score-$ability'),
              ),
              const SizedBox(height: 3),
              Text(
                currentLabel,
                key: ValueKey('starting-ability-origin-current-$ability'),
                style: const TextStyle(
                  color: FantasyPalette.muted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
