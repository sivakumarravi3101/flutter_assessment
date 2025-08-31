import 'package:get/get.dart';

class CampaignDetailController extends GetxController {
  final String title;
  final String desc;
  final String imageUrl;
  final List<String> tags;

  CampaignDetailController({
    required this.title,
    required this.desc,
    required this.imageUrl,
    required this.tags,
  });

  factory CampaignDetailController.fromArguments() {
    final args = Get.arguments as Map<String, dynamic>;
    return CampaignDetailController(
      title: args['title'] ?? '',
      desc: args['desc'] ?? '',
      imageUrl: args['imageUrl'] ?? '',
      tags: (args['tags'] ?? []).cast<String>(),
    );
  }
}
