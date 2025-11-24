import 'package:hive/hive.dart';

part 'user.g.dart';

@HiveType(typeId: 0)
class User {
  @HiveField(0)
  String nome;

  @HiveField(1)
  String email;

  @HiveField(2)
  String senha;

  @HiveField(3)
  int? idade;

  @HiveField(4)
  String? genero;

  @HiveField(5)
  String? nivelAtividadeFisica;

  @HiveField(6)
  String? objetivo;

  @HiveField(7)
  double? caloriasConsumidas;

  @HiveField(8)
  double? mlsConsumidos;

  @HiveField(9)
  double? pesoAtual;

  @HiveField(10)
  double? pesoFoco;

  @HiveField(11)
  double? pesoInicial;

  @HiveField(12)
  double? altura;

  @HiveField(13)
  DateTime? dataConsumo;

  @HiveField(14)
  DateTime? dataConsumoAgua;

  User(
    this.nome,
    this.email,
    this.senha,
    this.idade,
    this.genero,
    this.nivelAtividadeFisica,
    this.objetivo,
    this.caloriasConsumidas,
    this.mlsConsumidos,
    this.pesoAtual,
    this.pesoFoco,
    this.pesoInicial,
    this.altura,
    this.dataConsumo,
    this.dataConsumoAgua,
  );
}
