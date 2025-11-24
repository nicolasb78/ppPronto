import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/paginas/home_page.dart';
import 'package:nutrimente/providers/hive_providers.dart';

class SelecaoObjetivoPage extends ConsumerStatefulWidget {
  const SelecaoObjetivoPage({super.key});

  @override
  ConsumerState<SelecaoObjetivoPage> createState() =>
      _SelecaoObjetivoPageState();
}

class _SelecaoObjetivoPageState extends ConsumerState<SelecaoObjetivoPage> {

  Future<void> _selecionar(BuildContext context, String objetivo) async {
    final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
    final box = ref.read(userBoxProvider);
    
    var userIndex = box.values.toList().indexWhere(
      (x) => x.email == emailUsuarioLogado,
    );
    var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

    user.objetivo = objetivo;
    await box.putAt(userIndex, user);

    ref.read(usuarioLogadoProvider.notifier).state = user;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Objetivos')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Qual seu objetivo?'),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selecionar(context, 'ganharPeso'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(81, 56, 106, 0),
                    border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                    child: Text(
                      'Ganhar peso',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 39, 74, 0),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selecionar(context, 'perderPeso'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(81, 56, 106, 0),
                    border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                    child: Text(
                      'Perder Peso',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 39, 74, 0),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selecionar(context, 'manterPeso'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(81, 56, 106, 0),
                    border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                    child: Text(
                      'Manter peso',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 39, 74, 0),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selecionar(context, 'ganharMassa'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(81, 56, 106, 0),
                    border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                    child: Text(
                      'Ganhar Massa Muscular',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 39, 74, 0),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
