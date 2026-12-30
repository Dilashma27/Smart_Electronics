import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/pages/login_page.dart';
import 'package:smart_electronics/pages/splash_page.dart';
import 'package:smart_electronics/theme/app_theme.dart';


class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Electronics',
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
      routes : {
        '/login':(context) => const LoginPage(),
      }
    );
  }
}