import 'package:bobo_app/colors/app_colors.dart';
import 'package:bobo_app/screens/onboarding_screen.dart';
import 'package:get_storage/get_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

void main() async {
  await GetStorage.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.light(primary: AppColors.primary),
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.dark(primary: AppColors.primary),
        ),
        themeMode: ThemeMode.light,
        home: OnboardingScreen(),
      ),
    );
  }
}
