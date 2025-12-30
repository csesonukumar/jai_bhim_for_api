import 'package:get/get.dart';
import 'package:jai_bhim_again/modules/home/home_binding.dart';
import 'package:jai_bhim_again/modules/home/home_view.dart';
import 'package:jai_bhim_again/modules/onboarding_view.dart';
import 'package:jai_bhim_again/modules/otp/otp_binding.dart';
import 'package:jai_bhim_again/modules/otp/otp_view.dart';
import 'package:jai_bhim_again/modules/profile_setup.dart';
import 'package:jai_bhim_again/modules/splash/splash_binding.dart';
import 'package:jai_bhim_again/modules/user_profile/user_binding.dart';
import 'package:jai_bhim_again/modules/user_profile/user_profile.dart';
import 'package:jai_bhim_again/modules/vip_view.dart';
import '../modules/login/login_binding.dart';
import '../modules/login/login_view.dart';
import '../modules/splash/splash_view.dart';
import 'app_routes.dart';

class AppPages{

  static const splash = Routes.splash;
  static const onboarding = Routes.onboarding;
  static const login = Routes.login;
  static const otp = Routes.otp;
  static const home = Routes.home;
  static const userProfile = Routes.userProfile;
  static const vip = Routes.vip;
  static const profileSetup = Routes.profileSetup;

  static final routes = [

    GetPage(name: splash, page: () => SplashView(),binding: SplashBinding()),
    GetPage(name: onboarding, page: () => OnboardingView(),),
    GetPage(name: login, page: () => LoginView(),binding: LoginBinding()),
    GetPage(name: otp, page: () => OtpView(),binding: OtpBinding()),
    GetPage(name: home, page: () => HomeView(),binding: HomeBinding()),
    GetPage(name: userProfile, page: ()=> UserProfile(),binding: UserBinding()),
    GetPage(name: vip, page: ()=> VipView()),
    GetPage(name: profileSetup, page: ()=> ProfileSetup()),
  ];
}