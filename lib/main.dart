import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'models/student_model.dart';
import 'view/login_screen.dart';
import 'view/home_screen.dart';
import 'services/auth_service.dart';
import 'constants/app_theme.dart';
import 'providers.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(StudentModelAdapter());
  final authService = AuthService();
  await authService.init();
  if (authService.isLoggedIn) {
     await Hive.openBox<StudentModel>(authService.currentUserBox);
  }
  runApp(
    MultiProvider(
      providers: AppProviders.providers,
      child: MyApp(isLoggedIn: authService.isLoggedIn),
    ),
  );
}
class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student App',
      theme: AppTheme.lightTheme,
      home: isLoggedIn ?  HomeScreen() :  LoginScreen(),
    );
  }
}
