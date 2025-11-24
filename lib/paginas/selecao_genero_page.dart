import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/paginas/detalhamento_usuario.dart';
import 'package:nutrimente/providers/hive_providers.dart';

class SelecaoGeneroPage extends ConsumerStatefulWidget {
  const SelecaoGeneroPage({super.key});

  @override
  ConsumerState<SelecaoGeneroPage> createState() => _SelecaoGeneroPageState();
}

class _SelecaoGeneroPageState extends ConsumerState<SelecaoGeneroPage> {
  @override
  Widget build(BuildContext context) {
    Future<void> _selecionar(BuildContext context, String genero) async {
      final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
      final box = ref.read(userBoxProvider);
      var userIndex = box.values.toList().indexWhere(
        (x) => x.email == emailUsuarioLogado,
      );
      var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

      user.genero = genero;
      await box.putAt(userIndex, user);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DetalhamentoUsuarioPage()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Gênero')),
      body: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Qual seu gênero:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color.fromARGB(255, 39, 74, 0),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selecionar(context, 'homem'),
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
                      'Homem',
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
                onTap: () => _selecionar(context, 'mulher'),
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
                      'Mulher',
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
                onTap: () => _selecionar(context, 'na'),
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
                      'Prefiro não informar',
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
