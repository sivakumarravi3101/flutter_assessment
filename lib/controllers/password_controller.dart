import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordController extends GetxController {
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isSaving = false.obs;

  void changePassword() async {
    final current = currentPasswordController.text.trim();
    final newPass = newPasswordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    if (current.isEmpty || newPass.isEmpty || confirm.isEmpty) {
      Get.snackbar("오류", "모든 필드를 입력해주세요");
      return;
    }

    if (newPass != confirm) {
      Get.snackbar("오류", "새 비밀번호와 확인 비밀번호가 일치하지 않습니다");
      return;
    }

    isSaving.value = true;
    await Future.delayed(Duration(seconds: 2));
    isSaving.value = false;

    Get.snackbar("완료", "비밀번호가 성공적으로 변경되었습니다!");
  }

  @override
  void onClose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
