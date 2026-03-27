import 'dart:io';
import 'package:chewie/chewie.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ContentScreen extends StatefulWidget {
  final String src;
  const ContentScreen({super.key, required this.src});

  @override
  State<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;



  @override
  void initState() {
    initializePlayer();
    super.initState();
  }

  Future initializePlayer() async {
    try {
      _videoPlayerController =
          VideoPlayerController.networkUrl(Uri.parse(widget.src));
      await Future.wait([_videoPlayerController.initialize()]);
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        showControls: false,
        looping: true,
      );
      setState(() {});
    } catch (error) {
      // Handle the error (show a message, log the error, etc.)
      print('Error initializing video player: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _chewieController != null &&
                _chewieController!.videoPlayerController.value.isInitialized
            ? GestureDetector(
                onDoubleTap: () {},
                child: Chewie(controller: _chewieController!),
              )
            : Container(
                color: Colors.black.withOpacity(0.8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Platform.isAndroid
                        ? const CircularProgressIndicator(color: Colors.white,)
                        :  const CupertinoActivityIndicator(
                              color: Colors.white,
                              radius: 12,
                            ),
                    const SizedBox(
                      height: 12,
                    ),
                    const Text(
                      "Loading...",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize:14
                      ),
                    )
                  ],
                ),
              )
      ],
    );
  }
}
