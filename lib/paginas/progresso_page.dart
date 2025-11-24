import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/entidades/user.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/providers/hive_providers.dart';

class ProgressoPage extends ConsumerStatefulWidget {
  const ProgressoPage({super.key});

  @override
  ConsumerState<ProgressoPage> createState() => _ProgressoPageState();
}

class _ProgressoPageState extends ConsumerState<ProgressoPage> {
  var _pesoFoco = 0.0;
  var _pesoInicial = 0.0;
  var _pesoAtual = 0.0;
  var _pesoRestante = 0.00;
  var _percentual = 0.00;
  var _textoRestante = "Restantes";
  final _pesoController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _pesoFoco = ref.read(usuarioLogadoProvider)?.pesoFoco ?? 0.00;
    _pesoInicial = ref.read(usuarioLogadoProvider)?.pesoInicial ?? 0.00;
    _pesoAtual =
        (ref.read(usuarioLogadoProvider)?.pesoAtual ??
            ref.read(usuarioLogadoProvider)?.pesoInicial) ??
        0.00;
    if (_pesoAtual > _pesoFoco) {
      _textoRestante = "A mais do que o peso do Objetivo.";
    }

    if (_pesoAtual == _pesoFoco) {
      _textoRestante = "Objetivo atingido, parabéns!.";
    }
    _pesoAtual > _pesoFoco ? "A mais do que o peso do Objetivo." : "Restantes";
    _calculaPesoRestante();
    _calculaPercentual(_pesoFoco, _pesoAtual);
    super.initState();
  }

  void _calculaPesoRestante() {
    if (_pesoAtual > _pesoFoco) {
      _pesoRestante = _pesoAtual - _pesoFoco;
    } else {
      _pesoRestante = _pesoFoco - _pesoAtual;
    }
  }

  Future<void> _salvarPesoAtual() async {
    if (_formKey.currentState!.validate()) {
      final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);

      final box = ref.read(userBoxProvider);
      var userIndex = box.values.toList().indexWhere(
        (x) => x.email == emailUsuarioLogado,
      );
      var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

      user.pesoAtual = double.tryParse(_pesoController.text);

      await box.putAt(userIndex, user);

      ref.read(usuarioLogadoProvider.notifier).state = null;
      ref.read(usuarioLogadoProvider.notifier).state = user;

      setState(() {
        _pesoFoco = ref.read(usuarioLogadoProvider)?.pesoFoco ?? 0.00;
        _pesoInicial = ref.read(usuarioLogadoProvider)?.pesoInicial ?? 0.00;
        _pesoAtual =
            ref.read(usuarioLogadoProvider)?.pesoAtual ??0.00;

        _calculaPesoRestante();
        _calculaPercentual(_pesoFoco, _pesoAtual);
        if (_pesoAtual > _pesoFoco) {
          _textoRestante = "A mais do que o peso do Objetivo.";
        }

        if (_pesoAtual == _pesoFoco) {
          _textoRestante = "Objetivo atingido, parabéns!.";
        }

         if (_pesoAtual < _pesoFoco) {
          _textoRestante = "Restantes";
        }
      });
    }
  }

  void _calculaPercentual(double valorCoparado, double valorComparador) {
    var percentual = (100 * valorComparador) / valorCoparado;
    
    _percentual = percentual > 100 ? 10.0 : percentual / 100;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Progresso')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Visibility(
            visible: _pesoFoco == 0.00,
            child: Text(
              "Não foi definido o objetivo de peso, na telas objetivos.",
              style: TextStyle(fontSize: 36),
              textAlign: TextAlign.center,
            ),
          ),
          Visibility(
            visible: _pesoFoco != 0.00,
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.only(left: 24, right: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("${_pesoRestante} Kg", style: TextStyle(fontSize: 36)),
                    Text(
                      _textoRestante,
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    LinearProgressIndicator(
                      minHeight: 20,
                      value: _percentual,
                      color:
                          _pesoAtual > _pesoFoco
                              ? Colors.red
                              : Color.fromARGB(255, 57, 106, 0),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _pesoAtual > _pesoFoco
                            ? Colors.red
                            : Color.fromARGB(255, 57, 106, 0),
                      ),
                      backgroundColor: Color.fromARGB(255, 213, 207, 186),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${_pesoInicial} kg",
                          style: TextStyle(fontSize: 8),
                        ),
                        Text("${_pesoFoco} kg", style: TextStyle(fontSize: 8)),
                      ],
                    ),
                    Text("Atual ${_pesoAtual}", style: TextStyle(fontSize: 16)),
                    Padding(padding: const EdgeInsets.only(bottom: 8)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          child: TextFormField(
                            controller: _pesoController,
                            keyboardType: TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d+\.?\d{0,3}$'),
                              ), // Allows only digits
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor preencha o campo';
                              }
                            },
                            decoration: InputDecoration(
                              label: Text(
                                'Peso Atual (000.0)',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color.fromARGB(255, 57, 106, 0),
                                ),
                              ),
                              labelStyle: TextStyle(fontSize: 16),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color.fromARGB(255, 57, 106, 0),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(),
                              ),
                            ),
                            style: TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 42, 79, 0),
                            ),
                          ),
                        ),
                        Padding(padding: const EdgeInsets.only(left: 4)),
                        Container(
                          color: Color.fromARGB(255, 57, 106, 0),
                          height: 60,
                          width: 60,
                          child: Center(
                            child: IconButton(
                              onPressed: () => _salvarPesoAtual(),
                              icon: Icon(
                                Icons.check,
                                size: 40,
                                color: Color(0xfffdf7e2),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
