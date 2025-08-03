// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'candidatures.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StatutCandidatureAdapter extends TypeAdapter<StatutCandidature> {
  @override
  final int typeId = 1;

  @override
  StatutCandidature read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return StatutCandidature.enAttente;
      case 1:
        return StatutCandidature.entretien;
      case 2:
        return StatutCandidature.acceptee;
      case 3:
        return StatutCandidature.refusee;
      default:
        return StatutCandidature.enAttente;
    }
  }

  @override
  void write(BinaryWriter writer, StatutCandidature obj) {
    switch (obj) {
      case StatutCandidature.enAttente:
        writer.writeByte(0);
        break;
      case StatutCandidature.entretien:
        writer.writeByte(1);
        break;
      case StatutCandidature.acceptee:
        writer.writeByte(2);
        break;
      case StatutCandidature.refusee:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StatutCandidatureAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
