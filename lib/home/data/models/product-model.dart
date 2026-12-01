import 'package:elevate/core/utils/assets.dart';
import 'package:elevate/home/data/models/rating-model.dart';

class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String? category;
  final String image;
  final RatingModel rating;

  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    this.category,
    required this.image,
    required this.rating,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      image: json['image'] as String? ?? '',
      rating: json['rating'] != null
          ? RatingModel.fromJson(json['rating'] as Map<String, dynamic>)
          : const RatingModel(rate: 0.0, count: 0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': rating.toJson(),
    };
  }

 
  factory ProductModel.dummy() {
    return const ProductModel(
      id: 0,
      title: 'Nike Air Jordan',
      price: 1200.0,
      description: 'Nike shoes flexible for running and daily use',
      category: 'shoes',
      image: Assets.assetsImagesTest,
      rating: RatingModel(rate: 4.5, count: 100),
    );
  }
}

