import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:facebook_lite/core/constants/app_colors.dart';
import 'package:facebook_lite/core/constants/app_strings.dart';
import 'package:facebook_lite/presentation/home/screen/home_screen.dart';

void main() {
  runApp(const FacebookLiteApp());
}

class FacebookLiteApp extends StatelessWidget {
  const FacebookLiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.dark(
          primary: AppColors.facebookPrimary,
          surface: AppColors.surfaceDark,
        ),
        scaffoldBackgroundColor: AppColors.backgroundDark,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundDark,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        splashColor: AppColors.facebookPrimary.withValues(alpha: 0.12),
        highlightColor: AppColors.facebookPrimary.withValues(alpha: 0.06),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
