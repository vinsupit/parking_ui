import 'package:flutter/material.dart';
import 'package:parking/screens/splashscreen/ui/splash%20screen.dart';
import 'package:parking/screens/vehicles/auto/ui/auto%20details.dart';
import 'package:parking/screens/vehicles/bike/ui/bike%20details.dart';
import 'package:parking/screens/vehicles/bus/ui/bus%20details.dart';
import 'package:parking/screens/vehicles/car/ui/car%20details.dart';
import 'package:parking/screens/vehicles/total%20vehicle/ui/total%20vehicles%20count.dart';
import 'package:parking/screens/vehicles/van/ui/van%20details.dart';
import '../screens/authentication/ui/login screen.dart';
import '../screens/dashboard/ui/dashboard screen.dart';
import 'routes.dart';

class InstantPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  InstantPageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return child;
          },
        );
}

class RouteManager {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case ParkingRoutes.splashscreen:
        return InstantPageRoute(page: const SplashScreen());
      case ParkingRoutes.loginscreen:
        return InstantPageRoute(page: const LoginScreen());
      case ParkingRoutes.dashboardscreen:
        return InstantPageRoute(page: const DashboardScreen());
      case ParkingRoutes.vehiclescount:
        return InstantPageRoute(page: const TotalVehicleCount());
      case ParkingRoutes.bikedetails:
        return InstantPageRoute(page: const BikeDetails());
      case ParkingRoutes.autodetails:
        return InstantPageRoute(page: const AutoDetails());
      case ParkingRoutes.cardetails:
        return InstantPageRoute(page: const CarDetails());
      case ParkingRoutes.vandetails:
        return InstantPageRoute(page: const VanDetails());
      case ParkingRoutes.busdetails:
        return InstantPageRoute(page: const BusDetails());

      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Unknown Route')),
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
