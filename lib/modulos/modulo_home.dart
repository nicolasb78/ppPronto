import 'package:dashed_circular_progress_bar/dashed_circular_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/entidades/user.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/providers/hive_providers.dart';
import 'package:nutrimente/widgets/circular_arch_progress_bar.dart';

class ModuloHome extends ConsumerStatefulWidget {
  const ModuloHome({super.key});

  @override
  ConsumerState<ModuloHome> createState() => _ModuloHomeState();
}

class _ModuloHomeState extends ConsumerState<ModuloHome> {
  final ValueNotifier<double> _calNotifier = ValueNotifier(0);
  final ValueNotifier<double> _aguaNotifier = ValueNotifier(0);
  @override
  void initState() {
    _calculaTBM(ref.read(usuarioLogadoProvider)!);
    _obtemCaloriasConsumidas(ref.read(usuarioLogadoProvider)!);
    _obtemAguaConsumida(ref.read(usuarioLogadoProvider)!);
    _obtemAguaDiaria(ref.read(usuarioLogadoProvider)!);
    _obtemAguaRestante(ref.read(usuarioLogadoProvider)!);
    _obtemCalRestante(ref.read(usuarioLogadoProvider)!);

    super.initState();
  }

  double _tbm = 0.0;
  double _caloriasConsumidas = 0.0;
  double _aguaConsumida = 0.0;
  double _aguaDiaria = 0.0;
  double _aguaRestante = 0.0;
  double _calRestante = 0.0;
  double _percentualAgua = 0;
  double _percentualCal = 0;

  final _aguaConsumidaController = TextEditingController();
  final _caloriasConsumidasController = TextEditingController();

