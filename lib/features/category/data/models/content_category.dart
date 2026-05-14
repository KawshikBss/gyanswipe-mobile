class ContentCategory {
  final int id;
  final String name;
  final String slug;
  final String? thumbnail;

  const ContentCategory({
    required this.id,
    required this.name,
    required this.slug,
    this.thumbnail,
  });

  factory ContentCategory.fromJson(Map<String, dynamic> json) {
    return ContentCategory(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      thumbnail: json['thumbnail'],
    );
  }
}
