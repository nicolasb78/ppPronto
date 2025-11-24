import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/providers/hive_providers.dart';

class ObjetivosPage extends ConsumerStatefulWidget {
  const ObjetivosPage({super.key});

  static const List<DropdownMenuEntry> _listFocos = [
    DropdownMenuEntry(value: 'perderPeso', label: 'Perder Peso'),
    DropdownMenuEntry(value: 'ganharPeso', label: 'Ganhar Peso'),
    DropdownMenuEntry(value: 'manterPeso', label: 'Manter Peso'),
    DropdownMenuEntry(value: 'ganharMassa', label: 'Ganhar Massa'),
  ];

  static const List<DropdownMenuEntry> _listIdade = [
    DropdownMenuEntry(value: '18A24', label: '18 - 24'),
    DropdownMenuEntry(value: '25A40', label: '25 - 40'),
    DropdownMenuEntry(value: '41A60', label: '41 - 60'),
    DropdownMenuEntry(value: '60+', label: '60 +'),
  ];

  static const List<DropdownMenuEntry> _listAtividade = [
    DropdownMenuEntry(value: 'nMtoAtivo', label: 'Não Muito Ativo'),
    DropdownMenuEntry(value: 'leveAtivo', label: 'Levemente Ativo'),
    DropdownMenuEntry(value: 'ativo', label: 'Ativo'),
    DropdownMenuEntry(value: 'bastAtivo', label: 'BastanteAtivo'),
  ];

  @override
  ConsumerState<ObjetivosPage> createState() => _ObjetivosPageState();
}

class _ObjetivosPageState extends ConsumerState<ObjetivosPage> {
  String? _foco;
  String? _idade;
  double? _pesoInicial;
  double? _focoPeso;
  String? _nivelAtividadeFisica;
  final _idadeController = TextEditingController();
  final _pesoAtualController = TextEditingController();
  final _pesoFocoController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _foco = ref.read(usuarioLogadoProvider)?.objetivo;
    _pesoInicial = ref.read(usuarioLogadoProvider)?.pesoAtual;
    _focoPeso = ref.read(usuarioLogadoProvider)?.pesoFoco;
    _idade = ref.read(usuarioLogadoProvider)?.idade.toString();
    _idadeController.text = _idade ?? '';
    _pesoAtualController.text = _pesoInicial?.toString() ?? '';
    _pesoFocoController.text = _focoPeso?.toString() ?? '';
    _nivelAtividadeFisica =
        ref.read(usuarioLogadoProvider)?.nivelAtividadeFisica;
    super.initState();
  }

  Future<void> _cadastrar(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);

      final box = ref.read(userBoxProvider);
      var userIndex = box.values.toList().indexWhere(
        (x) => x.email == emailUsuarioLogado,
      );
      var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

      user.objetivo = _foco;
      user.pesoAtual = double.tryParse(_pesoAtualController.text);
      user.pesoFoco = double.tryParse(_pesoFocoController.text);
      user.idade = int.tryParse(_idadeController.text);
      user.nivelAtividadeFisica = _nivelAtividadeFisica;

      await box.putAt(userIndex, user);

      ref.read(usuarioLogadoProvider.notifier).state = null;
      ref.read(usuarioLogadoProvider.notifier).state = user;
      setState(() {
        Navigator.of(context).pop(); 
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Objetivos')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              DropdownMenu(
                width: MediaQuery.of(context).size.width,
                initialSelection: _foco,
                label: Text(
                  'Objetivo',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 42, 79, 0),
                  ),
                ),
                onSelected:
                    (value) => {
                      setState(() {
                        _foco = value;
                      }),
                    },
                textStyle: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 42, 79, 0),
                ),
                dropdownMenuEntries: ObjetivosPage._listFocos,
                inputDecorationTheme: const InputDecorationTheme(
                  border: OutlineInputBorder(), // Borda padrão
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 57, 106, 0),
                    ),
                  ),
                ),
              ),
              Padding(padding: const EdgeInsets.only(top: 16)),
              TextFormField(
                controller: _idadeController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                },
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^[1-9]\d{0,2}$'),
                  ), // Allows only digits
                ],
                decoration: InputDecoration(
                  label: Text(
                    'Idade',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 57, 106, 0),
                    ),
                  ),
                  labelStyle: TextStyle(fontSize: 16),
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
              Padding(padding: const EdgeInsets.only(top: 16)),
              TextFormField(
                controller: _pesoAtualController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                },
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^\d+\.?\d{0,2}$'),
                  ), // Allows only digits
                ],
                decoration: InputDecoration(
                  label: Text(
                    'Peso Inicial (000.00)',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 57, 106, 0),
                    ),
                  ),
                  labelStyle: TextStyle(fontSize: 16),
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
              Padding(padding: const EdgeInsets.only(top: 16)),
              TextFormField(
                controller: _pesoFocoController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                },
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^\d+\.?\d{0,2}$'),
                  ), // Allows only digits
                ],
                decoration: InputDecoration(
                  label: Text('Objetivo de Peso (000.00)'),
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
              Padding(padding: const EdgeInsets.only(top: 16)),
              DropdownMenu(
                width: MediaQuery.of(context).size.width,
                initialSelection: _nivelAtividadeFisica,
                label: Text(
                  'Nível de Atividade Física',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 42, 79, 0),
                  ),
                ),
                onSelected:
                    (value) => {
                      setState(() {
                        _nivelAtividadeFisica = value;
                      }),
                    },
                textStyle: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 42, 79, 0),
                ),
                dropdownMenuEntries: ObjetivosPage._listAtividade,
                inputDecorationTheme: const InputDecorationTheme(
                  border: OutlineInputBorder(), // Borda padrão
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 57, 106, 0),
                    ),
                  ),
                ),
              ),
              Padding(padding: const EdgeInsets.only(top: 16)),
              InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () async => await _cadastrar(context),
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
                      'Salvar',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 39, 74, 0),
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