  Future<void> _obtemCaloriasConsumidas(User usuario) async {
    final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
    final box = ref.read(userBoxProvider);
    var dataDeHoje = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    var dataConsumo = DateTime(
      usuario.dataConsumo != null ? usuario.dataConsumo!.year : dataDeHoje.year,
      usuario.dataConsumo != null
          ? usuario.dataConsumo!.month
          : dataDeHoje.month,
      usuario.dataConsumo != null ? usuario.dataConsumo!.day : dataDeHoje.day,
    );

    if (dataConsumo == dataDeHoje) {
      _caloriasConsumidas = usuario.caloriasConsumidas ?? 0.00;
    } else {
      var userIndex = box.values.toList().indexWhere(
        (x) => x.email == emailUsuarioLogado,
      );
      var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

      user.caloriasConsumidas = 0.0;
      user.dataConsumo = DateTime.now();
      await box.putAt(userIndex, user);
      user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);
      ref.read(usuarioLogadoProvider.notifier).state = null;
      ref.read(usuarioLogadoProvider.notifier).state = user;
      _caloriasConsumidas = user.caloriasConsumidas ?? 0.00;
      setState(() {});
    }
  }

  Future<void> _obtemAguaConsumida(User usuario) async {
    final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
    final box = ref.read(userBoxProvider);
    var dataDeHoje = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    var dataConsumo = DateTime(
      usuario.dataConsumoAgua != null
          ? usuario.dataConsumoAgua!.year
          : dataDeHoje.year,
      usuario.dataConsumoAgua != null
          ? usuario.dataConsumoAgua!.month
          : dataDeHoje.month,
      usuario.dataConsumoAgua != null
          ? usuario.dataConsumoAgua!.day
          : dataDeHoje.day,
    );

    if (dataConsumo == dataDeHoje) {
      _aguaConsumida =
          usuario.mlsConsumidos != null ? usuario.mlsConsumidos! : 0.00;
    } else {
      var userIndex = box.values.toList().indexWhere(
        (x) => x.email == emailUsuarioLogado,
      );
      var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

      user.mlsConsumidos = 0.0;
      user.dataConsumo = DateTime.now();
      await box.putAt(userIndex, user);
      user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);
      ref.read(usuarioLogadoProvider.notifier).state = null;
      ref.read(usuarioLogadoProvider.notifier).state = user;
      _aguaConsumida = user.mlsConsumidos ?? 0.00;
      setState(() {});
    }
  }

  void _obtemAguaDiaria(User usuario) {
    _aguaDiaria = ((usuario.pesoAtual ?? 0.0) * 35);
  }

  void _obtemAguaRestante(User usuario) {
    var dataDeHoje = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    var dataConsumo = DateTime(
      usuario.dataConsumo != null ? usuario.dataConsumo!.year : dataDeHoje.year,
      usuario.dataConsumo != null
          ? usuario.dataConsumo!.month
          : dataDeHoje.month,
      usuario.dataConsumo != null ? usuario.dataConsumo!.day : dataDeHoje.day,
    );
    if (dataConsumo == dataDeHoje) {
      _aguaRestante =
          (_aguaDiaria - _aguaConsumida) < 0.0
              ? 0.00
              : (_aguaDiaria) - (_aguaConsumida);
    } else {
      _aguaRestante = _aguaDiaria;
    }
    setState(() {
      _calculaPercentual(_aguaDiaria, _aguaConsumida, false);
    });
  }

  void _obtemCalRestante(User usuario) {
    var dataDeHoje = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    var dataConsumo = DateTime(
      usuario.dataConsumo != null ? usuario.dataConsumo!.year : dataDeHoje.year,
      usuario.dataConsumo != null
          ? usuario.dataConsumo!.month
          : dataDeHoje.month,
      usuario.dataConsumo != null ? usuario.dataConsumo!.day : dataDeHoje.day,
    );

    if (dataConsumo == dataDeHoje) {
      _calRestante =
          (_tbm - _caloriasConsumidas) < 0
              ? (0.0)
              : (_tbm - _caloriasConsumidas);
    } else {
      _calRestante = _tbm;
    }
    setState(() {
      _calculaPercentual(_tbm, _caloriasConsumidas, true);
    });
  }

  /*
    Para mulheres:
    TMB = 655 + (9,6 × peso em kg) + (1,8 × altura em cm) - (4,7 × idade em anos) * GET

    Para homens:
    TMB = 66 + (13,7 × peso em kg) + (5 × altura em cm) - (6,8 × idade em anos) * GET
  */
  void _calculaTBM(User usuario) {
    final multiplicadorGet = _obterMultiplicadorGET(usuario);
    final caloriasDeAcordoComObjetivo = _obtemCaloriasDependendoDoObjetivo(
      usuario,
    );
    if (usuario.genero == 'mulher') {
      _tbm =
          (655 +
              (9.6 * (usuario.pesoAtual ?? 0.00)) +
              (1.8 * (usuario.altura ?? 0.00)) -
              (4.7 * (usuario.idade ?? 0.00))) *
          multiplicadorGet;
    } else if (usuario.genero == 'homem') {
      _tbm =
          ((66 +
                  (13.7 * (usuario.pesoAtual ?? 0.00)) +
                  (5 * (usuario.altura ?? 0.00)) -
                  (6.8 * (usuario.idade ?? 0.00))) *
              multiplicadorGet) +
          caloriasDeAcordoComObjetivo;
    } else {
      _tbm =
          ((655 +
                  (9.6 * (usuario.pesoAtual ?? 0.00)) +
                  (1.8 * (usuario.altura ?? 0.00)) -
                  (4.7 * (usuario.idade ?? 0.00))) *
              multiplicadorGet) +
          caloriasDeAcordoComObjetivo;
    }
  }

  /*Gasto Energético Total */
  double _obterMultiplicadorGET(User usuario) {
    switch (usuario.nivelAtividadeFisica) {
      case 'nMtoAtivo':
        return 1.2;
      case 'leveAtivo':
        return 1.375;
      case 'ativo':
        return 1.55;
      case 'bastAtivo':
        return 1.725;
      default:
        return 0.0;
    }
  }

  double _obtemCaloriasDependendoDoObjetivo(User usuario) {
    switch (usuario.objetivo) {
      case 'perderPeso':
        return -500;
      case 'ganharPeso':
        return 500;
      case 'manterPeso':
        return 0;
      case 'ganharMassa':
        return 500;
      default:
        return 0;
    }
  }

  Future<void> _registrarAguaConsumida() async {
    final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
    final box = ref.read(userBoxProvider);

    var userIndex = box.values.toList().indexWhere(
      (x) => x.email == emailUsuarioLogado,
    );
    var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

    user.mlsConsumidos =
        (user.mlsConsumidos ?? 0.0) +
        (double.tryParse(_aguaConsumidaController.text) ?? 0.0);
    user.dataConsumo = DateTime.now();
    await box.putAt(userIndex, user);
    user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);
    ref.read(usuarioLogadoProvider.notifier).state = null;
    ref.read(usuarioLogadoProvider.notifier).state = user;
    setState(() {});
  }

  Future<void> _registrarCalorias() async {
    final emailUsuarioLogado = ref.read(emailUsuarioLogadoProvider);
    final box = ref.read(userBoxProvider);

    var userIndex = box.values.toList().indexWhere(
      (x) => x.email == emailUsuarioLogado,
    );
    var user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);

    user.caloriasConsumidas =
        (user.caloriasConsumidas ?? 0.00) +
        (double.tryParse(_caloriasConsumidasController.text) ?? 0.00);
    user.dataConsumo = DateTime.now();

    await box.putAt(userIndex, user);
    user = box.values.firstWhere((x) => x.email == emailUsuarioLogado);
    ref.read(usuarioLogadoProvider.notifier).state = null;
    ref.read(usuarioLogadoProvider.notifier).state = user;

    setState(() {});
  }

  void _calculaPercentual(
    double valorComparado,
    double valorComparador,
    bool isCal,
  ) {
    var percentual = (100 * valorComparador) / valorComparado;
    setState(() {
      if (isCal) {
        _percentualCal = (percentual >= 100 ? 100 : percentual);
      } else {
        _percentualAgua = (percentual >= 100 ? 100 : percentual);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<User?>(usuarioLogadoProvider, (previous, next) {
      if (next != null) {
        _calculaTBM(next);
        _obtemCaloriasConsumidas(next);
        _obtemAguaConsumida(next);
        _obtemAguaDiaria(next);
        _obtemAguaRestante(next);
        _obtemCalRestante(next);
      }
    });

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                color: const Color.fromARGB(81, 56, 106, 0),
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8, left: 16, right: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Registro de Calorias (cal)',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xfffdf7e2),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 8,
                          bottom: 8,
                          left: 8,
                          right: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  _caloriasConsumidas.ceil().toString(),
                                  style: TextStyle(
                                    fontSize: 32,
                                    color: Color(0xfffdf7e2),
                                  ),
                                ),
                                Text(
                                  'Calorias Consumidas',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xfffdf7e2),
                                  ),
                                ),
                              ],
                            ),
                            Padding(padding: EdgeInsets.only(left: 8)),
                            Flexible(
                              child: Center(
                                child: SizedBox(
                                  height: 130,
                                  child: DashedCircularProgressBar.aspectRatio(
                                    aspectRatio: 1, // width ÷ height
                                    valueNotifier: _calNotifier,
                                    progress: _percentualCal,
                                    startAngle: 225,
                                    sweepAngle: 270,
                                    foregroundColor: Color.fromARGB(255, 57, 106, 0),
                                    backgroundColor: Color.fromARGB(
                                      255,
                                      213,
                                      207,
                                      186,
                                    ),
                                    foregroundStrokeWidth: 15,
                                    backgroundStrokeWidth: 15,
                                    animation: true,
                                    seekSize: 0,
                                    seekColor: Color.fromARGB(255, 57, 106, 0),
                                    child: Center(
                                      child: ValueListenableBuilder(
                                        valueListenable: _calNotifier,
                                        builder:
                                            (_, double value, __) => Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  _calRestante.floor().toString(),
                                                  style: const TextStyle(
                                                    color: Color(0xfffdf7e2),
                                                    fontWeight: FontWeight.w300,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                Text(
                                                  'Restantes',
                                                  style: const TextStyle(
                                                    color: Color(0xfffdf7e2),
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      child: TextField(
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d+\.?\d{0,2}$'),
                          ), // Allows only digits
                        ],
                        controller: _caloriasConsumidasController,
                        decoration: InputDecoration(
                          label: Text(
                            'quantas calorias (0000.00)',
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
                    ),
                    Padding(padding: const EdgeInsets.only(left: 4)),
                    Container(
                      color: Color.fromARGB(255, 57, 106, 0),
                      height: 60,
                      width: 60,
                      child: Center(
                        child: IconButton(
                          onPressed: () => _registrarCalorias(),
                          icon: Icon(Icons.check, size: 40, color: Color(0xfffdf7e2)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Card(
                color: const Color.fromARGB(81, 56, 106, 0),
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8, left: 16, right: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Registro de Água (L)',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xfffdf7e2),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 8,
                          bottom: 8,
                          left: 8,
                          right: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  (_aguaConsumida.floor() / 1000).toString(),
                                  style: TextStyle(
                                    fontSize: 32,
                                    color: Color(0xfffdf7e2),
                                  ),
                                ),
                                Text(
                                  'Litros Consumidos',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xfffdf7e2),
                                  ),
                                ),
                              ],
                            ),
                            Padding(padding: EdgeInsets.only(left: 8)),
                            Flexible(
                              flex: 1,
                              child: Center(
                                child: SizedBox(
                                  height: 130,
                                  child: DashedCircularProgressBar.aspectRatio(
                                    aspectRatio: 1, // width ÷ height
                                    valueNotifier: _aguaNotifier,
                                    progress: _percentualAgua,
                                    startAngle: 225,
                                    sweepAngle: 270,
                                    foregroundColor: Color.fromARGB(255, 57, 106, 0),
                                    backgroundColor: Color.fromARGB(
                                      255,
                                      213,
                                      207,
                                      186,
                                    ),
                                    foregroundStrokeWidth: 15,
                                    backgroundStrokeWidth: 15,
                                    animation: true,
                                    seekSize: 0,
                                    seekColor: Color.fromARGB(255, 57, 106, 0),
                                    child: Center(
                                      child: ValueListenableBuilder(
                                        valueListenable: _calNotifier,
                                        builder:
                                            (_, double value, __) => Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  _aguaRestante.floor().toString(),
                                                  style: const TextStyle(
                                                    color: Color(0xfffdf7e2),
                                                    fontWeight: FontWeight.w300,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                Text(
                                                  'Restantes',
                                                  style: const TextStyle(
                                                    color: Color(0xfffdf7e2),
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      child: TextField(
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d+\.?\d{0,2}$'),
                          ), // Allows only digits
                        ],
                        controller: _aguaConsumidaController,
                        decoration: InputDecoration(
                          label: Text(
                            'quantos Ml (0000.00)',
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
                    ),
                    Padding(padding: const EdgeInsets.only(left: 4)),
                    Container(
                      color: Color.fromARGB(255, 57, 106, 0),
                      height: 60,
                      width: 60,
                      child: Center(
                        child: IconButton(
                          onPressed: () async => await _registrarAguaConsumida(),
                          icon: Icon(Icons.check, size: 40, color: Color(0xfffdf7e2)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
