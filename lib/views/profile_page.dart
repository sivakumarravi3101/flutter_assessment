import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../widgets/input_field.dart';

class ProfilePage extends StatelessWidget {
  final ProfileController ctrl = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("내 정보", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            InputField(
              label: "아이디",
              hint: "아이디 입력",
              controller: ctrl.idController,
            ),
            InputField(
              label: "이메일",
              hint: "이메일 입력",
              controller: ctrl.emailController,
            ),
            InputField(
              label: "전화번호",
              hint: "전화번호 입력",
              controller: ctrl.phoneController,
            ),
            InputField(
              label: "이름",
              hint: "이름 입력",
              controller: ctrl.nameController,
            ),
            SizedBox(height: 20),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ctrl.isSaving.value ? null : ctrl.saveProfile,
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
                          "저장하기",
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
