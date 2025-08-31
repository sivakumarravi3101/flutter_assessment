import 'package:flutter_application_1/views/campaign_detail_page.dart';
import 'package:flutter_application_1/views/campaign_list_page.dart';
import 'package:flutter_application_1/views/password_page.dart';
import 'package:flutter_application_1/views/permission_page.dart';
import 'package:flutter_application_1/views/profile_page.dart';
import 'package:get/get.dart';
import 'views/splash_page.dart';
import 'views/home_page.dart';

class Routes {
  static const splash = '/splash';
  static const home = '/home';
  static const campaign = '/campaign';
  static const profile = '/profile';
  static const password = '/password';
  static const campaignDetail = '/campaign_detail';
  static const permission = '/permission';

  static final pages = [
    GetPage(name: splash, page: () => SplashPage()),
    GetPage(name: home, page: () => HomePage()),
    GetPage(name: campaign, page: () => CampaignListPage()),
    GetPage(name: profile, page: () => ProfilePage()),
    GetPage(name: password, page: () => PasswordPage()),
    GetPage(name: campaignDetail, page: () => CampaignDetailPage()),
    GetPage(name: permission, page: () => const PermissionPage()),
  ];
}
