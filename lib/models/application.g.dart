// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ApplicationAdapter extends TypeAdapter<Application> {
  @override
  final int typeId = 0;

  @override
  Application read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Application(
      entreprise: fields[0] as String,
      poste: fields[1] as String,
      lieu: fields[2] as String,
      date: fields[3] as DateTime,
      statut: fields[4] as StatutCandidature,
    );
  }

  @override
  void write(BinaryWriter writer, Application obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.entreprise)
      ..writeByte(1)
      ..write(obj.poste)
      ..writeByte(2)
      ..write(obj.lieu)
      ..writeByte(3)
      ..write(obj.date)
      ..writeByte(4)
      ..write(obj.statut);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApplicationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
