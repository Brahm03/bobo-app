import 'package:bobo_app/colors/app_colors.dart';
import 'package:bobo_app/screens/onboarding_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: AppColors.primary
        )
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.dark(
          primary: AppColors.primary
        )
      ),
      themeMode: ThemeMode.light,
      home: OnboardingScreen(),
    );
  }
}
