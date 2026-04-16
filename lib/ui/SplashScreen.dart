import 'package:flutter/material.dart';
import '../routes/app_routes.dart';
import '../utils/user_data_prefs.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> iconOpacity;


  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 5000),
    );

    iconOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();

    _navigateAndInit();
  }

  Future<void> _navigateAndInit() async {
    await Future.delayed(const Duration(milliseconds: 5000));

    final token = await UserPrefsHelper.getAuthToken();
    if (!mounted) return;

     if (token == null || token.isEmpty )
    {
      Navigator.pushReplacementNamed(context, AppRoutes.login);

    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.2,
            colors: [Color(0xFFDF5A4A), Color(0xFFCC2C1F), Color(0xFFB31217)],
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: iconOpacity,
            child: Image.asset(
              'assets/images/pngs/logo1.png',
              width: 100,
              height: 90,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}