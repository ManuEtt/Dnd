import 'dart:convert';

import '../domain/models.dart';

/// A player-managed, saved narrative thread identity.
///
/// A status is not proof of a quest result, game rule or reward.
class ConfirmedStoryThreadCatalogEntry {
  const ConfirmedStoryThreadCatalogEntry({
    required this.threadId,
    required this.title,
    required this.status,
    required this.statusLabel,
  });

  final String threadId;
  final String title;
  final String status;
  final String statusLabel;
}

/// A bounded page of saved thread identities, not free narrator text.
///
/// Revalidate with [requireCurrent] after any intervening campaign turn.
class ConfirmedStoryThreadCatalogPage {
  ConfirmedStoryThreadCatalogPage._({
    required this.campaignId,
    required this.sessionId,
    required this.revision,
    required this.pageIndex,
    required this.pageSize,
    required this.statusFilter,
    required this.hasMore,
    required List<ConfirmedStoryThreadCatalogEntry> entries,
    required String sourceStamp,
  }) : entries = List.unmodifiable(entries),
       _sourceStamp = sourceStamp;

  final String campaignId;
  final String sessionId;
  final int revision;
  final int pageIndex;
  final int pageSize;
  final String? statusFilter;
  final bool hasMore;
  final List<ConfirmedStoryThreadCatalogEntry> entries;
  final String _sourceStamp;

  /// At most 1,500 UTF-16 units, including identity and provenance labels.
  String get playerOverview {
    final filterLabel = switch (statusFilter) {
      'open' => 'offen',
      'resolved' => 'abgeschlossen',
      'abandoned' => 'aufgegeben',
      _ => 'alle',
    };
    final lines = <String>[
      'Gespeicherte Handlungsstränge '
          '(Seite ${pageIndex + 1}; Revision $revision; Status: $filterLabel):',
      for (final entry in entries)
        'Handlungsstrang (ID: ${entry.threadId}): ${entry.title} '
            '(Status: ${entry.statusLabel})',
      if (entries.isEmpty)
        'Keine gespeicherten Handlungsstränge auf dieser Seite.',
      if (hasMore) 'Weitere gespeicherte Handlungsstränge vorhanden.',
      'Gespeicherte Storymarker, kein Quest- oder Belohnungsnachweis.',
    ];
    final result = lines.join('\n');
    if (result.length > 1500) {
      throw const FormatException(
        'Handlungsstrangverzeichnis überschreitet sein Limit.',
      );
    }
    return result;
  }

  /// Detects edits anywhere in the raw thread list at the same revision.
  ///
  /// A hero-only edit does not turn stored narrative data into rule authority.
  void requireCurrent(Campaign campaign) {
    if (campaign.id != campaignId ||
        campaign.sessionId != sessionId ||
        campaign.revision != revision ||
        _sourceStamp != ConfirmedStoryThreadCatalog._sourceStamp(campaign)) {
      throw const FormatException('Handlungsstrangverzeichnis ist veraltet.');
    }
  }
}

/// Deterministic read-only catalog of previously saved narrative threads.
///
/// Since StoryThread has no timestamp, newest means later in the saved list,
/// matching the existing campaign resume overview. Status filtering happens
/// before pagination; duplicate IDs are excluded across *all* statuses.
/// Neither the catalog nor its validation modifies the underlying campaign.
class ConfirmedStoryThreadCatalog {
  const ConfirmedStoryThreadCatalog._();

