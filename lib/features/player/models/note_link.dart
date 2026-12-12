class NoteLink {
  const NoteLink({
    required this.title,
    required this.url,
  });

  final String title;
  final String url;

  String get host {
    final String host = Uri.tryParse(url)?.host ?? '';

    return host.startsWith('www.') ? host.substring(4) : host;
  }
}
