import 'package:ellado_mogprog/screens/detail_screen.dart';
import 'package:ellado_mogprog/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';

import '/screens/home_screen.dart';
import '/screens/newsfeed_screen.dart';
import '/screens/register_screen.dart';
import '/screens/profile_screen.dart';
import '/screens/splash_screen.dart';

void main() => runApp(const ElladoFacebook());

class ElladoFacebook extends StatelessWidget {
  const ElladoFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(412, 715),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp(
            color: Colors.white,
            debugShowCheckedModeBanner: false,
            title: 'Facebook Replication',
            initialRoute: '/splash',
            routes: {
              '/home': (context) => const HomeScreen(),
              '/newsfeed': (context) => const NewsFeedScreen(),
              '/login': (context) => const LoginScreen(),
              '/register': (context) => const RegisterScreen(),
              '/profile': (context) => const ProfileScreen(),
              '/splash': (context) => const SplashScreen(),
            },
          );
        },
      ),
    );
  }
}