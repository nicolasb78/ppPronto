import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nutrimente/entidades/user.dart';
import 'package:nutrimente/paginas/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(UserAdapter());
  await Hive.openBox<User>('users');

  final preferencias = await SharedPreferences.getInstance();
  final estaLogado = preferencias.getBool('estaLogado') ?? false;
  final emailUsuarioLogado = preferencias.getString('emailUsuarioLogado') ?? '';
  final usuarioLogado = preferencias.get('usuarioLogado');

  runApp(
    ProviderScope(
      overrides: [
        authProvider.overrideWith((ref) => estaLogado),
        emailUsuarioLogadoProvider.overrideWith((ref) => emailUsuarioLogado),
        usuarioLogadoProvider.overrideWith((ref) => usuarioLogado as User?),
      ],
      child: const MyApp(),
    ),
  );
}

final authProvider = StateProvider<bool>((ref) => false);
final emailUsuarioLogadoProvider = StateProvider((ref) => '');
final usuarioLogadoProvider = StateProvider<User?>((ref) => null);

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Riverpod App',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Color(0xfffdf7e2),
        appBarTheme: AppBarTheme(color: Color.fromARGB(255, 213, 207, 186)),
        primaryColor: Color.fromARGB(255, 213, 207, 186),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Color(0xfffdf7e2),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: TextStyle(fontSize: 12.0),
          elevation: 8.0,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedIconTheme: IconThemeData(size: 28.0),
          unselectedIconTheme: IconThemeData(size: 22.0),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
