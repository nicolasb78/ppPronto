import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/paginas/selecao_nivel_atividade_page.dart';
import 'package:nutrimente/providers/hive_providers.dart';

class DetalhamentoUsuarioPage extends ConsumerStatefulWidget {
  const DetalhamentoUsuarioPage({super.key});

  @override
  ConsumerState<DetalhamentoUsuarioPage> createState() =>
      _DetalhamentoUsuarioPageState();
}

class _DetalhamentoUsuarioPageState
    extends ConsumerState<DetalhamentoUsuarioPage> {
  final _controllerIdade = TextEditingController();
  final _controllerAltura = TextEditingController();
  final _controllerPeso = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _cadastrar(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
      final box = ref.read(userBoxProvider);
      var userIndex = box.values.toList().indexWhere(
        (x) => x.email == emailUsuarioLogado,
      );
      var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

      user.idade = int.tryParse(_controllerIdade.text);
      user.altura = double.tryParse(_controllerAltura.text);
      user.pesoAtual = double.tryParse(_controllerPeso.text);
      user.pesoInicial = double.tryParse(_controllerPeso.text);

      await box.putAt(userIndex, user);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SelecaoNivelAtividadePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Faixa Etária')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Fale Um pouco sobre você:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color.fromARGB(255, 39, 74, 0),
                ),
              ),
              Padding(padding: EdgeInsets.all(8.0)),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                  return null;
                },
                controller: _controllerIdade,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  label: Text('Idade'),
                  labelStyle: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 42, 79, 0),
                  ),
                  border: OutlineInputBorder(borderSide: BorderSide()),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 57, 106, 0),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide()),
                ),
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 42, 79, 0),
                ),
              ),
              Padding(padding: EdgeInsets.all(8.0)),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                  return null;
                },
                controller: _controllerAltura,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^\d+\.?\d{0,2}$'),
                  ), // Allows only digits
                ],
                decoration: InputDecoration(
                  label: Text('Altura (0.00)'),
                  labelStyle: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 42, 79, 0),
                  ),
                  border: OutlineInputBorder(borderSide: BorderSide()),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 57, 106, 0),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide()),
                ),
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 42, 79, 0),
                ),
              ),
              Padding(padding: EdgeInsets.all(8.0)),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                  return null;
                },
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^\d+\.?\d{0,3}$'),
                  ), // Allows only digits
                ],
                controller: _controllerPeso,
                decoration: InputDecoration(
                  label: Text('Peso Atual (000.000)'),
                  labelStyle: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 42, 79, 0),
                  ),
                  border: OutlineInputBorder(borderSide: BorderSide()),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 57, 106, 0),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide()),
                ),
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 42, 79, 0),
                ),
              ),
              Padding(padding: EdgeInsets.all(8.0)),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _cadastrar(context),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color.fromARGB(81, 56, 106, 0),
                      border: Border.all(color: Color.fromARGB(81, 56, 106, 0)),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    height: 80,
                    width: MediaQuery.of(context).size.width,
                    child: Center(
                      child: Text(
                        'Cadastrar',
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
      ),
    );
  }
}
