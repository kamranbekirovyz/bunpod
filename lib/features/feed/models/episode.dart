import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class Episode {
  const Episode({
    this.id,
    this.feedUrl,
    this.channelId,
    this.channel,
    this.title,
    this.description,
    this.image,
    this.publishedAt,
    this.duration,
    this.audioUrl,
    this.audioBytes,
    this.position,
    this.completed,
    this.number,
    this.chapters,
    this.chaptersUrl,
    this.people,
    this.transcripts,
  });

  // The item's guid, or its audio URL when it has none.
  final String? id;
  final String? feedUrl;
  final int? channelId;
  final Channel? channel;
  final String? title;
  final String? description;
  final String? image;
  final DateTime? publishedAt;
  final int? duration;
  final String? audioUrl;
  final int? audioBytes;
  final num? position;
  final bool? completed;
  final int? number;
  final List<Chapter>? chapters;
  final String? chaptersUrl;
  final List<Person>? people;
  final List<Transcript>? transcripts;

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id']?.toString(),
      feedUrl: json['feed_url'],
      channelId: json['podcast_id'],
      channel: json['podcast'] == null
          ? null
          : Channel.fromJson(json['podcast']),
      title: json['title'],
      description: json['description'],
      image: json['image'],
      publishedAt: DateTime.tryParse(json['published_at'] ?? '')?.toLocal(),
      duration: json['duration'],
      audioUrl: json['audio_url'],
      audioBytes: json['audio_bytes'],
      position: json['position'],
      completed: json['completed'],
      number: json['number'],
      chapters: (json['chapters'] as List?)?.map((chapter) {
        return Chapter.fromJson(chapter);
      }).toList(),
      chaptersUrl: json['chapters_url'],
      people: (json['people'] as List?)?.map((person) {
        return Person.fromJson(person);
      }).toList(),
      transcripts: (json['transcripts'] as List?)?.map((transcript) {
        return Transcript.fromJson(transcript);
      }).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'feed_url': feedUrl,
      'podcast_id': channelId,
      'podcast': channel?.toJson(),
      'title': title,
      'description': description,
      'image': image,
      'published_at': publishedAt?.toUtc().toIso8601String(),
      'duration': duration,
      'audio_url': audioUrl,
      'audio_bytes': audioBytes,
      'position': position,
      'completed': completed,
      'number': number,
      'chapters': chapters?.map((chapter) {
        return chapter.toJson();
      }).toList(),
      'chapters_url': chaptersUrl,
      'people': people?.map((person) {
        return person.toJson();
      }).toList(),
      'transcripts': transcripts?.map((transcript) {
        return transcript.toJson();
      }).toList(),
    };
  }

  Episode withPosition(Duration? listened) {
    if (listened == null) return this;

    // played before, but listening again
    final bool again = total - listened > const Duration(seconds: 30);

    return _copyWith(
      position: listened.inSeconds,
      completed: again ? false : completed,
    );
  }

  /// Replaces the listed length with the audio's real one, which can differ
  /// from what the feed reports.
  Episode withTotal(Duration? total) {
    if (total == null || total <= Duration.zero) return this;

    return _copyWith(duration: total.inSeconds);
  }

  Episode _copyWith({int? duration, num? position, bool? completed}) {
    return Episode(
      id: id,
      feedUrl: feedUrl,
      channelId: channelId,
      channel: channel,
      title: title,
      description: description,
      image: image,
      publishedAt: publishedAt,
      duration: duration ?? this.duration,
      audioUrl: audioUrl,
      audioBytes: audioBytes,
      position: position ?? this.position,
      completed: completed ?? this.completed,
      number: number,
      chapters: chapters,
      chaptersUrl: chaptersUrl,
      people: people,
      transcripts: transcripts,
    );
  }

  String get cover => channel?.image ?? image ?? '';

  Duration get total => Duration(seconds: duration ?? 0);

  Duration get listened =>
      completed == true ? total : Duration(seconds: (position ?? 0).round());

  Duration get remaining {
    final Duration left = total - listened;

    return left > Duration.zero ? left : Duration.zero;
  }

  bool get played =>
      completed == true ||
      (total > Duration.zero && remaining == Duration.zero);

  double get progress =>
      total.inSeconds == 0 ? 0 : listened.inSeconds / total.inSeconds;

  String get bucket {
    final DateTime date = publishedAt ?? DateTime.now();
    final DateTime now = DateTime.now();
    final int daysAgo = DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(date.year, date.month, date.day)).inDays;

    if (daysAgo <= 0) return 'Today';
    if (daysAgo == 1) return 'Yesterday';

    final String month = _fullMonths[date.month - 1];

    return date.year == now.year ? month : '$month ${date.year}';
  }

  String get date {
    final DateTime date = publishedAt ?? DateTime.now();
    final String short = '${_months[date.month - 1]} ${date.day}';

    return date.year == DateTime.now().year ? short : '$short, ${date.year}';
  }

  ColorScheme scheme(BuildContext context) {
    return Channel.schemeOf(context, id: channelId, image: cover);
  }
}

const List<String> _fullMonths = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const List<String> _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];
