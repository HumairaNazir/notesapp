// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AddModelAdapter extends TypeAdapter<AddModel> {
  @override
  final int typeId = 0;

  @override
  AddModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AddModel(
      title: fields[0] as String,
      description: fields[1] as String,
      dateTime: fields[2] as DateTime,
      category: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AddModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.description)
      ..writeByte(2)
      ..write(obj.dateTime)
      ..writeByte(3)
      ..write(obj.category);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
