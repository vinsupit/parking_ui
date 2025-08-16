import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:parking/routes/routemanager.dart';
import 'package:parking/routes/routes.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return  const MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: ParkingRoutes.splashscreen,
          onGenerateRoute: RouteManager.generateRoute,
        );
      },
    );
  }
}
