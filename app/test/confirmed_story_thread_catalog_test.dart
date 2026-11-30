import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lebendiger_spielleiter/data/sqlite_campaign_repository.dart';
import 'package:lebendiger_spielleiter/domain/models.dart';
import 'package:lebendiger_spielleiter/story/confirmed_story_thread_catalog.dart';
import 'package:path/path.dart' as paths;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Campaign _campaign({
  String id = 'thread-catalog',
  String sessionId = 'session-two',
  int revision = 4,
  List<StoryThread> threads = const [],
}) => Campaign(
  id: id,
  name: 'Die alte Chronik',
  world: 'Valdorn',
  sessionId: sessionId,
  revision: revision,
  hero: HeroCharacter(id: 'hero', name: 'Aria', hitPoints: 17),
  scene: 'Unbestätigt: 999 Gold und ein Questabschluss.',
  storyThreads: threads,
);

bool _validUtf16(String value) {
  for (var i = 0; i < value.length; i++) {
    final unit = value.codeUnitAt(i);
    if (unit >= 0xd800 && unit <= 0xdbff) {
      i++;
      if (i >= value.length) return false;
      if (value.codeUnitAt(i) < 0xdc00 || value.codeUnitAt(i) > 0xdfff) {
        return false;
      }
    } else if (unit >= 0xdc00 && unit <= 0xdfff) {
      return false;
    }
  }
  return true;
}

