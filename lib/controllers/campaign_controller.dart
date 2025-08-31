import 'package:get/get.dart';

class Campaign {
  final String title;
  final String imageUrl;
  final List<String> tags;

  Campaign({required this.title, required this.imageUrl, required this.tags});
}

class CampaignController extends GetxController {
  // RxList for reactive updates
  var campaigns = <Campaign>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadMockData();
  }

  void loadMockData() {
    campaigns.value = [
      Campaign(
        title: "뷰티 화장품 리뷰 캠페인",
        imageUrl: "assets/images/sample.png",
        tags: ["뷰티", "패션", "리뷰"],
      ),
      Campaign(
        title: "헬스케어 프로모션",
        imageUrl: "assets/images/sample.png",
        tags: ["헬스", "운동", "건강"],
      ),
      Campaign(
        title: "푸드 & 라이프스타일 체험단",
        imageUrl: "assets/images/sample.png",
        tags: ["푸드", "라이프스타일", "SNS"],
      ),
    ];
  }
}
