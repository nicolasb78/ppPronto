import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nutrimente/paginas/objetivos_page.dart';
import 'package:nutrimente/paginas/progresso_page.dart';

class ModuloProgresso extends ConsumerStatefulWidget {
  const ModuloProgresso({super.key});

  @override
  ConsumerState<ModuloProgresso> createState() => ModuloHomeState();
}

class ModuloHomeState extends ConsumerState<ModuloProgresso> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap:
                () => {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ObjetivosPage()),
                  ),
                },
            child: Card(
              color: const Color.fromARGB(81, 56, 106, 0),
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 8,
                        left: 16,
                        right: 16,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Objetivos',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xfffdf7e2),
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward,
                            size: 18,
                            color: Color(0xfffdf7e2),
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
                          SvgPicture.asset(
                            'assets/svg/target.svg',
                            height: 80,
                            width: 80,
                            color: Color(0xfffdf7e2),
                          ),
                          Padding(padding: EdgeInsets.only(left: 8)),
                          Flexible(
                            child: Text(
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xfffdf7e2),
                              ),
                              'Defina seus objetivos de peso, calórico e nivel de atividades',
                              maxLines: 3,
                              softWrap: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(padding: EdgeInsets.only(top: 8)),
          InkWell(
            onTap:
                () => {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ProgressoPage()),
                  ),
                },
            child: Card(
              color: const Color.fromARGB(81, 56, 106, 0),
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 8,
                        left: 16,
                        right: 16,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Progresso',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xfffdf7e2),
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward,
                            size: 18,
                            color: Color(0xfffdf7e2),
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
                          SvgPicture.asset(
                            'assets/svg/medal.svg',
                            height: 80,
                            width: 80,
                            color: Color(0xfffdf7e2),
                          ),
                          Padding(padding: EdgeInsets.only(left: 8)),
                          Flexible(
                            child: Text(
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xfffdf7e2),
                              ),
                              'Registre seu peso e acompanhe sua evolução.',
                              maxLines: 3,
                              softWrap: true,
                            ),
                          ),
                        ],
                      ),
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
