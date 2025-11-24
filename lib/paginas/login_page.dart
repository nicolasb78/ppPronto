import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrimente/entidades/user.dart';
import 'package:nutrimente/main.dart';
import 'package:nutrimente/paginas/cadastro_page.dart';
import 'package:nutrimente/paginas/home_page.dart';
import 'package:nutrimente/providers/hive_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  var _obscureText = true;

  final _regexEmail = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$",
  );
  final _controllerSenha = TextEditingController();
  final _controllerEmail = TextEditingController();
  var _loginValido = false;
  var _loginFoiValidado = false;
  var _emailInexistente = true;
  var _emailValidado = false;

  Future<void> _login(BuildContext context, WidgetRef ref) async {
    final preferencias = await SharedPreferences.getInstance();
    await preferencias.setBool('isLogged', true);
    if (_formKey.currentState!.validate()) {
      if (await _possuiLoginValido()) {
        ref.read(authProvider.notifier).state = true;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      } else {
        return;
      }
    }
  }

  Future<bool> _possuiLoginValido() async {
    final box = ref.read(userBoxProvider);
    if (box.values.isNotEmpty) {
      var userFiltrado = box.values.where(
        (u) => u.email == _controllerEmail.text,
      );

      if (userFiltrado.isEmpty) {
        setState(() {
          _emailInexistente = true;
          _emailValidado = true;
        });
        return false;
      } else {
        var user = userFiltrado.first;
        setState(() {
          _emailInexistente = false;
        });
        if (user.senha != _controllerSenha.text) {
          setState(() {
            _loginValido = false;
            _loginFoiValidado = true;
          });
          return false;
        } else {
          ref.read(usuarioLogadoProvider.notifier).state = user;
          ref.read(emailUsuarioLogadoProvider.notifier).state = user.email;
          return true;
        }
      }
    } else {
      setState(() {
        _emailInexistente = true;
        _emailValidado = true;
      });
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffdf7e2),
      appBar: AppBar(title: const Text("Login")),
      body: Form(
        key: _formKey,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 80,
                  child: Image.asset('assets/images/logo.png'),
                ),
                Padding(padding: EdgeInsets.only(bottom: 80)),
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
                Padding(padding: EdgeInsets.all(8)),
                TextFormField(
                  controller: _controllerSenha,
                  obscureText: _obscureText,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor preencha o campo';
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
                Padding(padding: EdgeInsets.only(bottom: 8.0)),
                Visibility(
                  visible: (_emailInexistente && _emailValidado),
                  child: Text(
                    'Email não encontrado',
                    style: TextStyle(fontSize: 14, color: Colors.red),
                  ),
                ),
                Visibility(
                  visible: (_loginFoiValidado && !_loginValido),
                  child: Text(
                    'Senha ou e-mail invalidos.',
                    style: TextStyle(fontSize: 14, color: Colors.red),
                  ),
                ),
                Padding(padding: EdgeInsets.only(bottom: 80)),
                InkWell(
                  onTap: () => _login(context, ref),
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(179, 240, 240, 240),
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                      border: Border.all(color: Colors.teal),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 8,
                        bottom: 8,
                        left: 16,
                        right: 16,
                      ),
                      child: Text('Entrar', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ),
                Padding(padding: EdgeInsets.all(8)),
                InkWell(
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const CadastroPage()),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(179, 240, 240, 240),
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                      border: Border.all(color: Colors.teal),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 8,
                        bottom: 8,
                        left: 16,
                        right: 16,
                      ),
                      child: Text('Cadastrar', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
