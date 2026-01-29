import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoGalleryScreen extends StatefulWidget {
  const VideoGalleryScreen({super.key});

  @override
  State<VideoGalleryScreen> createState() => _VideoGalleryScreenState();
}

class _VideoGalleryScreenState extends State<VideoGalleryScreen> {
  static const List<String> videoIds = [
    'of3Ysx-BnJc',
    'MygHu7NqPi0',
    'zEwwoXVd2Xk',
  ];

  YoutubePlayerController? _controller;
  bool _showPlayer = false;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _openVideo(String videoId) {
    _controller?.dispose();

    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );

    setState(() => _showPlayer = true);
  }

  void _closePlayer() {
    setState(() => _showPlayer = false);
    _controller?.pause();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height -
        kToolbarHeight - // app bar height
        MediaQuery.of(context).padding.top;

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        children: [
          /// GRID (SAFE — no platform views)
          GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: videoIds.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 16 / 9,
            ),
            itemBuilder: (context, index) {
              final id = videoIds[index];
              return GestureDetector(
                onTap: () => _openVideo(id),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        'https://img.youtube.com/vi/$id/hqdefault.jpg',
                        fit: BoxFit.cover,
                      ),
                      Container(color: Colors.black26),
                      const Center(
                        child: Icon(
                          Icons.play_circle_fill,
                          size: 64,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          /// PLAYER OVERLAY (ONE INSTANCE ONLY)
          if (_showPlayer && _controller != null)
            Positioned.fill(
              child: Material(
                color: Colors.black,
                child: SafeArea(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: _closePlayer,
                        ),
                      ),
                      Expanded(
                        child: YoutubePlayer(
                          controller: _controller!,
                          showVideoProgressIndicator: true,
                          onEnded: (_) => _closePlayer(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
