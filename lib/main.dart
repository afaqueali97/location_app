
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/utils/constants.dart';

import 'routes/route_management.dart';
import 'routes/screen_bindings.dart';
import 'utils/colors.dart';

// import 'utils/ssl_http_protocol.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
void main() async {
  ErrorWidget.builder = (FlutterErrorDetails details) => Scaffold(
    backgroundColor: Colors.white,
    body: Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          details.summary.name??'',
          style: TextStyle(
            fontSize: 16,
            color: kTextColor.withAlpha(200),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '${details.summary.value}',
          style: TextStyle(
            fontSize: 14,
            color: kTextColor.withAlpha(200),
          ),
        ),
      ],
    ),
  );
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  // HttpOverrides.global = new MyHttpOverrides();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    // statusBarIconBrightness: Brightness.dark
    // statusBarIconBrightness: Brightness.dark,// For Android (dark icons)
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      builder: (BuildContext context, Widget? child) {
        final MediaQueryData data = MediaQuery.of(context);
        return MediaQuery(
          data: data.copyWith(
            textScaleFactor:
            data.textScaleFactor > 1.2 ? 1.2 : data.textScaleFactor*1.05,
          ),
          child: child!,
        );
      },
      title: kAppName,
      initialRoute: kSplashScreenRoute,
      initialBinding: ScreensBindings(),
      getPages: RouteManagement.getPages(),
      theme: ThemeData(primarySwatch: Colors.indigo),
      debugShowCheckedModeBanner: false,
    );
  }
}


