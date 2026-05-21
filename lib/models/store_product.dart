import 'package:hive/hive.dart';

part 'store_product.g.dart';

@HiveType(typeId: 0)
class StoreProduct extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String? imageUrl;

  @HiveField(3)
  final double? price;

  @HiveField(4)
  final double? rating;

  @HiveField(5)
  final double? rateCount;

  @HiveField(6)
  final String? description;

  StoreProduct({
    required this.id,
    required this.title,
    this.imageUrl,
    this.price,
    this.rating,
    this.rateCount,
    this.description,
  });

  factory StoreProduct.fromJson(Map<String, dynamic> json) {
    return StoreProduct(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'Unknown',
      price: (json['price'] as num?)?.toDouble(),
      imageUrl: json['image'] as String?,
      rating: json['rating'] != null
          ? (json['rating']['rate'] as num?)?.toDouble()
          : null,
      rateCount: json['rating'] != null
          ? (json['rating']['count'] as num?)?.toDouble()
          : null,
      description: json['description'] as String?,
    );
  }
}
