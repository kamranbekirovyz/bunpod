class Chapter {
  const Chapter({
    this.start,
    this.title,
    this.url,
    this.image,
  });

  // seconds from the beginning
  final int? start;
  final String? title;
  final String? url;
  final String? image;

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      start: json['start'],
      title: json['title'],
      url: json['url'],
      image: json['image'],
    );
  }

  // An entry of a podcast namespace chapters file.
  factory Chapter.fromFile(Map<String, dynamic> json) {
    final Object? start = json['startTime'];
    final Object? title = json['title'];
    final Object? url = json['url'];
    final Object? image = json['img'];

    return Chapter(
      start: start is num && start.isFinite && start >= 0
          ? start.round()
          : null,
      title: title is String && title.trim().isNotEmpty ? title.trim() : null,
      url: url is String && url.startsWith('http') ? url : null,
      image: image is String && image.startsWith('http') ? image : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'start': start,
      'title': title,
      'url': url,
      'image': image,
    };
  }
}
