import 'package:flutter/material.dart';
import 'package:users_app/presentation/app_theme.dart';
import 'package:users_app/presentation/screens/user_list/user_list_screen.dart';

import 'core/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Users App',
      theme: AppTheme.lightTheme,
      home: const UserListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
