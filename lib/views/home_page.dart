import 'package:flutter/material.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomePage extends StatelessWidget {
  final HomeController ctrl = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final width = Get.width;
    final height = Get.height;

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text('안녕하세요, ${ctrl.userName.value}님')),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statBox('신청', ctrl.appliedCount),
                _statBox('진행중', ctrl.ongoingCount),
                _statBox('완료', ctrl.completedCount),
              ],
            ),
            SizedBox(height: height * 0.03),

            // Menu List
            _menuItem('내 정보', Icons.person, () {}),
            _menuItem('공지사항', Icons.campaign, () {}),
            _menuItem('FAQ', Icons.help_outline, () {}),
            _menuItem('약관 및 정책', Icons.policy, () {}),
            _menuItem('로그아웃', Icons.logout, () {}),
            _menuItem('캠페인 매칭', Icons.list_alt, () {
              Get.toNamed(Routes.campaign);
            }),
            _menuItem('내 정보', Icons.person, () {
              Get.toNamed(Routes.profile);
            }),
            _menuItem('비밀번호 설정', Icons.lock, () {
              Get.toNamed(Routes.password);
            }),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String title, RxInt value) {
    return Obx(
      () => Column(
        children: [
          Text(
            '${value.value}',
            style: TextStyle(
              fontSize: Get.width * 0.06,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(title),
        ],
      ),
    );
  }

  Widget _menuItem(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title, style: TextStyle(fontSize: Get.width * 0.045)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
