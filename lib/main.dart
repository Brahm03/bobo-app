import 'package:bobo_app/colors/app_colors.dart';
import 'package:bobo_app/screens/onboarding_screen.dart';
import 'package:bobo_app/screens/test_screen.dart';
import 'package:get_storage/get_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_framework/responsive_framework.dart';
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
        builder: (context, child) => ResponsiveBreakpoints.builder(
          breakpoints: [
            Breakpoint(start: 0, end: 450, name: 'MOBILE'),
            Breakpoint(start: 451, end: 800, name: 'TABLET'),
            Breakpoint(start: 801, end: 1920, name: 'DESKTOP'),
            Breakpoint(start: 1921, end: double.infinity, name: '4K'),
          ],
          child: child!
        ),
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.light(primary: AppColors.primary),
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.dark(primary: AppColors.primary),
        ),
        themeMode: ThemeMode.light,
        home: TestScreen(),
      ),
    );
  }
}
