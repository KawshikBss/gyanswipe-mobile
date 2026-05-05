class Content {
  final int id;
  final String title;
  final String slug;
  final String? summary;
  final ContentBody body;
  final String? thumbnail;
  final String? type;
  final double? durationSeconds;
  final double? rating;
  final String? publishedAt;

  const Content({
    required this.id,
    required this.title,
    required this.slug,
    this.summary,
    required this.body,
    this.thumbnail,
    this.type,
    this.durationSeconds,
    this.rating,
    this.publishedAt,
  });

  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      summary: json['summary'],
      body: ContentBody(
        blocks: (json['body']['blocks'] as List)
            .map(
              (block) =>
                  ContentBlock(type: block['type'], value: block['value']),
            )
            .toList(),
      ),
      thumbnail: json['thumbnail'],
      type: json['type'],
      durationSeconds: json['duration_seconds']?.toDouble(),
      rating: json['rating']?.toDouble(),
      publishedAt: json['published_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'slug': slug,
      'summary': summary,
      'body': {
        'blocks': body.blocks
            .map((block) => {'type': block.type, 'value': block.value})
            .toList(),
      },
      'thumbnail': thumbnail,
      'type': type,
      'duration_seconds': durationSeconds,
      'rating': rating,
      'published_at': publishedAt,
    };
  }
}

class ContentBody {
  final List<ContentBlock> blocks;

  const ContentBody({required this.blocks});
}

class ContentBlock {
  final String type;
  final String value;

  const ContentBlock({required this.type, required this.value});
}
