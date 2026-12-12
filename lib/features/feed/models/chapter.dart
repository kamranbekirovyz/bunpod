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

  Map<String, dynamic> toJson() {
    return {
      'start': start,
      'title': title,
      'url': url,
      'image': image,
    };
  }
}
