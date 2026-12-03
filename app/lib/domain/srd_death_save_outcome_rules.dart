import 'death_saving_throw_rules.dart';
import 'models.dart';

/// Exhaustive, read-only outcomes of the next ordinary death saving throw.
/// Reroll features and situational advantage are not assumed.
class SrdDeathSaveOutcomePreview {
  const SrdDeathSaveOutcomePreview({
    required this.successfulRolls,
    required this.failedRolls,
    required this.stabilizingRolls,
    required this.fatalRolls,
    required this.regainingHitPointsRolls,
    this.possibleOutcomes = totalRolls,
  });

  final int successfulRolls;
  final int failedRolls;
  final int stabilizingRolls;
  final int fatalRolls;
  final int regainingHitPointsRolls;

  /// Twenty equally likely outcomes normally, or 400 with two d20s.
  /// The historical [totalRolls] constant remains the ordinary d20 size.
  final int possibleOutcomes;

  static const int totalRolls = 20;
  double get successProbability => successfulRolls / possibleOutcomes;
  double get deathProbability => fatalRolls / possibleOutcomes;
  double get stabilizationProbability => stabilizingRolls / possibleOutcomes;
  double get revivalProbability => regainingHitPointsRolls / possibleOutcomes;
}

/// Reuses the canonical death-save resolver for all twenty natural d20s,
/// including class bonuses, exhaustion, natural 1 and natural 20.
/// No roll is made, no resource spent and the hero is never modified.
class SrdDeathSaveOutcomeRules {
  const SrdDeathSaveOutcomeRules._();

  /// Advantage and Disadvantage must be confirmed independently. If both
  /// apply, they cancel and the normal twenty outcomes are evaluated.
  /// This previews only the first roll, never optional class rerolls.
  static SrdDeathSaveOutcomePreview preview(
    HeroCharacter hero, {
    bool advantage = false,
    bool disadvantage = false,
    bool rollCircumstancesConfirmed = false,
  }) {
    if ((advantage || disadvantage) && !rollCircumstancesConfirmed) {
      throw const FormatException(
        'Vorteil und Nachteil für den Todesrettungswurf sind nicht bestätigt.',
      );
    }

    var successes = 0;
    var failures = 0;
    var stabilized = 0;
    var fatal = 0;
    var regained = 0;
    final twoDice = advantage != disadvantage;

    for (var first = 1; first <= 20; first++) {
      for (var second = 1; second <= (twoDice ? 20 : 1); second++) {
        var natural = first;
        if (twoDice) {
          if (advantage && second > natural) natural = second;
          if (disadvantage && second < natural) natural = second;
        }
        // Resolve through the existing authoritative death-save mechanism.
        // Natural 1 and 20 always refer to the selected die, not the sum.
        final result = DeathSavingThrowRules.resolve(
          hero: hero,
          natural: natural,
        );
        if (result.passed) {
          successes++;
        } else {
          failures++;
        }
        if (result.hero.conditions.contains('stabil') &&
            !hero.conditions.contains('stabil')) {
          stabilized++;
        }
        if (result.hero.isDead) fatal++;
        if (result.hero.hitPoints != null &&
            hero.hitPoints != null &&
            result.hero.hitPoints! > hero.hitPoints!) {
          regained++;
        }
      }
    }

    return SrdDeathSaveOutcomePreview(
      successfulRolls: successes,
      failedRolls: failures,
      stabilizingRolls: stabilized,
      fatalRolls: fatal,
      regainingHitPointsRolls: regained,
      possibleOutcomes: twoDice ? 400 : 20,
    );
  }
}
