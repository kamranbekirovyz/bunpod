class Person {
  const Person({
    this.name,
    this.role,
    this.url,
    this.image,
  });

  final String? name;

  // host, guest and so on, as the feed writes it
  final String? role;
  final String? url;
  final String? image;

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      name: json['name'],
      role: json['role'],
      url: json['url'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'role': role,
      'url': url,
      'image': image,
    };
  }
}
