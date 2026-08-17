import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_lesson_2/home/home_cubit.dart';
import 'package:todo_lesson_2/home/home_page.dart';
import 'package:todo_lesson_2/onboarding/onboarding_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final isDarkTheme = preferences.getBool('isDarkTheme') ?? false;
  final isOnboardingViewed = preferences.getBool(OnboardingPage.preferenceKey) ?? false;
  runApp(MyApp(
    isDarkTheme: isDarkTheme,
    isOnboardingViewed: isOnboardingViewed,
  ));
}

class MyApp extends StatefulWidget {
  final bool isDarkTheme;
  final bool isOnboardingViewed;

  const MyApp({
    super.key,
    required this.isDarkTheme,
    required this.isOnboardingViewed,
  });

  @override
  State<StatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool _isDarkTheme;
  late bool _isOnboardingViewed;
  final HomeCubit cubit = HomeCubit();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _isDarkTheme = widget.isDarkTheme;
    _isOnboardingViewed = widget.isOnboardingViewed;
  }
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      home: _isOnboardingViewed
          ? BlocProvider(
              create: (_) => cubit,
              child: MyHomePage(
                cubit: cubit,
                isDarkTheme: _isDarkTheme,
                onThemeChanged: changeTheme,
              ),
            )
          : OnboardingPage(onFinished: finishOnboarding),
    );
  }

  void changeTheme(bool value) {
    setState(() {
      _isDarkTheme = value;
    });
  }

  void finishOnboarding() {
    setState(() {
      _isOnboardingViewed = true;
    });
  }
}
