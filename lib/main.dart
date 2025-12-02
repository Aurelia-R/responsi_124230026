import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:responsi_124230026/Controllers/auth_controller.dart';
import 'package:responsi_124230026/Models/movie_model.dart';
import 'package:responsi_124230026/Views/login_views.dart';
import 'package:responsi_124230026/Views/main_views.dart';
import 'package:responsi_124230026/Views/register_views.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MovieModelAdapter());

  await Hive.openBox<MovieModel>('wishlistBox');

  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

enum LaunchStage { register, login, home }

class _MainAppState extends State<MainApp> {
  late Future<LaunchStage> _launchStageFuture;

  @override
  void initState() {
    super.initState();
    _refreshStage();
  }

  void _refreshStage() {
    setState(() {
      _launchStageFuture = _determineStage();
    });
  }

  Future<LaunchStage> _determineStage() async {
    final auth = AuthController();
    final hasCreds = await auth.hasCredentials();

    if (!hasCreds) {
      return LaunchStage.register;
    }

    final isLoggedIn = await auth.isLoggedIn();
    return isLoggedIn ? LaunchStage.home : LaunchStage.login;
  }

  Future<void> _handleRegistered() async {
    _refreshStage();
  }

  Future<void> _handleLoggedIn() async {
    setState(() {
      _launchStageFuture = Future.value(LaunchStage.home);
    });
  }

  Future<void> _handleLogout() async {
    final auth = AuthController();
    await auth.logout();
    _refreshStage();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: FutureBuilder<LaunchStage>(
        future: _launchStageFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (snapshot.hasError) {
            return Scaffold(
              body: Center(child: Text('Error: ${snapshot.error}')),
            );
          }

          switch (snapshot.data) {
            case LaunchStage.home:
              return MainViews(onLogout: _handleLogout);
            case LaunchStage.login:
              return LoginViews(onLoggedIn: _handleLoggedIn);
            case LaunchStage.register:
            default:
              return RegisterViews(onRegistered: _handleRegistered);
          }
        },
      ),
    );
  }
}
