// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parfum_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ParfumModelAdapter extends TypeAdapter<ParfumModel> {
  @override
  final int typeId = 0;

  @override
  ParfumModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ParfumModel(
      id: fields[0] as String,
      nama: fields[1] as String,
      brand: fields[2] as String,
      category: fields[3] as String,
      rating: fields[4] as double,
      deskripsiWangi: fields[5] as String?,
      imageUrl: fields[6] as String?,
      isFavorite: fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, ParfumModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nama)
      ..writeByte(2)
      ..write(obj.brand)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.rating)
      ..writeByte(5)
      ..write(obj.deskripsiWangi)
      ..writeByte(6)
      ..write(obj.imageUrl)
      ..writeByte(7)
      ..write(obj.isFavorite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ParfumModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}