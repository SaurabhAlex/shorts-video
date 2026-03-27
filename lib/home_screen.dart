import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shorts_videos/content_screen.dart';

import 'like_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LikeController likeController = Get.put(LikeController());

  final List<String> videos = [
    "https://cdn.pixabay.com/video/2023/05/30/165063-831695774_small.mp4",
    "https://cdn.pixabay.com/video/2023/03/10/154141-807166729_small.mp4",
    "https://cdn.pixabay.com/video/2022/11/03/137564-766938233_small.mp4",
    "https://cdn.pixabay.com/video/2023/03/15/154787-808530571_small.mp4",
    "https://cdn.pixabay.com/video/2022/07/24/125307-733046609_small.mp4",
    "https://cdn.pixabay.com/video/2023/02/18/151155-800210428_small.mp4",
    "https://cdn.pixabay.com/video/2024/03/24/205412-926967116_small.mp4",
  ];

  double iconSize = 36;
  Color iconColor = Colors.white;

  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
          child: Stack(
            children: [
              Swiper(
                itemCount: 7,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return ContentScreen(src: videos[index]);
                },
              ),
              Positioned(
                  top: 12,
                  left: 12,
                  child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                        size: 28,
                      ))),
              Positioned(
                  right: 10,
                  top: height * 0.36,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                          icon: Icon(
                            Icons.favorite_border,
                            color: isLiked ? Colors.blue : iconColor,
                            size: iconSize,
                          ),
                          onPressed: () {
                            likeController.incrementLike();
                          }),
                      Obx(
                            () => Text(
                          likeController.likeCount.value.toString(),
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ),
                      spaceFiller(),
                      IconButton(
                          icon: Icon(
                            Icons.insert_comment_sharp,
                            color: iconColor,
                            size: iconSize,
                          ),
                          onPressed: () {}),
                      spaceFiller(),
                      IconButton(
                          icon: Icon(
                            Icons.share_rounded,
                            color: iconColor,
                            size: iconSize,
                          ),
                          onPressed: () {}),
                    ],
                  ))
            ],
          )),
    );
  }

  Widget spaceFiller() {
    return const SizedBox(
      height: 16,
    );
  }
}
