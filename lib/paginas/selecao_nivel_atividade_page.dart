import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/paginas/selecao_objetivo_page.dart';
import 'package:nutrimente/providers/hive_providers.dart';

class SelecaoNivelAtividadePage extends ConsumerStatefulWidget {
  const SelecaoNivelAtividadePage({super.key});

  @override
  ConsumerState<SelecaoNivelAtividadePage> createState() =>
      _SelecaoNivelAtividadePageState();
}

class _SelecaoNivelAtividadePageState
    extends ConsumerState<SelecaoNivelAtividadePage> {
  Future<void> _selecionar(BuildContext context, String nivelAtividade) async {
    final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
    final box = ref.read(userBoxProvider);

    var userIndex = box.values.toList().indexWhere(
      (x) => x.email == emailUsuarioLogado,
    );

    var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

    user.nivelAtividadeFisica = nivelAtividade;

    await box.putAt(userIndex, user);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const SelecaoObjetivoPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Atividade Física')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Qual seu nível de atividade física?',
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
                onTap: () => _selecionar(context, 'nMtoAtivo'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(81, 56, 106, 0),
                    border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: 95,
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Não muito ativo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color.fromARGB(255, 39, 74, 0),
                        ),
                      ),
                      Text(
                        'Passa a maior parte do dia sentado.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color.fromARGB(255, 39, 74, 0),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selecionar(context, 'leveAtivo'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(81, 56, 106, 0),
                    border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: 95,
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Levemente ativo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color.fromARGB(255, 39, 74, 0),
                        ),
                      ),
                      Text(
                        'Passa boa parte do dia em pé.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color.fromARGB(255, 39, 74, 0),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selecionar(context, 'ativo'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(81, 56, 106, 0),
                    border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: 95,
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Ativo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color.fromARGB(255, 39, 74, 0),
                        ),
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        'Passa boa parte do dia fazendo alguma atividade física.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color.fromARGB(255, 39, 74, 0),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _selecionar(context, 'bastAtivo'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(81, 56, 106, 0),
                    border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  height: 95,
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Muito ativo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color.fromARGB(255, 39, 74, 0),
                        ),
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        'Passa a maior parte do dia fazendo alguma atividade física.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color.fromARGB(255, 39, 74, 0),
                        ),
                      ),
                    ],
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
