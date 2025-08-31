import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_bindings.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MY FLYN',
      initialRoute: Routes.splash,
      getPages: Routes.pages,
      initialBinding: AppBindings(),
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto', // or custom font if Figma specifies
      ),
    );
  }
}
