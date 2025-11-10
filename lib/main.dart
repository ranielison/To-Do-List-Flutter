import 'package:flutter/material.dart';
import 'package:to_do_flutter/app/app.dart';
import 'package:to_do_flutter/app/core/di/injection_container.dart' as di;
import 'package:localstorage/localstorage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initLocalStorage();

  await di.init();

  runApp(const App());
}
