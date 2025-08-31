import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/campagin_detail_controller.dart';
import 'package:get/get.dart';

class CampaignDetailPage extends StatelessWidget {
  final CampaignDetailController ctrl =
      CampaignDetailController.fromArguments();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(ctrl.title, style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: ctrl.imageUrl.startsWith("http")
                  ? Image.network(ctrl.imageUrl, fit: BoxFit.cover)
                  : Image.asset(ctrl.imageUrl, fit: BoxFit.cover),
            ),
            SizedBox(height: 16),
            Text(
              ctrl.title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: -8,
              children: ctrl.tags
                  .map(
                    (tag) => Chip(
                      label: Text(tag),
                      backgroundColor: Colors.deepPurple.shade50,
                      labelStyle: TextStyle(color: Colors.deepPurple),
                      visualDensity: VisualDensity.compact,
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 20),
            Text(ctrl.desc, style: TextStyle(fontSize: 16, height: 1.5)),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Get.snackbar(
                    "신청 완료",
                    "캠페인에 신청했습니다!",
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                ),
                child: Text("신청하기", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
