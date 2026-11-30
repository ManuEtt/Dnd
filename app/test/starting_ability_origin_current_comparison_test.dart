import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lebendiger_spielleiter/domain/models.dart';
import 'package:lebendiger_spielleiter/domain/starting_ability_origin.dart';
import 'package:lebendiger_spielleiter/ui/starting_ability_origin_panel.dart';

StartingAbilityOrigin _origin() => StartingAbilityOrigin.confirmed(
  method: 'standardArray',
  baseScores: const {
    'strength': 15,
    'dexterity': 14,
    'constitution': 13,
    'intelligence': 12,
    'wisdom': 10,
    'charisma': 8,
  },
  background: 'Soldat',
  increases: const {'strength': 2, 'constitution': 1},
);

HeroCharacter _hero({
  int? strength = 19,
  int? dexterity = 12,
  int? charisma,
}) {
  final origin = _origin();
  return HeroCharacter(
    id: 'comparison-hero',
    name: 'Elowen',
    level: 5,
    abilities: {
      ...origin.startingScores,
      'strength': strength,
      'dexterity': dexterity,
      'charisma': charisma,
    },
    startingAbilityOrigin: origin,
  );
}

Future<void> _show(
  WidgetTester tester,
  HeroCharacter hero, {
  double textScale = 2,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
        ),
        child: child!,
      ),
      home: Scaffold(
        body: SingleChildScrollView(
          child: StartingAbilityOriginPanel(hero: hero),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  for (final width in [320.0, 360.0]) {
    testWidgets(
      'Start und heutige Werte bei $width dp, 200 % und IME vergleichen',
      (tester) async {
        tester.view.physicalSize = Size(width, 1000);
        tester.view.devicePixelRatio = 1;
        tester.view.viewInsets = const FakeViewPadding(bottom: 220);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetViewInsets);
        final semantics = tester.ensureSemantics();
        addTearDown(semantics.dispose);
        final hero = _hero();
        final original = hero.toJson();

        await _show(tester, hero);
        expect(
          find.byKey(const ValueKey('starting-ability-origin-current-strength')),
          findsNothing,
        );
        await tester.tap(find.text('Startwerte der Attribute'));
        await tester.pumpAndSettle();

        expect(
          find.text('Stärke: Basis 15 + Hintergrund 2 = Startwert 17.'),
          findsOneWidget,
        );
        expect(
          find.text('Aktuell: 19 (Abweichung zum Start: +2).'),
          findsOneWidget,
        );
        expect(
          find.text('Aktuell: 12 (Abweichung zum Start: -2).'),
          findsOneWidget,
        );
        expect(find.text('Aktuell: 14 (unverändert).'), findsNWidgets(2));
        expect(find.text('Aktuell: nicht bestätigt.'), findsOneWidget);
        expect(
          find.bySemanticsLabel(
            'Stärke: Basis 15 + Hintergrund 2 = Startwert 17. '
            'Aktuell: 19 (Abweichung zum Start: +2).',
          ),
          findsOneWidget,
        );
        expect(
          find.bySemanticsLabel(
            'Charisma: Basis 8 + Hintergrund 0 = Startwert 8. '
            'Aktuell: nicht bestätigt.',
          ),
          findsOneWidget,
        );
        expect(hero.toJson(), original);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('Ungültige aktuelle Attribute werden nicht verrechnet', (
    tester,
  ) async {
    final hero = _hero(strength: 31, dexterity: 0);
    final original = hero.toJson();

    await _show(tester, hero, textScale: 1);
    await tester.tap(find.text('Startwerte der Attribute'));
    await tester.pumpAndSettle();

    expect(
      find.text('Aktuell: ungültiger Wert (kein Vergleich).'),
      findsNWidgets(2),
    );
    expect(
      find.byKey(const ValueKey('starting-ability-origin-score-strength')),
      findsOneWidget,
    );
    expect(find.text('Aktuell: nicht bestätigt.'), findsOneWidget);
    expect(find.textContaining('Abweichung zum Start:'), findsNothing);
    expect(hero.toJson(), original);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Neue Heldendaten ersetzen den alten Vergleich', (tester) async {
    final semantics = tester.ensureSemantics();
    addTearDown(semantics.dispose);
    final previous = _hero();
    final next = _hero(strength: 15, dexterity: 14, charisma: 8);
    final previousJson = previous.toJson();
    final nextJson = next.toJson();

    await _show(tester, previous, textScale: 1);
    await tester.tap(find.text('Startwerte der Attribute'));
    await tester.pumpAndSettle();
    expect(
      find.text('Aktuell: 19 (Abweichung zum Start: +2).'),
      findsOneWidget,
    );

    await _show(tester, next, textScale: 1);
    expect(
      find.text('Aktuell: 19 (Abweichung zum Start: +2).'),
      findsNothing,
    );
    expect(
      find.text('Aktuell: 15 (Abweichung zum Start: -2).'),
      findsOneWidget,
    );
    expect(find.text('Aktuell: 14 (unverändert).'), findsNWidgets(2));
    expect(find.text('Aktuell: 8 (unverändert).'), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        'Stärke: Basis 15 + Hintergrund 2 = Startwert 17. '
        'Aktuell: 15 (Abweichung zum Start: -2).',
      ),
      findsOneWidget,
    );
    expect(previous.toJson(), previousJson);
    expect(next.toJson(), nextJson);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Ohne bestätigte Herkunft entsteht kein Vergleich', (
    tester,
  ) async {
    final hero = HeroCharacter(
      id: 'legacy-comparison',
      name: 'Historischer Held',
      abilities: const {'strength': 18},
    );
    final saved = hero.toJson();
    await _show(tester, hero);

    expect(find.byType(StartingAbilityOriginPanel), findsOneWidget);
    expect(find.text('Startwerte der Attribute'), findsNothing);
    expect(
      find.byKey(const ValueKey('starting-ability-origin-current-strength')),
      findsNothing,
    );
    expect(hero.toJson(), saved);
    expect(tester.takeException(), isNull);
  });
}
