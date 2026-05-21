// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_product.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StoreProductAdapter extends TypeAdapter<StoreProduct> {
  @override
  final int typeId = 0;

  @override
  StoreProduct read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StoreProduct(
      id: fields[0] as int,
      title: fields[1] as String,
      imageUrl: fields[2] as String?,
      price: fields[3] as double?,
      rating: fields[4] as double?,
      rateCount: fields[5] as double?,
      description: fields[6] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, StoreProduct obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.imageUrl)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.rating)
      ..writeByte(5)
      ..write(obj.rateCount)
      ..writeByte(6)
      ..write(obj.description);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StoreProductAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
