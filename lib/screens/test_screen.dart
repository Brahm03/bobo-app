import 'package:bobo_app/widgets/onboarding_body.dart';
import 'package:bobo_app/widgets/test_view_mobile.dart';
import 'package:bobo_app/widgets/test_view_tablet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class TestScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  late DeviceType deviceType;

  void qurilmaniTekshirish() {
    final screenWidth = MediaQuery.sizeOf(context).width;
    // * ekrangi hajmi width
    if (screenWidth > 800 && screenWidth <= 1920) {
      deviceType = DeviceType.desktop;
    } else if (screenWidth > 450 && screenWidth <= 800) {
      deviceType = DeviceType.tablet;
    } else if (screenWidth > 1920) {
      deviceType = DeviceType.monitor;
    } else {
      deviceType = DeviceType.mobile;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((v) {
      qurilmaniTekshirish();
      setState(() {
        
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Visibility(
        visible: deviceType == DeviceType.mobile,
        child: FilledButton(onPressed: () {}, child: Text('Show more')),
      ),
      body: Builder(
        builder: (context) {
          if (deviceType == DeviceType.mobile) {
            return TestViewMobile();
          } else {
            return TestViewTablet();
          }
        },
      ),
    );
  }
}
