import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_flutter/app/core/di/injection_container.dart';
import 'package:to_do_flutter/app/core/routes/app_router.dart';
import 'package:to_do_flutter/app/core/routes/constants_routes.dart';
import 'package:to_do_flutter/app/core/theme/app_colors.dart';
import 'package:to_do_flutter/app/presentation/home/bloc/home_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(
          create: (context) => sl<HomeBloc>()..add(GetTasksEvent()),
        ),
      ],
      child: MaterialApp(
        title: 'ToDo',
        theme: ThemeData(primaryColor: AppColors.primaryColor),
        debugShowCheckedModeBanner: false,
        routes: AppRouter.routes,
        initialRoute: SPLASH_ROUTE,
      ),
    );
  }
}
