import 'package:clean_architecture_bloc_pattern/core/init_root/init_root.dart';
import 'package:clean_architecture_bloc_pattern/core/injection.dart';
import 'package:clean_architecture_bloc_pattern/core/router/router.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupInit();
  
  configureDependencies();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
