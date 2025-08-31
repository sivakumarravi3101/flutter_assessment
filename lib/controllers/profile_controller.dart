import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final idController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final nameController = TextEditingController();

  // Example reactive state
  final isSaving = false.obs;

  void saveProfile() async {
    isSaving.value = true;
    await Future.delayed(Duration(seconds: 2));
    isSaving.value = false;
    Get.snackbar("완료", "프로필이 저장되었습니다!");
  }

  @override
  void onClose() {
    idController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nameController.dispose();
    super.onClose();
  }
}
