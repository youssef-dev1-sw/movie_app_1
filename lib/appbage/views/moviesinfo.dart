
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';

class Moviesinfo extends ConsumerStatefulWidget {
  final String trailerLink;

  const Moviesinfo({
    super.key,
    required this.trailerLink,
  });

  @override
  ConsumerState<Moviesinfo> createState() => _MoviesinfoState();
}

class _MoviesinfoState extends ConsumerState<Moviesinfo> {
  late VideoPlayerController _controller;

  bool _showControls = true;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.trailerLink),
    );

    _controller.initialize().then((_) {
      if (mounted) {
        setState(() {});
      }
    });

    _controller.addListener(_videoListener);
  }

  void _videoListener() {
    if (!_controller.value.isPlaying) {
      _hideTimer?.cancel();

      if (mounted && !_showControls) {
        setState(() {
          _showControls = true;
        });
      }
    }
  }

  void _startHideTimer() {
    _hideTimer?.cancel();

    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _controller.value.isPlaying) {
        setState(() {
          _showControls = false;
        });
      }
    });
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });

    if (_showControls && _controller.value.isPlaying) {
      _startHideTimer();
    } else {
      _hideTimer?.cancel();
    }
  }

  void _togglePlay() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
      _startHideTimer();
    }

    setState(() {
      _showControls = !_controller.value.isPlaying;
    });
  }

  void _seekForward() {
    final newPosition = _controller.value.position +
        const Duration(seconds: 10);

    final duration = _controller.value.duration;

    _controller.seekTo(
      newPosition > duration ? duration : newPosition,
    );

    _startHideTimer();
  }

  void _seekBackward() {
    final newPosition = _controller.value.position -
        const Duration(seconds: 10);

    _controller.seekTo(
      newPosition < Duration.zero ? Duration.zero : newPosition,
    );

    _startHideTimer();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _controller.removeListener(_videoListener);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff101010),
      appBar: AppBar(
        backgroundColor: const Color(0xff101010),
        foregroundColor: Colors.white,
        title: const Text('Now Playing'),
      ),
      body: Center(
        child: _controller.value.isInitialized
            ? GestureDetector(
                onTap: _toggleControls,
                child: AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      VideoPlayer(_controller),

                      // Controls
                      AnimatedOpacity(
                        opacity: _showControls ? 1 : 0,
                        duration: const Duration(milliseconds: 300),
                        child: IgnorePointer(
                          ignoring: !_showControls,
                          child: Container(
                            color: Colors.black.withOpacity(0.35),
                            child: Stack(
                              children: [
                                // Center controls
                                Center(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      IconButton(
                                        onPressed: _seekBackward,
                                        icon: const Icon(
                                          Icons.replay_10,
                                          color: Colors.white,
                                          size: 40,
                                        ),
                                      ),

                                      const SizedBox(width: 25),

                                      IconButton(
                                        onPressed: _togglePlay,
                                        icon: Icon(
                                          _controller.value.isPlaying
                                              ? Icons.pause_circle_filled
                                              : Icons.play_circle_fill,
                                          color: Colors.white,
                                          size: 65,
                                        ),
                                      ),

                                      const SizedBox(width: 25),

                                      IconButton(
                                        onPressed: _seekForward,
                                        icon: const Icon(
                                          Icons.forward_10,
                                          color: Colors.white,
                                          size: 40,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Progress bar
                                Positioned(
                                  bottom: 0,
                                  left: 10,
                                  right: 10,
                                  child: VideoProgressIndicator(
                                    _controller,
                                    allowScrubbing: true,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    colors: const VideoProgressColors(
                                      playedColor: Colors.red,
                                      bufferedColor: Colors.white38,
                                      backgroundColor: Colors.white24,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : const CircularProgressIndicator(
                color: Colors.red,
              ),
      ),
    );
  }
}
