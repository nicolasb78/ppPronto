import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ModuloReceitas extends ConsumerStatefulWidget {
  const ModuloReceitas({super.key});

  @override
  ConsumerState<ModuloReceitas> createState() => _ModuloReceitasState();
}

class _ModuloReceitasState extends ConsumerState<ModuloReceitas> {
  List<Widget> cardLanches = [];
  List<Widget> cardSobremesa = [];
  late Timer timer;
  var controllerPratos = PageController(initialPage: 0);
  var controllerLanches = PageController(initialPage: 0);
  var controllerSobremesa = PageController(initialPage: 0);
  var paginacao = 0;
  @override
  void initState() {
    timer = Timer.periodic(Duration(seconds: 15), (_) {
      paginacao++;
      if (paginacao > 2) {
        paginacao = 0;
      }
      setState(() {
        controllerPratos.animateToPage(
          paginacao,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );

        controllerLanches.animateToPage(
          paginacao,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );

        controllerSobremesa.animateToPage(
          paginacao,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      });
    });

    super.initState();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> cardsPrato = [
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Receita - Frango Saudável",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo: 30 min'),
                        Text('Dificuldade: fácil'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 1 cenoura fatiada;'),
                        Text('• 2 colheres (sopa) de manteiga;'),
                        Text(
                          '• 1 xícara (chá) de ervilha fresca ou congelada;',
                        ),
                        Text('• 5 filés de peito de frango;'),
                        Text('• 1 xícara (chá) de vagem fatiada;'),
                        Text('• Sal e pimenta-do-reino a gosto;'),
                        Text('• 1 xícara (chá) de brócolis em buquês;'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '1º - Cozinhe a cenoura, a ervilha e a vagem no vapor por 5 minutos ou até ficarem macias;',
                        ),
                        Text(
                          '2º - Adicione o brócolis e cozinhe por mais  5 minutos ou até ficar al dente;',
                        ),
                        Text(
                          '3º - Aqueça metade da manteiga em uma frigideira, em fogo alto, e então doure os filés de frango por cerca 2 minutos de cada lado;',
                        ),
                        Text(
                          '4º - Tempere com sal, pimenta e disponha em uma travessa;',
                        ),
                        Text(
                          '5º - Derreta o restante da manteiga em uma panela, em fogo médio, e coloque os legumes;',
                        ),
                        Text(
                          '6º - Refogue, tempere com sal, pimenta e transfira para a travessa;',
                        ),
                        Text('7º - Sirva em seguida.'),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/frangosaudavel.jpeg',
                ),
              ),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Receita - Espaguete de abobrinha com frango",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo: 35min'),
                        Text('Dificuldade: fácil'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 4 abobrinhas italianas firmes;'),
                        Text('• 4 colheres (sopa) de azeite;'),
                        Text('• 3 dentes de alho picados;'),
                        Text('• Sal e manjericão a gosto;'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Molho:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 4 colheres (sopa) de azeite;'),
                        Text('• 1/2 cebola picada;'),
                        Text('• 2 dentes de alho picados;'),
                        Text('• 5 tomates picados;'),
                        Text('• 1/2 xícara (chá) de água;'),
                        Text('• 1/2 cenoura ralada;'),
                        Text('• 300g de frango cozido e desfiado;'),
                        Text('• Sal e manjericão a gosto;'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '1º - Leve uma panela com o azeite ao fogo médio e frite a cebola e o alho por 2 minutos;',
                        ),
                        Text(
                          '2º - Adicione o tomate, a água, a cenoura e cozinhe em fogo baixo até dissolver o tomate e formar um molho;',
                        ),
                        Text(
                          '3º -Junte o frango, sal, manjericão, cozinhe por 5 minutos e então reserve;',
                        ),
                        Text(
                          '4º - Corte as abobrinhas com um cortador de legumes em espiral, fazendo o espaguete;',
                        ),
                        Text(
                          '5º - Aqueça uma frigideira com o azeite, em fogo médio, e refogue a abobrinha com o alho e sal rapidamente ou até ficar al dente;',
                        ),
                        Text(
                          '6º - Transfira para uma travessa, regue com o molho, decore com manjericão e sirva em seguida;',
                        ),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/abobrinha_com_macarrao.jpeg',
                ),
              ),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Receita - Escondidinho de batata-doce e frango",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo:  1h'),
                        Text('Dificuldade: fácil'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 2 colheres (sopa) de azeite;'),
                        Text('• 1 cebola em cubos;'),
                        Text('• 2 dentes de alho picados;'),
                        Text(
                          '• 3 xícaras (chá) de peito de frango cozido e desfiado;',
                        ),
                        Text('• 1 tomate sem sementes em cubos;'),
                        Text(
                          '• Sal, pimenta-do-reino e cheiro-verde picado a gosto;',
                        ),
                        Text('• 1/2 xícara (chá) de requeijão cremoso light;'),
                        Text(
                          '• 5 colheres (sopa) de queijo parmesão ralado para polvilhar;',
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Purê:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 4 batatas-doces em cubos;'),
                        Text(
                          '• Sal, pimenta-do-reino e noz-moscada ralada a gosto;',
                        ),
                        Text('• 1/2 xícara (chá) de leite desnatado;'),
                        Text('• 1/2 xícara (chá) de creme de leite light;'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '1º - Para o purê, em uma panela, em fogo médio, cozinhe a batata em água fervente com sal até amaciar;',
                        ),
                        Text(
                          '2º - Escorra e passe ainda quente pelo espremedor;',
                        ),
                        Text(
                          '3º - Misture com o leite quente, o creme de leite, sal, pimenta e noz-moscada até obter um purê homogêneo então reserve;',
                        ),
                        Text(
                          '4º - Enquanto isso, aqueça uma panela com o azeite, em fogo médio, e refogue o alho e a cebola por 3 minutos;',
                        ),
                        Text(
                          '5º - Acrescente o frango, o tomate e refogue por 2 minutos;',
                        ),
                        Text(
                          '6º - Tempere com sal, pimenta, cheiro-verde e desligue;',
                        ),
                        Text(
                          '7º - Forre o fundo de um refratário oval médio com 1/3 do purê, espalhe o recheio por cima, o requeijão e cubra com o restante do purê;',
                        ),
                        Text(
                          '8º - Polvilhe com o parmesão e leve ao forno médio, pré-aquecido, por 15 minutos ou até gratinar;',
                        ),
                        Text('9º - Sirva em seguida.'),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/escondidinho.jpeg',
                ),
              ),
            ),
          ),
        ),
      ),
    ];

    List<Widget> cardsLanche = [
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Receita - Pão de queijo fit de tapioca",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo:  30 min'),
                        Text('Dificuldade: Fácil'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 1 xícara de chá de tapioca hidratada;'),
                        Text(
                          '• 75 gramas de queijo cottage (cream cheese ou creme de ricota light);',
                        ),
                        Text('• 40 gramas de queijo minas padrão ralado;'),
                        Text('• Parmesão ralado a gosto;'),
                        Text('• Sal a gosto;'),
                        Text('• 1 colher de sopa de linhaça (ou chia);'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '1º - Reúna todos os ingredientes do seu pão de queijo fit de tapioca;',
                        ),
                        Text(
                          '2º - Coloque a tapioca hidratada, o queijo cottage, o queijo minas, o parmesão, o sal e a linhaça. Misture bem;',
                        ),
                        Text(
                          '3º - Unte as mãos com um pouco de óleo, e molde bolinhas com a massa;',
                        ),
                        Text(
                          '4º - Disponha as bolinhas em uma forma com papel manteiga, polvilhe um pouquinho de parmesão ralado por cima de cada bolinha, e asse-as em forno preaquecido a 200ºC por cerca de 20 a 25 minutos, ou até que os pães de queijo fiquem douradinhos;',
                        ),
                        Text('5º - Agora é só servir. Bom apetite!'),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/pao_de_queijo_fit.png',
                ),
              ),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Receita - Pizza de frigideira fit fácil",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo:  40 min'),
                        Text('Dificuldade: Fácil'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 1 e 1/2 xícara de chá de farinha de aveia;'),
                        Text('• 3 colheres de chá de azeite extravirgem;'),
                        Text('• Sal a gosto;'),
                        Text(
                          '• 1 colher de chá de fermento químico em pó (fermento para bolo);',
                        ),
                        Text('• 4 colheres de sopa de água;'),
                        Text('• Mussarela light ralada a gosto;'),
                        Text('• 1 tomate em rodelas;'),
                        Text('• Orégano a gosto;'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('1º - Reúna todos os ingredientes;'),
                        Text(
                          '2º - Em um recipiente, adicione a farinha de aveia, o azeite, o sal, o fermento e misture bem;',
                        ),
                        Text(
                          '3º - Depois, acrescente gradualmente a água, até formar uma massa homogênea;',
                        ),
                        Text(
                          '4º -Separe a massa em duas partes iguais e abra cada uma no formato da frigideira que você irá usar;',
                        ),
                        Text(
                          '5º - Transfira uma das massas para a frigideira e deixe-a cozinhar por cerca de 3 minutos;',
                        ),
                        Text(
                          '6º - Vire a massa e recheie com molho de tomate, mussarela ralada, rodelas de tomate e orégano;',
                        ),
                        Text(
                          '7º - Tampe a panela e deixe no fogo até o queijo derreter. Repita o processo até que a massa acabe;',
                        ),
                        Text('8º - Agora é só servir. Bom apetite!'),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/pizza_de_frigideira.jpeg',
                ),
              ),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Receita - Torta de frango fit",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo:  40 min'),
                        Text('Dificuldade: Fácil'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 2 colheres de sopa azeite de oliva;'),
                        Text('• 1/2 cebola (120 gramas);'),
                        Text('• 3 dentes de alho picado;'),
                        Text('• 150 gramas de peito de frango desfiado;'),
                        Text('• 10 azeitonas pretas (opcional);'),
                        Text('• 1 colher de chá de páprica doce (ou a gosto);'),
                        Text(
                          '• 1/4 colher de chá de pimenta-do-reino (ou a gosto);',
                        ),
                        Text('• 1/4 colher de chá de sal (ou a gosto);'),
                        Text('• 1/2 tomate (80 gramas);'),
                        Text(
                          '• 3 colheres de sopa de cheiro-verde (ou a gosto);',
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Massa:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 2 ovos médios;'),
                        Text('• 1/4 colher de café de sal (ou a gosto);'),
                        Text('• 2 colheres de sopa azeite de oliva;'),
                        Text('• 1 colher de chá sementes de chia ou linhaça;'),
                        Text('• 1/2 xícara de chá de água (120 ml);'),
                        Text('• 100 gramas farinha ou farelo de aveia;'),
                        Text(
                          '• 1/2 colher de sopa de fermento químico em pó (fermento para bolo);',
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '1º - Separe os ingredientes para fazer essa deliciosa torta de frango fit;',
                        ),
                        Text(
                          '2º - Em um recipiente, adicione a farinha de aveia, o azeite, o sal, o fermento e misture bem;',
                        ),
                        Text(
                          '3º - Descasque e pique a cebola e o alho em cubos pequenos. Corte as azeitonas em rodelas. Lave e pique o tomate em cubos pequenos. Higienize as folhas de cheiro-verde e pique finamente;',
                        ),
                        Text(
                          '4º - Para o recheio, em uma panela média, aqueça o azeite e refogue a cebola com 1 pitada de sal, até murchar. Acrescente o alho picado, misture e refogue por mais 2 minutos, ou até começar a dourar;',
                        ),
                        Text(
                          '5º - Adicione o frango desfiado, as azeitonas e tempere com páprica, pimenta-do-reino e sal. Misture bem, refogue por mais 1 minuto e junte o tomate e o cheiro-verde. Mexa para incorporar os ingredientes e refogue por mais 2 minutos. Desligue o fogo e reserve o recheio para esfriar;',
                        ),
                        Text(
                          '6º - Para a massa, em um recipiente pequeno, quebre os ovos, um por vez, e transfira para uma tigela média - se algum ovo estiver estragado, você não perde a receita inteira. Com um batedor de arame ou garfo, bata os ovos por 1 minuto e tempere com sal;',
                        ),
                        Text(
                          '7º - Junte o azeite, as sementes de chia, a água e misture bem. Aos poucos, vá adicionando a farinha de aveia e mexendo até misturar bem. Por fim, acrescente o fermento químico e misture delicadamente (com cuidado) apenas para incorporar. Deixe a massa descansar por 10 minutos;',
                        ),
                        Text(
                          '8º - Unte um refratário (de 22x15cm) com azeite. Despeje metade da massa, espalhando por todo o fundo. Distribua todo o recheio por cima, cobrindo toda a massa;',
                        ),
                        Text(
                          '9º - Cubra com o restante da massa e leve ao forno preaquecido a 180ºC por cerca de 15 a 20 minutos, ou até assar por completo. Você também pode assar no micro-ondas, em potência alta, por aproximadamente 4 a 5 minutos;',
                        ),
                        Text(
                          '10º - Retire do forno, deixe amornar e corte para servir. Aproveite cada pedaço delicioso e fofinho!',
                        ),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/torta_de_frango_fit.jpeg',
                ),
              ),
            ),
          ),
        ),
      ),
    ];

    List<Widget> cardsSobremesa = [
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Receita - Bolo de chocolate fit",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo:  80 min'),
                        Text('Dificuldade: Médio'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 3 ovos;'),
                        Text('• 1 xícara de chá de açúcar mascavo;'),
                        Text('• 2 xícaras de chá de farinha de arroz;'),
                        Text('• 1 xícara de chá de água morna;'),
                        Text(
                          '• 4 colheres de sopa de chocolate em pó (zero lactose);',
                        ),
                        Text(
                          '• 1/2 xícara de chá de óleo + o suficiente para untar a forma;',
                        ),
                        Text(
                          '• 1 colher de sopa de fermento químico em pó (fermento para bolo);',
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Cobertura:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 200 ml de leite de coco;'),
                        Text(
                          '• 4 colheres de sopa de chocolate em pó (zero lactose);',
                        ),
                        Text('• 1/2 xícara de chá de açúcar mascavo;'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '1º - Em um liquidificador, coloque os ovos, o açúcar, o óleo, o chocolate e a água morna. Bata bem até formar uma massa homogênea;',
                        ),
                        Text(
                          '2º - Depois, em um recipiente, coloque a farinha de arroz e adicione a mistura do liquidificador. Mexa bem com o auxílio de um fouet',
                        ),
                        Text(
                          '3º - Como último ingrediente, adicione o fermento e bata ligeiramente a massa;',
                        ),
                        Text(
                          '4º - Por fim, despeje a massa em uma forma untada com óleo e leve para assar em forno preaquecido a 180 ºC, deixe por cerca de 35 minutos.',
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'modo de preparo da cobertura e finalização:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '5º - Leve uma panela ao fogo médio e coloque o leite de coco e o chocolate. Mexa bem;',
                        ),
                        Text(
                          '6º - Quando a mistura estiver homogênea, adicione o açúcar e mexa novamente, sem parar, a fim de evitar queimar a cobertura;',
                        ),
                        Text(
                          '7º - Depois, quando a calda começar a engrossar, deixe-a ferver por 2 minutos, mexendo sempre. Desligue o fogo;',
                        ),
                        Text(
                          '8º - Enquanto a calda esfria, desenforme o bolo sobre um prato ou recipiente plano;',
                        ),
                        Text(
                          '9º - Assim que ambos, bolo e calda, estiverem mornos, despeje a cobertura sobre a massa;',
                        ),
                        Text(
                          '10º - Está pronto! Sirva e aproveite essa delícia fit e fácil de fazer.',
                        ),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/bolo_chocolate.png',
                ),
              ),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Receita - Brownie fit de micro-ondas",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo:  15 min'),
                        Text('Dificuldade: Fácil'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 1 ovo;'),
                        Text('• 1 colher de sopa de açúcar;'),
                        Text('• 1 colher de sopa de manteiga sem sal em temperatura ambiente;'),
                        Text('• 1 colher de café de cacau em pó 100%;'),
                        Text('• 3 quadradinhos de chocolate 70% cacau;'),
                        Text('• 1 colher de sopa de farinha de arroz;'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '1º - Reúna todos os ingredientes;',
                        ),
                        Text(
                          '2º - Em um potinho ou caneca que possa ir ao micro-ondas, quebre o ovo e bata com um garfo;',
                        ),
                        Text(
                          '3º - Acrescente o açúcar, a manteiga, o cacau, a farinha de arroz e misture muito bem;',
                        ),
                        Text(
                          '4º - Adicione o chocolate picado, acomodando-o bem por toda a massa;',
                        ),
                        Text(
                          '5º - Leve ao micro-ondas por cerca de 1 a 2 minutos;',
                        ),
                        Text(
                          '6º - Está pronto! Sirva e aproveite.',
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/brownie_fit.jpeg',
                ),
              ),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                 return AlertDialog(
                  title: Text(
                    "Receita - Brownie integral com aveia",
                    style: TextStyle(
                      color: Color.fromARGB(255, 42, 79, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tempo Preparo:  40 min'),
                        Text('Dificuldade: Fácil'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Ingredientes:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text('• 150 gramas de chocolate 70% (em barra ou gotas);'),
                        Text('• 1/4 xícara de chá de manteiga;'),
                        Text('• 2 ovos;'),
                        Text('• 1/2 xícara de chá de açúcar demerara;'),
                        Text('• 1/2 xícara de chá de farinha de aveia;'),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          'Modo de preparo:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 42, 79, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                        Text(
                          '1º - Reúna todos os ingredientes;',
                        ),
                        Text(
                          '2º - Em um recipiente, coloque o chocolate e a manteiga e leve ao micro-ondas, esquentando de 30 em 30 segundos até derreter, mexendo nos intervalos. Assim que derreter completamente, deixe esfriar;',
                        ),
                        Text(
                          '3º - Depois, em outro recipiente misture os ovos e o açúcar até incorporarem;',
                        ),
                        Text(
                          '4º - Junte a mistura de chocolate já fria e a farinha de aveia. Mexa até obter uma massa homogênea;',
                        ),
                        Text(
                          '5º - Transfira a massa para uma forma forrada com papel-manteiga e leve para assar em forno preaquecido a 180ºC por cerca de 20 a 25 minutos;',
                        ),
                        Text(
                          '6º - Desenforme, corte os brownies e sirva. Bom apetite!',
                        ),
                        Padding(padding: EdgeInsets.only(top: 8.0)),
                      ],
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        "Fechar",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 42, 79, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(); // Fecha o modal
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 100,
                child: Image.asset(
                  fit: BoxFit.fill,
                  'assets/images/brownie_integral.jpeg',
                ),
              ),
            ),
          ),
        ),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pratos Principais'),
            Center(
              child: SizedBox(
                height: 200,
                width: MediaQuery.of(context).size.width - 80,
                child: PageView(
                  controller: controllerPratos,
                  children: cardsPrato,
                ),
              ),
            ),
            Text('Lanches'),
            Center(
              child: SizedBox(
                height: 200,
                width: MediaQuery.of(context).size.width - 80,
                child: PageView(
                  controller: controllerLanches,
                  children: cardsLanche,
                ),
              ),
            ),
            Text('Sobremesa'),
            Center(
              child: SizedBox(
                height: 200,
                width: MediaQuery.of(context).size.width - 80,
                child: PageView(
                  controller: controllerSobremesa,
                  children: cardsSobremesa,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
