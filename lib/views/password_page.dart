import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/password_controller.dart';
import '../widgets/input_field.dart';

class PasswordPage extends StatelessWidget {
  final PasswordController ctrl = Get.put(PasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("비밀번호 설정", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            InputField(
              label: "현재 비밀번호",
              hint: "현재 비밀번호 입력",
              controller: ctrl.currentPasswordController,
              obscure: true,
            ),
            InputField(
              label: "새 비밀번호",
              hint: "새 비밀번호 입력",
              controller: ctrl.newPasswordController,
              obscure: true,
            ),
            InputField(
              label: "새 비밀번호 확인",
              hint: "새 비밀번호 다시 입력",
              controller: ctrl.confirmPasswordController,
              obscure: true,
            ),
            SizedBox(height: 20),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ctrl.isSaving.value ? null : ctrl.changePassword,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: ctrl.isSaving.value
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          "변경하기",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
