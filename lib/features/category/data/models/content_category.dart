class ContentCategory {
  final int id;
  final String name;
  final String slug;
  final String? thumbnail;
  final bool isPreferred;

  const ContentCategory({
    required this.id,
    required this.name,
    required this.slug,
    this.thumbnail,
    this.isPreferred = false,
  });

  factory ContentCategory.fromJson(Map<String, dynamic> json) {
    return ContentCategory(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      thumbnail: json['thumbnail'],
      isPreferred: json['is_preferred'],
    );
  }
}
