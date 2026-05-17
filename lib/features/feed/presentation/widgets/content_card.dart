import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/providers/activity_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:gyanswipe_mobile/shared/constants/app_route_paths.dart';
import 'package:share_plus/share_plus.dart';

class ContentCard extends ConsumerStatefulWidget {
  final Content content;
  const ContentCard({super.key, required this.content});

  @override
  ConsumerState<ContentCard> createState() => _ContentCardState();
}

class _ContentCardState extends ConsumerState<ContentCard> {
  late bool _isLiked;
  late bool _isSaved;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.content.isLiked ?? false;
    _isSaved = widget.content.isSaved ?? false;
  }

  _handleView(context, ref) async {
    final usecase = ref.read(trackViewUsecaseProvider);
    await usecase(contentId: widget.content.id);
  }

  _handleLike(context, ref) async {
    setState(() {
      _isLiked = !_isLiked;
    });
    final usecase = ref.read(toggleActivityUsecaseProvider);
    final response = await usecase(
      contentId: widget.content.id,
      action: 'like',
    );
    if (response.active != _isLiked) {
      setState(() {
        _isLiked = response.active;
      });
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response.message)));
  }

  _handleSave(context, ref) async {
    setState(() {
      _isSaved = !_isSaved;
    });
    final usecase = ref.read(toggleActivityUsecaseProvider);
    final response = await usecase(
      contentId: widget.content.id,
      action: 'save',
    );
    if (response.active != _isSaved) {
      setState(() {
        _isSaved = response.active;
      });
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response.message)));
  }

  _handleShare() async {
    await SharePlus.instance.share(
      ShareParams(
        title: widget.content.title,
        text:
            "Check this out: https://gyanswipe.com/content/${widget.content.id}",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(
          AppRoutePaths.content.replaceFirst(
            ':id',
            widget.content.id.toString(),
          ),
        );
        _handleView(context, ref);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              widget.content.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.justify,
            ),
          ),
          if (widget.content.thumbnail != null) ...[
            const SizedBox(height: 10),
            CachedNetworkImage(
              imageUrl: widget.content.thumbnail!,
              placeholder: (context, url) => Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey[300],
                child: const Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.error)),
              ),
            ),
          ],
          const SizedBox(height: 10),
          if (widget.content.summary != null &&
              widget.content.summary!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10, bottom: 20),
              child: Column(
                children: [
                  Text(
                    widget.content.summary!,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => _handleLike(context, ref),
                        child: Icon(
                          _isLiked == true
                              ? Icons.thumb_up_off_alt_rounded
                              : Icons.thumb_up_off_alt_outlined,
                          color: _isLiked == true
                              ? Colors.deepOrangeAccent
                              : Colors.black,
                        ),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {},
                        child: Icon(
                          Icons.mode_comment_outlined,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: _handleShare,
                        child: Icon(Icons.send_outlined, color: Colors.black),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () => _handleSave(context, ref),
                        child: Icon(
                          _isSaved == true
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_outline_rounded,
                          color: _isSaved == true
                              ? Colors.deepOrangeAccent
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star_rounded, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            widget.content.rating != null
                                ? widget.content.rating!.toStringAsFixed(1)
                                : 'No rating',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      if (widget.content.durationSeconds != null)
                        Text(
                          '${widget.content.durationSeconds} secs',
                          style: TextStyle(color: Colors.grey),
                        ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
