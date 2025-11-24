import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/modulos/modulo_home.dart';
import 'package:nutrimente/modulos/modulo_progresso.dart';
import 'package:nutrimente/modulos/modulo_receitas.dart';
import 'package:nutrimente/paginas/login_page.dart';
import 'package:nutrimente/providers/hive_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _indexSelecionado = 0;

  @override
  void initState() {
    final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
    final box = ref.read(userBoxProvider);
    super.initState();
  }

  final List<Widget> _paginas = const [
    ModuloHome(),
    ModuloReceitas(),
    ModuloProgresso(),
  ];

  final List<String> _nomePaginas = const ['Home', 'Receitas', 'Progresso'];

  void _onItemTapped(int index) {
    
    setState(() => _indexSelecionado = index);
  }

  Future<void> _logout(WidgetRef ref) async {
    ref.read(authProvider.notifier).state = false;
    final preferencias = await SharedPreferences.getInstance();
    await preferencias.remove('isLogged');

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text(_nomePaginas[_indexSelecionado]),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () => _logout(ref),
              ),
            ],
          ),
          body: _paginas[_indexSelecionado],
          bottomNavigationBar: BottomNavigationBar(
            selectedItemColor: Colors.green,
            unselectedItemColor: const Color.fromARGB(81, 56, 106, 0),
            currentIndex: _indexSelecionado,
            onTap: _onItemTapped,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.restaurant),
                label: "Receitas",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart),
                label: "Progresso",
              ),
            ],
          ),
        );
      },
    );
  }
}
