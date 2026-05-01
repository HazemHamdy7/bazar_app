import '../../domain/entities/product.dart';
import 'category_model.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.title,
    required super.slug,
    required super.price,
    required super.description,
    required super.category,
    required super.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String,
      slug: json['slug'] as String,
      price: json['price'] as int,
      description: json['description'] as String,
      category: CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      images: (json['images'] as List<dynamic>).map((item) => item as String).toList(),
    );
  }
}
