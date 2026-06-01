// ignore_for_file: unreachable_switch_case

import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:med_ex/features/auth/forget_password/presentation/create_new_password_screen.dart';
import 'package:med_ex/features/auth/forget_password/presentation/forget_password_screen.dart';
import 'package:med_ex/features/auth/forget_password/presentation/sucessfull_screen.dart';
import 'package:med_ex/features/auth/forget_password/presentation/verify_email_screen.dart';
import 'package:med_ex/features/auth/informed_consent/presentation/informet_consent_screen.dart';
import 'package:med_ex/features/auth/login/presentation/login_screen.dart';
import 'package:med_ex/features/auth/sign_up/presentation/sign_up_screen.dart';
import 'package:med_ex/features/auth/survey/presentation/survey_screen.dart';
import 'package:med_ex/features/daily_quest/presentation/quest_screen.dart';
import 'package:med_ex/features/home/presentation/correct_answer_screen.dart';
import 'package:med_ex/features/home/presentation/home_screen.dart';
import 'package:med_ex/features/home/presentation/notification_screen.dart';
import 'package:med_ex/features/home/presentation/quest_complete_screen.dart';
import 'package:med_ex/features/home/presentation/todays_quest_screen.dart';
import 'package:med_ex/features/home/presentation/wrong_answer_screen.dart';
import 'package:med_ex/features/leaderboard/presentation/leaderboard_screen.dart';
import 'package:med_ex/features/onboarding/presentation/onboarding_screen.dart';
import 'package:med_ex/features/settings/presentation/change_password_screen.dart';
import 'package:med_ex/features/settings/presentation/help_support_screen.dart';
import 'package:med_ex/features/settings/presentation/notificaiton_screen.dart';
import 'package:med_ex/features/settings/presentation/personal_information_screen.dart';
import 'package:med_ex/features/settings/presentation/privacy_policy_screen.dart';
import 'package:med_ex/features/settings/presentation/quest_preferance_screen.dart';
import 'package:med_ex/features/settings/presentation/security_screen.dart';
import 'package:med_ex/features/settings/presentation/settings_screen.dart';
import 'package:med_ex/features/statistics/presentation/statistics_screen.dart';
import 'package:med_ex/navigation_screen.dart';

// import 'package:suresh_dhriti_app/features/home/presentation/home_notification_userdetails_screen.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  //================== auth =================
  static const String signupScreen = '/SignupScreen';
  static const String loginScreen = '/loginScreen';
  static const String forgetpasswordScreen = '/forgetpasswordScreen';
  static const String informedConsentScreen = '/informedConsentScreen';
  static const String forgetPasswordScreen = '/forgetPasswordScreen';
  static const String verifyEmailScreen = '/verifyEmailScreen';
  static const String createNewPasswordScreen = '/createNewPasswordScreen';
  static const String sucessfullScreen = '/sucessfullScreen';
  static const String surveyScreen = '/surveyScreen';

  //================== onboarding ================s
  static const String onboardingScreen = '/onboardingScreen';

  // ==================== navigation ========================
  static const String navigationScreen = '/navigationScreen';

  //================= home =============================
  static const String homeScreen = '/homeScreen';
  static const String todaysQuestScreen = '/todaysQuestScreen';
  static const String correctAnswerScreen = '/correctAnswerScreen';
  static const String wrongAnswerScreen = '/wrongAnswerScreen';
  static const String questCompleteScreen = '/questCompleteScreen';
  static const String homenotificationScreen = '/homenotificationScreen';

  //=================== quest ======================
  static const String questScreen = '/questScreen';

  //====================  leaderboard ==================
  static const String leaderboardScreen = '/leaderboardScreen';

  //====================== statistics ====================
  static const String statisticsScreen = '/statisticsScreen';

  //======================= settings =========================
  static const String settingsScreen = '/settingsScreen';
  static const String personalInformationScreen = '/personalInformationScreen';
  static const String questPrefenceScreen = '/questPrefenceScreen';
  static const String privacyPoliceyScreen = '/privacyPoliceyScreen';
  static const String notificationScreen = '/notificationScreen';
  static const String helpsuppotScreen = '/helpsuppotScreen';
  static const String securityScreen = '/securityScreen';
  static const String changePasswordScreen = '/changePasswordScreen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboardingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: OnboardingScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const OnboardingScreen(),
              );

      case Routes.signupScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: SignUpScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const SignUpScreen());

      case Routes.loginScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: LoginScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const LoginScreen());

      case Routes.informedConsentScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: InformetConsentScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const InformetConsentScreen(),
              );

      case Routes.forgetPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: ForgetPasswordScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const ForgetPasswordScreen(),
              );

      case Routes.verifyEmailScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: VerifyEmailScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const VerifyEmailScreen(),
              );

      case Routes.createNewPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: CreateNewPasswordScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const CreateNewPasswordScreen(),
              );

      case Routes.sucessfullScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: SucessfullScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const SucessfullScreen(),
              );

      case Routes.homeScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: HomeScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const HomeScreen());

      // case Routes.navigationScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: const ScreenTitle(widget: NavigationScreen()),
      //           settings: settings,
      //         )
      //       : CupertinoPageRoute(
      //           builder: (context) => const NavigationScreen(),
      //         );

      case Routes.questScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: QuestScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const QuestScreen());

      case Routes.leaderboardScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: LeaderboardScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const LeaderboardScreen(),
              );

      case Routes.statisticsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: StatisticsScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const StatisticsScreen(),
              );

      case Routes.settingsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: SettingsScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const SettingsScreen());

      case Routes.surveyScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: SurveyScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const SurveyScreen());

      case Routes.todaysQuestScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: TodaysQuestScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const TodaysQuestScreen(),
              );

      case Routes.correctAnswerScreen:
        final args = settings.arguments as Map<String, dynamic>?;

        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ScreenTitle(widget: CorrectAnswerScreen.fromArgs(args)),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => CorrectAnswerScreen.fromArgs(args),
              );

      case Routes.wrongAnswerScreen:
        final args = settings.arguments as Map<String, dynamic>?;

        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ScreenTitle(widget: WrongAnswerScreen.fromArgs(args)),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => WrongAnswerScreen.fromArgs(args),
              );
      case Routes.questCompleteScreen:
        final args = settings.arguments as Map<String, dynamic>?;

        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ScreenTitle(widget: QuestCompleteScreen.fromArgs(args)),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => QuestCompleteScreen.fromArgs(args),
              );

      case Routes.homenotificationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: NotificationsScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const NotificationsScreen(),
              );

      case Routes.changePasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: ChangePasswordScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const ChangePasswordScreen(),
              );

      case Routes.helpsuppotScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: HelpSupportScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const HelpSupportScreen(),
              );

      case Routes.notificationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: NotificaitonScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const NotificaitonScreen(),
              );

      case Routes.personalInformationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: PersonalInformationScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const PersonalInformationScreen(),
              );

      case Routes.privacyPoliceyScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: PrivacyPolicyScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const PrivacyPolicyScreen(),
              );

      case Routes.questPrefenceScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: QuestPreferanceScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const QuestPreferanceScreen(),
              );

      case Routes.securityScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ScreenTitle(widget: SecurityScreen()),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const SecurityScreen());

      case Routes.navigationScreen:
        final args = settings.arguments as Map<String, dynamic>?;

        final pageNum = args?['pageNum'] as int? ?? 0;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: NavigationScreen(pageNum: pageNum),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => NavigationScreen(pageNum: pageNum),
              );

      default:
        return null;
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 1),
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return widget;
            },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              return FadeTransition(
                opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
                child: child,
              );
            },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
