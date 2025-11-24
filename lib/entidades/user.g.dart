// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 0;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      fields[0] as String,
      fields[1] as String,
      fields[2] as String,
      fields[3] as int?,
      fields[4] as String?,
      fields[5] as String?,
      fields[6] as String?,
      fields[7] as double?,
      fields[8] as double?,
      fields[9] as double?,
      fields[10] as double?,
      fields[11] as double?,
      fields[12] as double?,
      fields[13] as DateTime?,
      fields[14] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.nome)
      ..writeByte(1)
      ..write(obj.email)
      ..writeByte(2)
      ..write(obj.senha)
      ..writeByte(3)
      ..write(obj.idade)
      ..writeByte(4)
      ..write(obj.genero)
      ..writeByte(5)
      ..write(obj.nivelAtividadeFisica)
      ..writeByte(6)
      ..write(obj.objetivo)
      ..writeByte(7)
      ..write(obj.caloriasConsumidas)
      ..writeByte(8)
      ..write(obj.mlsConsumidos)
      ..writeByte(9)
      ..write(obj.pesoAtual)
      ..writeByte(10)
      ..write(obj.pesoFoco)
      ..writeByte(11)
      ..write(obj.pesoInicial)
      ..writeByte(12)
      ..write(obj.altura)
      ..writeByte(13)
      ..write(obj.dataConsumo)
      ..writeByte(14)
      ..write(obj.dataConsumoAgua);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