  static const _allowedStatuses = ['open', 'resolved', 'abandoned'];
  static final RegExp _safeId = RegExp(r'^[a-zA-Z0-9_-]{1,64}
  static final RegExp _formatMarks = RegExp(
    r'[\u00ad\u034f\u061c\u180e\u200b-\u200f\u202a-\u202e\u2060-\u206f\ufeff]',
  );
  static final RegExp _controls = RegExp(r'[\x00-\x1f\x7f-\x9f\u2028\u2029]');

  static ConfirmedStoryThreadCatalogPage read(
    Campaign campaign, {
    required int expectedRevision,
    int pageIndex = 0,
    int pageSize = 4,
    String? statusFilter,
  }) {
    if (campaign.id.trim().isEmpty ||
        campaign.sessionId.trim().isEmpty ||
        expectedRevision < 0 ||
        expectedRevision > 2147483647 ||
        campaign.revision != expectedRevision ||
        pageIndex < 0 ||
        pageIndex > 1000000 ||
        pageSize < 1 ||
        pageSize > 4 ||
        (statusFilter != null &&
            !_allowedStatuses.contains(statusFilter))) {
      throw const FormatException(
        'Ungültige Handlungsstrangverzeichnis-Anfrage.',
      );
    }

    final idCounts = <String, int>{};
    for (final thread in campaign.storyThreads) {
      idCounts[thread.id] = (idCounts[thread.id] ?? 0) + 1;
    }

    final eligible = <ConfirmedStoryThreadCatalogEntry>[];
    for (var i = campaign.storyThreads.length - 1; i >= 0; i--) {
      final thread = campaign.storyThreads[i];
      if (_safeId.stringMatch(thread.id) != thread.id ||
          idCounts[thread.id] != 1 ||
          (statusFilter != null && thread.status != statusFilter)) {
        continue;
      }
      final label = switch (thread.status) {
        'open' => 'offen',
        'resolved' => 'abgeschlossen',
        'abandoned' => 'aufgegeben',
        _ => null,
      };
      if (label == null) continue;
      final title = _oneLine(thread.title, 90);
      if (title.isEmpty) continue;
      eligible.add(
        ConfirmedStoryThreadCatalogEntry(
          threadId: thread.id,
          title: title,
          status: thread.status,
          statusLabel: label,
        ),
      );
    }

    final start = pageIndex * pageSize;
    final entries = start >= eligible.length
        ? <ConfirmedStoryThreadCatalogEntry>[]
        : eligible.skip(start).take(pageSize).toList();
    final result = ConfirmedStoryThreadCatalogPage._(
      campaignId: campaign.id,
      sessionId: campaign.sessionId,
      revision: campaign.revision,
      pageIndex: pageIndex,
      pageSize: pageSize,
      statusFilter: statusFilter,
      hasMore: start + entries.length < eligible.length,
      entries: entries,
      sourceStamp: _sourceStamp(campaign),
    );
    if (result.playerOverview.length > 1500) {
      throw const FormatException(
        'Handlungsstrangverzeichnis überschreitet sein Limit.',
      );
    }
    return result;
  }

  static String _sourceStamp(Campaign campaign) => jsonEncode({
    'storyThreads': [
      for (final thread in campaign.storyThreads) thread.toJson(),
    ],
  });

  /// Sanitize only the visible name; preserve persisted history byte-for-byte.
  /// Rune-wise truncation never splits a UTF-16 surrogate pair.
  static String _oneLine(String raw, int limit) {
    final cleaned = raw
        .replaceAll(_formatMarks, '')
        .replaceAll(_controls, ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.length <= limit) return cleaned;
    final out = StringBuffer();
    var units = 0;
    for (final rune in cleaned.runes) {
      final length = rune > 0xffff ? 2 : 1;
      if (units + length > limit - 1) break;
      out.writeCharCode(rune);
      units += length;
    }
    return '${out.toString().trimRight()}…';
  }
}
);
  static final RegExp _formatMarks = RegExp(
    r'[\u00ad\u034f\u061c\u180e\u200b-\u200f\u202a-\u202e\u2060-\u206f\ufeff]',
  );
  static final RegExp _controls = RegExp(r'[\x00-\x1f\x7f-\x9f\u2028\u2029]');

  static ConfirmedStoryThreadCatalogPage read(
    Campaign campaign, {
    required int expectedRevision,
    int pageIndex = 0,
    int pageSize = 4,
    String? statusFilter,
  }) {
    if (campaign.id.trim().isEmpty ||
        campaign.sessionId.trim().isEmpty ||
        expectedRevision < 0 ||
        expectedRevision > 2147483647 ||
        campaign.revision != expectedRevision ||
        pageIndex < 0 ||
        pageIndex > 1000000 ||
        pageSize < 1 ||
        pageSize > 4 ||
        (statusFilter != null &&
            !(const ['open', 'resolved', 'abandoned']).contains(statusFilter))) {
      throw const FormatException(
        'Ungültige Handlungsstrangverzeichnis-Anfrage.',
      );
    }

    final idCounts = <String, int>{};
    for (final thread in campaign.storyThreads) {
      idCounts[thread.id] = (idCounts[thread.id] ?? 0) + 1;
    }

    final eligible = <ConfirmedStoryThreadCatalogEntry>[];
    for (var i = campaign.storyThreads.length - 1; i >= 0; i--) {
      final thread = campaign.storyThreads[i];
      if (_safeId.stringMatch(thread.id) != thread.id ||
          idCounts[thread.id] != 1 ||
          (statusFilter != null && thread.status != statusFilter)) {
        continue;
      }
      final label = switch (thread.status) {
        'open' => 'offen',
        'resolved' => 'abgeschlossen',
        'abandoned' => 'aufgegeben',
        _ => null,
      };
      if (label == null) continue;
      final title = _oneLine(thread.title, 90);
      if (title.isEmpty) continue;
      eligible.add(
        ConfirmedStoryThreadCatalogEntry(
          threadId: thread.id,
          title: title,
          status: thread.status,
          statusLabel: label,
        ),
      );
    }

    final start = pageIndex * pageSize;
    final entries = start >= eligible.length
        ? <ConfirmedStoryThreadCatalogEntry>[]
        : eligible.skip(start).take(pageSize).toList();
    final result = ConfirmedStoryThreadCatalogPage._(
      campaignId: campaign.id,
      sessionId: campaign.sessionId,
      revision: campaign.revision,
      pageIndex: pageIndex,
      pageSize: pageSize,
      statusFilter: statusFilter,
      hasMore: start + entries.length < eligible.length,
      entries: entries,
      sourceStamp: _sourceStamp(campaign),
    );
    if (result.playerOverview.length > 1500) {
      throw const FormatException(
        'Handlungsstrangverzeichnis überschreitet sein Limit.',
      );
    }
    return result;
  }

  static String _sourceStamp(Campaign campaign) => jsonEncode({
    'storyThreads': [
      for (final thread in campaign.storyThreads) thread.toJson(),
    ],
  });

  /// Sanitize only the visible name; preserve persisted history byte-for-byte.
  /// Rune-wise truncation never splits a UTF-16 surrogate pair.
  static String _oneLine(String raw, int limit) {
    final cleaned = raw
        .replaceAll(_formatMarks, '')
        .replaceAll(_controls, ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.length <= limit) return cleaned;
    final out = StringBuffer();
    var units = 0;
    for (final rune in cleaned.runes) {
      final length = rune > 0xffff ? 2 : 1;
      if (units + length > limit - 1) break;
      out.writeCharCode(rune);
      units += length;
    }
    return '${out.toString().trimRight()}…';
  }
}
