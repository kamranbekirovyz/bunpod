class Transcript {
  const Transcript({
    this.url,
    this.type,
    this.language,
  });

  final String? url;

  // mime type, feeds list the same transcript in several
  final String? type;
  final String? language;

  factory Transcript.fromJson(Map<String, dynamic> json) {
    return Transcript(
      url: json['url'],
      type: json['type'],
      language: json['language'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'type': type,
      'language': language,
    };
  }
}
