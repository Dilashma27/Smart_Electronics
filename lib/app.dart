import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/pages/userdashboard_page.dart';
import 'package:smart_electronics/theme/app_theme.dart';


class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Electronics',
      theme: AppTheme.lightTheme,
      home: const UserdashboardPage(),
      // routes : {
      //   '/login':(context) => const LoginPage(),
      // }
    );
  }
}