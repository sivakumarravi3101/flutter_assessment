// lib/views/permission_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/home_page.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../routes.dart';

class PermissionPage extends StatelessWidget {
  const PermissionPage({super.key});

  Future<void> _requestPermissions(BuildContext context) async {
    // Request multiple permissions
    final statuses = await [
      Permission.camera,
      Permission
          .photos, // iOS alternative to storage; you can request storage if needed
      Permission.storage, // Android
      Permission.locationWhenInUse,
    ].request();

    // If any permanently denied -> offer to open app settings
    final permanentlyDenied = statuses.values.any((s) => s.isPermanentlyDenied);
    final denied = statuses.values.any((s) => s.isDenied);

    if (permanentlyDenied) {
      // show dialog with option to open settings
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('권한이 차단됨'),
          content: const Text('일부 권한이 시스템에서 차단되었습니다. 설정에서 권한을 허용해주세요.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () {
                openAppSettings();
                Navigator.of(context).pop();
              },
              child: const Text('설정으로 이동'),
            ),
          ],
        ),
      );
      return;
    }

    if (denied) {
      // Some denied but not permanently. Ask user to allow again
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('모든 권한을 허용해야 계속 진행할 수 있습니다.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // All granted
    Get.offAllNamed(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.security, size: 100, color: Colors.deepPurple),
              const SizedBox(height: 20),
              const Text(
                "권한 허용이 필요합니다",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                "앱을 사용하기 위해 카메라, 저장소, 위치 권한이 필요합니다.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _PermissionIcon(icon: Icons.camera_alt, label: "카메라"),
                  _PermissionIcon(icon: Icons.folder, label: "저장소"),
                  _PermissionIcon(icon: Icons.location_on, label: "위치"),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _requestPermissions(context);
                    navigator!.push(
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    "권한 허용",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _PermissionIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  const _PermissionIcon({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.deepPurple.shade50,
          child: Icon(icon, size: 32, color: Colors.deepPurple),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
