import 'package:get/get.dart';

class LikeController extends GetxController{

  RxInt likeCount = 0.obs;


  void incrementLike() {
    likeCount.value++;
    print("likeCount ::: $likeCount");
  }
}