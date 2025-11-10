import 'package:flutter/material.dart';
import 'package:to_do_flutter/app/core/routes/constants_routes.dart';

import 'package:to_do_flutter/app/core/theme/app_colors.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  void _navigateToHome() {
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushNamed(context, HOME_ROUTE);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SizedBox.expand(
        child: Center(
          child: Text(
            'To Do List',
            style: TextStyle(color: AppColors.white, fontSize: 22),
          ),
        ),
      ),
    );
  }
}
