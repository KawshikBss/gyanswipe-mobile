import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gyanswipe_mobile/features/feed/providers/activity_provider.dart';
import 'package:gyanswipe_mobile/features/feed/providers/content_provider.dart';

class ContentScreen extends ConsumerStatefulWidget {
  final String contentId;
  const ContentScreen({super.key, required this.contentId});

  @override
  ConsumerState<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends ConsumerState<ContentScreen> {
  late bool _isLiked;
  late bool _isSaved;
  late DateTime _viewStartTime;
  late dynamic _trackViewUsecase;
  @override
  void initState() {
    super.initState();
    _trackViewUsecase = ref.read(trackViewUsecaseProvider);
    Future.microtask(() {
      ref.read(contentProvider(widget.contentId).notifier).fetch();
    });
    _isLiked = false;
    _isSaved = false;
    _viewStartTime = DateTime.now();
  }

  _getTimeSpent() {
    return DateTime.now().difference(_viewStartTime).inSeconds;
  }

  _handleLike(context, ref, state) async {
    setState(() {
      _isLiked = !_isLiked;
    });
    final usecase = ref.read(toggleActivityUsecaseProvider);
    final response = await usecase(
      contentId: state.content.id,
      action: 'like',
      durationSeconds: _getTimeSpent(),
      source: 'details',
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

  _handleSave(context, ref, state) async {
    setState(() {
      _isSaved = !_isSaved;
    });
    final usecase = ref.read(toggleActivityUsecaseProvider);
    final response = await usecase(
      contentId: state.content.id,
      action: 'save',
      durationSeconds: _getTimeSpent(),
      source: 'details',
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

  _handleView() {
    final durationSeconds = _getTimeSpent();
    _trackViewUsecase(
      contentId: int.parse(widget.contentId),
      durationSeconds: durationSeconds,
      source: 'details',
    );
  }

  @override
  void dispose() {
    super.dispose();
    _handleView();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(contentProvider(widget.contentId));

    if (state.isLoading && state.content == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    if (state.error != null) {
      return Center(child: Text(state.error!));
    }

    if (state.content == null) {
      return const Scaffold(body: Center(child: Text('Content not found')));
    }

    setState(() {
      _isLiked = state.content!.isLiked ?? false;
      _isSaved = state.content!.isSaved ?? false;
    });

    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        leading: BackButton(
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      state.content?.title ?? '',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (state.content?.thumbnail != null)
                    CachedNetworkImage(
                      imageUrl: state.content!.thumbnail!,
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
                  const SizedBox(height: 16),
                  if (state.content!.body.blocks.isNotEmpty)
                    for (var block in state.content!.body.blocks)
                      if (block.type == 'text')
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 8,
                          ),
                          child: Text(
                            block.value,
                            style: const TextStyle(fontSize: 16),
                            textAlign: TextAlign.justify,
                          ),
                        )
                      else if (block.type == 'image')
                        CachedNetworkImage(
                          imageUrl: block.value,
                          placeholder: (context, url) => Container(
                            height: 200,
                            width: double.infinity,
                            color: Colors.grey[300],
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            height: 200,
                            width: double.infinity,
                            color: Colors.grey[300],
                            child: const Center(child: Icon(Icons.error)),
                          ),
                        ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(
              top: 10,
              bottom: 40,
              left: 10,
              right: 10,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => _handleLike(context, ref, state),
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
                  child: Icon(Icons.mode_comment_outlined, color: Colors.black),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () {},
                  child: Icon(Icons.send_outlined, color: Colors.black),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => _handleSave(context, ref, state),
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
          ),
        ],
      ),
    );
  }
}
