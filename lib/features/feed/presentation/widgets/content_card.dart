import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/providers/activity_provider.dart';
import 'package:gyanswipe_mobile/shared/constants/app_route_paths.dart';

class ContentCard extends ConsumerWidget {
  final Content content;
  const ContentCard({super.key, required this.content});

  _handleLike(context, ref) async {
    final usecase = ref.read(toggleActivityUsecaseProvider);
    final message = await usecase(contentId: content.id, action: 'like');
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context, ref) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (content.thumbnail != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                content.thumbnail!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 14),
          ],
          Text(
            content.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 6),
          if (content.summary != null && content.summary!.isNotEmpty)
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: content.summary!,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  TextSpan(
                    text: ' Read more',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        context.push(
                          AppRoutePaths.content.replaceFirst(
                            ':id',
                            content.id.toString(),
                          ),
                        );
                      },
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(Icons.star_rounded, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(
                    content.rating != null
                        ? content.rating!.toStringAsFixed(1)
                        : 'No rating',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              if (content.durationSeconds != null)
                Text(
                  '${content.durationSeconds} secs',
                  style: TextStyle(color: Colors.grey),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => _handleLike(context, ref),
                child: Icon(Icons.thumb_up_off_alt_rounded, color: Colors.grey),
              ),
              GestureDetector(
                onTap: () {},
                child: Icon(Icons.bookmark_rounded, color: Colors.grey),
              ),
              GestureDetector(
                onTap: () {},
                child: Icon(Icons.share_rounded, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