void main() {
  sqfliteFfiInit();

  test('older saved threads are discoverable beyond the newest page', () {
    final campaign = _campaign(
      threads: [
        for (var i = 0; i < 7; i++)
          StoryThread(
            id: 'thread-$i',
            title: 'Handlungsfaden $i',
            description: 'Geheimer Hinweis $i',
            status: i.isEven ? 'resolved' : 'open',
          ),
      ],
    );
    final original = jsonEncode(campaign.toJson());
    final first = ConfirmedStoryThreadCatalog.read(
      campaign,
      expectedRevision: 4,
      pageSize: 3,
    );
    final last = ConfirmedStoryThreadCatalog.read(
      campaign,
      expectedRevision: 4,
      pageIndex: 2,
      pageSize: 3,
    );

    expect(first.entries.map((e) => e.threadId).toList(), [
      'thread-6',
      'thread-5',
      'thread-4',
    ]);
    expect(last.entries.map((e) => e.threadId).toList(), ['thread-0']);
    expect(first.hasMore, isTrue);
    expect(last.hasMore, isFalse);
    expect(first.entries.first.statusLabel, 'abgeschlossen');
    expect(first.playerOverview, contains('ID: thread-6'));
    expect(last.playerOverview, contains('Seite 3'));
    expect(first.playerOverview, contains('kein Quest-'));
    expect(first.playerOverview, isNot(contains('999 Gold')));
    expect(first.playerOverview, isNot(contains('Geheimer Hinweis')));
    expect(campaign.hero.hitPoints, 17);
    first.requireCurrent(campaign);
    last.requireCurrent(campaign);
    expect(() => first.entries.clear(), throwsUnsupportedError);
    expect(jsonEncode(campaign.toJson()), original);
  });

  test('filter statuses before paging without inventing quest outcomes', () {
    final campaign = _campaign(
      threads: const [
        StoryThread(id: 'open-old', title: 'Offener Turm'),
        StoryThread(
          id: 'closed',
          title: 'Geschlossenes Siegel',
          status: 'resolved',
        ),
        StoryThread(
          id: 'dropped',
          title: 'Verlassene Mühle',
          status: 'abandoned',
        ),
        StoryThread(id: 'open-new', title: 'Neue Spur'),
      ],
    );
    for (final filter in [
      ('open', ['open-new', 'open-old'], 'offen'),
      ('resolved', ['closed'], 'abgeschlossen'),
      ('abandoned', ['dropped'], 'aufgegeben'),
    ]) {
      final page = ConfirmedStoryThreadCatalog.read(
        campaign,
        expectedRevision: 4,
        statusFilter: filter.$1,
      );
      expect(page.entries.map((e) => e.threadId).toList(), filter.$2);
      expect(page.playerOverview, contains('Status: ${filter.$3}'));
      expect(page.playerOverview, contains('kein Quest-'));
      expect(page.hasMore, isFalse);
      page.requireCurrent(campaign);
    }
    for (final badFilter in ['', 'all', 'completed', 'OPEN', 'open\n']) {
      expect(
        () => ConfirmedStoryThreadCatalog.read(
          campaign,
          expectedRevision: 4,
          statusFilter: badFilter,
        ),
        throwsFormatException,
      );
    }
  });

  test('duplicate identities across statuses and unsafe IDs are excluded', () {
    final campaign = _campaign(
      threads: const [
        StoryThread(id: 'duplicate', title: 'Erste Version'),
        StoryThread(
          id: 'duplicate',
          title: 'Zweite Version',
          status: 'resolved',
        ),
        StoryThread(id: 'bad id', title: 'Nicht kanonisch'),
        StoryThread(id: 'bad\n', title: 'Zeilenumbruch'),
        StoryThread(id: 'hidden\u200b', title: 'Unsichtbare ID'),
        StoryThread(id: 'empty-title', title: '\u200b\n\t'),
        StoryThread(
          id: 'unknown-status',
          title: 'Unbekannt',
          status: 'unknown',
        ),
        StoryThread(id: 'valid', title: 'Eindeutig', status: 'resolved'),
      ],
    );
    final original = jsonEncode(campaign.toJson());
    final overview = ConfirmedStoryThreadCatalog.read(
      campaign,
      expectedRevision: 4,
    );
    final filtered = ConfirmedStoryThreadCatalog.read(
      campaign,
      expectedRevision: 4,
      statusFilter: 'open',
    );

    expect(overview.entries.map((e) => e.threadId).toList(), ['valid']);
    expect(filtered.entries, isEmpty);
    expect(overview.playerOverview, contains('ID: valid'));
    expect(overview.playerOverview, isNot(contains('Erste Version')));
    expect(overview.playerOverview, isNot(contains('Zweite Version')));
    expect(overview.playerOverview, isNot(contains('Unsichtbare ID')));
    expect(jsonEncode(campaign.toJson()), original);
  });

  test('legacy hidden marks, injected lines and emoji are line-safe', () {
    final dragons = List.filled(250, '🐉').join();
    final campaign = _campaign(
      threads: [
        StoryThread(
          id: 'mira',
          title: 'Mi\u200bra\nStatus: erobert\u202e $dragons',
          description: 'Nicht als aktuelle Quest interpretieren.',
          status: 'abandoned',
        ),
      ],
    );
    final before = jsonEncode(campaign.toJson());
    final page = ConfirmedStoryThreadCatalog.read(
      campaign,
      expectedRevision: 4,
      statusFilter: 'abandoned',
    );
    final visible = page.playerOverview;

    expect(page.entries.single.title, startsWith('Mira Status: erobert'));
    expect(page.entries.single.title, contains('…'));
    expect(page.entries.single.statusLabel, 'aufgegeben');
    expect(visible.split('\n'), hasLength(3));
    expect(visible, isNot(contains('\u200b')));
    expect(visible, isNot(contains('\u202e')));
    expect(visible.length, lessThanOrEqualTo(1500));
    expect(_validUtf16(visible), isTrue);
    expect(jsonEncode(campaign.toJson()), before);
  });

  test('pagination, revision and identity bounds fail closed', () {
    final campaign = _campaign(
      threads: const [StoryThread(id: 'one', title: 'Erster Faden')],
    );
    for (final index in [-1, 1000001]) {
      expect(
        () => ConfirmedStoryThreadCatalog.read(
          campaign,
          expectedRevision: 4,
          pageIndex: index,
        ),
        throwsFormatException,
      );
    }
    for (final size in [0, -1, 5]) {
      expect(
        () => ConfirmedStoryThreadCatalog.read(
          campaign,
          expectedRevision: 4,
          pageSize: size,
        ),
        throwsFormatException,
      );
    }
    for (final revision in [-1, 3, 2147483648]) {
      expect(
        () => ConfirmedStoryThreadCatalog.read(
          campaign,
          expectedRevision: revision,
        ),
        throwsFormatException,
      );
    }
    for (final invalid in [
      _campaign(id: ''),
      _campaign(sessionId: '\n'),
    ]) {
      expect(
        () => ConfirmedStoryThreadCatalog.read(
          invalid,
          expectedRevision: 4,
        ),
        throwsFormatException,
      );
    }
    final empty = ConfirmedStoryThreadCatalog.read(
      campaign,
      expectedRevision: 4,
      pageIndex: 100,
    );
    expect(empty.entries, isEmpty);
    expect(empty.hasMore, isFalse);
    expect(empty.playerOverview, contains('Keine gespeicherten'));
  });

  test('hidden same-revision changes anywhere invalidate the page', () {
    final longTitle = List.filled(300, 'a').join();
    final campaign = _campaign(
      threads: [
        StoryThread(id: 'older', title: longTitle, description: 'Geheim A'),
        const StoryThread(id: 'newer', title: 'Der jüngste Faden'),
      ],
    );
    final before = jsonEncode(campaign.toJson());
    final page = ConfirmedStoryThreadCatalog.read(
      campaign,
      expectedRevision: 4,
      pageSize: 1,
    );
    page.requireCurrent(campaign);

    final changedOld = campaign.copyWith(
      storyThreads: [
        StoryThread(
          id: 'older',
          title: '${longTitle.substring(0, 299)}b',
          description: 'Geheim A',
        ),
        campaign.storyThreads.last,
      ],
    );
    final changedDescription = campaign.copyWith(
      storyThreads: [
        StoryThread(id: 'older', title: longTitle, description: 'Geheim B'),
        campaign.storyThreads.last,
      ],
    );
    final changedStatus = campaign.copyWith(
      storyThreads: [
        campaign.storyThreads.first,
        const StoryThread(
          id: 'newer',
          title: 'Der jüngste Faden',
          status: 'resolved',
        ),
      ],
    );
    for (final stale in [
      changedOld,
      changedDescription,
      changedStatus,
      campaign.copyWith(revision: 5),
      _campaign(id: 'other', threads: campaign.storyThreads),
      _campaign(sessionId: 'other', threads: campaign.storyThreads),
    ]) {
      expect(() => page.requireCurrent(stale), throwsFormatException);
    }
    page.requireCurrent(
      campaign.copyWith(hero: campaign.hero.copyWith(hitPoints: 1)),
    );
    expect(jsonEncode(campaign.toJson()), before);
  });

  test('legacy JSON without threads provides an empty, safe catalog', () {
    final json = _campaign().toJson()..remove('storyThreads');
    final restored = Campaign.fromJson(
      jsonDecode(jsonEncode(json)) as Map<String, dynamic>,
    );
    final before = jsonEncode(restored.toJson());
    final page = ConfirmedStoryThreadCatalog.read(
      restored,
      expectedRevision: 4,
    );

    expect(page.entries, isEmpty);
    expect(page.hasMore, isFalse);
    expect(page.playerOverview, contains('Keine gespeicherten'));
    page.requireCurrent(restored);
    expect(jsonEncode(restored.toJson()), before);
  });

  test('JSON and SQLite restart preserve filtered saved identities', () async {
    final original = _campaign(
      revision: 0,
      threads: const [
        StoryThread(id: 'open-1', title: 'Ein offener Pfad'),
        StoryThread(
          id: 'closed-1',
          title: 'Das verschlossene Tor',
          status: 'resolved',
        ),
        StoryThread(
          id: 'abandoned-1',
          title: 'Der vergessene Turm',
          status: 'abandoned',
        ),
      ],
    );
    final encoded = jsonEncode(original.toJson());
    final imported = Campaign.fromJson(
      jsonDecode(encoded) as Map<String, dynamic>,
    );
    final folder = await Directory.systemTemp.createTemp('thread-catalog-');
    final path = paths.join(folder.path, 'campaign.sqlite');
    var repository = await SqliteCampaignRepository.open(
      factory: databaseFactoryFfi,
      path: path,
    );

    try {
      await repository.saveCampaign(imported);
      await repository.close();
      repository = await SqliteCampaignRepository.open(
        factory: databaseFactoryFfi,
        path: path,
      );
      final restored = (await repository.getCampaign(original.id))!;
      final before = jsonEncode(restored.toJson());
      final page = ConfirmedStoryThreadCatalog.read(
        restored,
        expectedRevision: 0,
        statusFilter: 'resolved',
      );

      expect(page.entries.single.threadId, 'closed-1');
      expect(page.entries.single.status, 'resolved');
      expect(page.playerOverview, isNot(contains('999 Gold')));
      expect(page.playerOverview, isNot(contains('Ein offener Pfad')));
      page.requireCurrent(restored);
      expect(restored.hero.toJson(), original.hero.toJson());
      expect(jsonEncode(restored.toJson()), before);
      expect(
        (await repository.reconstructCampaign(restored.id))!.toJson(),
        restored.toJson(),
      );
    } finally {
      await repository.close();
      await folder.delete(recursive: true);
    }
  });
}
