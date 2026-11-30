import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:lebendiger_spielleiter/domain/models.dart';
import 'package:lebendiger_spielleiter/domain/srd_death_save_outcome_rules.dart';

HeroCharacter fallen({
  int successes = 0,
  int failures = 0,
  String className = 'Kämpfer',
  int level = 1,
}) => HeroCharacter(
  id: 'preview-death',
  name: 'Testheld',
  className: className,
  level: level,
  hitPoints: 0,
  maxHitPoints: 20,
  deathSuccesses: successes,
  deathFailures: failures,
  conditions: const ['bewusstlos', 'liegend'],
);

void main() {
  test('ordinary death save: ten successes and ten failures', () {
    final hero = fallen();
    final result = SrdDeathSaveOutcomeRules.preview(hero);
    expect(result.successfulRolls, 11); // 10..20
    expect(result.failedRolls, 9); // 1..9
    expect(result.stabilizingRolls, 0);
    expect(result.fatalRolls, 0);
    expect(result.regainingHitPointsRolls, 1);
    expect(result.revivalProbability, 0.05);
    expect(hero.deathSuccesses, 0);
    expect(hero.deathFailures, 0);
  });

  test('third success stabilizes; natural 20 restores one hit point', () {
    final result = SrdDeathSaveOutcomeRules.preview(fallen(successes: 2));
    expect(result.stabilizingRolls, 10); // 10..19
    expect(result.regainingHitPointsRolls, 1);
  });

  test('two failures make natural 1 and other failures fatal', () {
    final result = SrdDeathSaveOutcomeRules.preview(fallen(failures: 2));
    expect(result.fatalRolls, 9);
    expect(result.deathProbability, 0.45);
  });

  test('one failure makes natural 1 immediately fatal', () {
    final result = SrdDeathSaveOutcomeRules.preview(fallen(failures: 1));
    expect(result.fatalRolls, 1);
  });

  test('class bonus affects ordinary successes, not natural 1', () {
    final result = SrdDeathSaveOutcomeRules.preview(
      fallen(className: 'Mönch', level: 14),
    );
    expect(result.successfulRolls, 16); // 5..20
    expect(result.failedRolls, 4);
  });

  test('ineligible characters are rejected by canonical resolver', () {
    expect(
      () => SrdDeathSaveOutcomeRules.preview(fallen().copyWith(hitPoints: 1)),
      throwsStateError,
    );
    expect(
      () => SrdDeathSaveOutcomeRules.preview(fallen(failures: 3)),
      throwsStateError,
    );
  });

  test('confirmed advantage enumerates every pair of d20s exactly', () {
    final result = SrdDeathSaveOutcomeRules.preview(
      fallen(),
      advantage: true,
      rollCircumstancesConfirmed: true,
    );
    expect(result.possibleOutcomes, 400);
    expect(result.successfulRolls, 319); // max(d20, d20) >= 10
    expect(result.failedRolls, 81);
    expect(result.regainingHitPointsRolls, 39); // at least one natural 20
    expect(result.successProbability, 319 / 400);
    expect(result.revivalProbability, 39 / 400);
    expect(result.stabilizingRolls, 0);
    expect(result.fatalRolls, 0);
  });

  test('confirmed disadvantage selects the lower natural d20', () {
    final result = SrdDeathSaveOutcomeRules.preview(
      fallen(),
      disadvantage: true,
      rollCircumstancesConfirmed: true,
    );
    expect(result.possibleOutcomes, 400);
    expect(result.successfulRolls, 121); // min(d20, d20) >= 10
    expect(result.failedRolls, 279);
    expect(result.regainingHitPointsRolls, 1); // double natural 20
    expect(result.successProbability, 121 / 400);
    expect(result.revivalProbability, 1 / 400);
  });

  test('confirmed opposing circumstances cancel without extra die', () {
    final result = SrdDeathSaveOutcomeRules.preview(
      fallen(),
      advantage: true,
      disadvantage: true,
      rollCircumstancesConfirmed: true,
    );
    expect(result.possibleOutcomes, 20);
    expect(result.successfulRolls, 11);
    expect(result.failedRolls, 9);
    expect(result.regainingHitPointsRolls, 1);
  });

  test('advantage and disadvantage affect stabilization separately from revival', () {
    final withAdvantage = SrdDeathSaveOutcomeRules.preview(
      fallen(successes: 2),
      advantage: true,
      rollCircumstancesConfirmed: true,
    );
    final withDisadvantage = SrdDeathSaveOutcomeRules.preview(
      fallen(successes: 2),
      disadvantage: true,
      rollCircumstancesConfirmed: true,
    );
    expect(withAdvantage.stabilizingRolls, 280); // selected 10 through 19
    expect(withAdvantage.regainingHitPointsRolls, 39);
    expect(withDisadvantage.stabilizingRolls, 120);
    expect(withDisadvantage.regainingHitPointsRolls, 1);
  });

  test('natural 1 causes two failures even when advantage changes its odds', () {
    final withAdvantage = SrdDeathSaveOutcomeRules.preview(
      fallen(failures: 1),
      advantage: true,
      rollCircumstancesConfirmed: true,
    );
    final withDisadvantage = SrdDeathSaveOutcomeRules.preview(
      fallen(failures: 1),
      disadvantage: true,
      rollCircumstancesConfirmed: true,
    );
    expect(withAdvantage.fatalRolls, 1);
    expect(withDisadvantage.fatalRolls, 39);

    final twoFailuresAdvantage = SrdDeathSaveOutcomeRules.preview(
      fallen(failures: 2),
      advantage: true,
      rollCircumstancesConfirmed: true,
    );
    final twoFailuresDisadvantage = SrdDeathSaveOutcomeRules.preview(
      fallen(failures: 2),
      disadvantage: true,
      rollCircumstancesConfirmed: true,
    );
    expect(twoFailuresAdvantage.fatalRolls, 81);
    expect(twoFailuresDisadvantage.fatalRolls, 279);
  });

  test('monk proficiency applies once before advantage selection', () {
    final withAdvantage = SrdDeathSaveOutcomeRules.preview(
      fallen(className: 'Mönch', level: 14),
      advantage: true,
      rollCircumstancesConfirmed: true,
    );
    final withDisadvantage = SrdDeathSaveOutcomeRules.preview(
      fallen(className: 'Mönch', level: 14),
      disadvantage: true,
      rollCircumstancesConfirmed: true,
    );
    expect(withAdvantage.successfulRolls, 384); // max >= 5
    expect(withDisadvantage.successfulRolls, 256); // min >= 5
    expect(withAdvantage.regainingHitPointsRolls, 39);
    expect(withDisadvantage.regainingHitPointsRolls, 1);
  });

  test('unconfirmed roll circumstances are rejected without state changes', () {
    final hero = fallen(successes: 1, failures: 1);
    final before = jsonEncode(hero.toJson());
    for (final circumstances in <(bool, bool)>[
      (true, false),
      (false, true),
      (true, true),
    ]) {
      expect(
        () => SrdDeathSaveOutcomeRules.preview(
          hero,
          advantage: circumstances.$1,
          disadvantage: circumstances.$2,
        ),
        throwsFormatException,
      );
    }
    expect(
      () => SrdDeathSaveOutcomeRules.preview(
        hero.copyWith(hitPoints: 1),
        advantage: true,
        rollCircumstancesConfirmed: true,
      ),
      throwsStateError,
    );
    expect(jsonEncode(hero.toJson()), before);
  });

  test('repeated previews never alter saves, conditions or stored hero JSON', () {
    final hero = fallen(successes: 2, failures: 1);
    final before = jsonEncode(hero.toJson());
    final first = SrdDeathSaveOutcomeRules.preview(
      hero,
      advantage: true,
      rollCircumstancesConfirmed: true,
    );
    final second = SrdDeathSaveOutcomeRules.preview(
      hero,
      advantage: true,
      rollCircumstancesConfirmed: true,
    );
    expect(first.successfulRolls, second.successfulRolls);
    expect(first.stabilizingRolls, second.stabilizingRolls);
    expect(first.regainingHitPointsRolls, second.regainingHitPointsRolls);
    expect(jsonEncode(hero.toJson()), before);
    expect(hero.deathSuccesses, 2);
    expect(hero.deathFailures, 1);
  });

}
