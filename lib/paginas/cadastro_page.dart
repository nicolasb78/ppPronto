import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/entidades/user.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/paginas/login_page.dart';
import 'package:nutrimente/paginas/selecao_genero_page.dart';
import 'package:nutrimente/providers/hive_providers.dart';

class CadastroPage extends ConsumerStatefulWidget {
  const CadastroPage({super.key});

  @override
  ConsumerState<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends ConsumerState<CadastroPage> {
  bool _obscureText = true;
  bool _emailExistente = false;
  final _controllerName = TextEditingController();
  final _controllerEmail = TextEditingController();
  final _controllerSenha = TextEditingController();
  final _controllerConfirmarSenha = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _regexEmail = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$",
  );

  Future<void> _cadastrar(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      final box = ref.read(userBoxProvider);
      box.add(
        User(
          _controllerName.text,
          _controllerEmail.text,
          _controllerSenha.text,
          null,
          null,
          null,
          null,
          null,
          null,
          null,
          null,
          null,
          null,
          null,
          null
        ),
      );

      print(box.values.first);

      ref.read(emailUsuarioLogadoProvider.notifier).state =
          _controllerEmail.text;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SelecaoGeneroPage()),
      );
    } else {
      return;
    }
  }

  bool _validarEmailExistente(String value) {
    final box = ref.read(userBoxProvider);
    setState(() {
      _emailExistente = true;
    });
    return box.values.any((u) => u.email == value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastrar')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                  return null;
                },
                controller: _controllerName,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  label: Text('Nome'),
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
              Padding(padding: const EdgeInsets.only(top: 8.0)),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                controller: _controllerEmail,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                  if (!_regexEmail.hasMatch(value)) {
                    return 'Insira um email válido!';
                  }

                  if (_validarEmailExistente(value)) {
                    return 'Email ja existe use outro o logue com ele!';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  label: Text('Email'),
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
              Padding(padding: const EdgeInsets.only(top: 8.0)),
              TextFormField(
                controller: _controllerSenha,
                obscureText: _obscureText,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                  if (value.length < 8) {
                    return 'Senha precisa no minimo 8 caracteres';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  label: Text('Senha'),
                  labelStyle: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 42, 79, 0),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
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
              Padding(padding: const EdgeInsets.only(top: 8.0)),
              TextFormField(
                controller: _controllerConfirmarSenha,
                obscureText: _obscureText,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor preencha o campo';
                  }
                  if (value != _controllerSenha.text) {
                    return 'Senhas não batem';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  label: Text('Confirmar Senha'),
                  labelStyle: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 42, 79, 0),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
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
              Padding(padding: const EdgeInsets.only(top: 8.0)),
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
              Visibility(
                visible: _emailExistente,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap:
                        () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginPage(),
                          ),
                        ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color.fromARGB(81, 56, 106, 0),
                        border: Border.all(
                          color: Color.fromARGB(81, 56, 106, 0),
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      height: 80,
                      width: MediaQuery.of(context).size.width,
                      child: Center(
                        child: Text(
                          'Login',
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
