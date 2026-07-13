import 'package:equatable/equatable.dart';

/// A single dish that can be browsed and ordered.
class Food extends Equatable {
  const Food({
    required this.id,
    required this.name,
    required this.restaurant,
    required this.description,
    required this.price,
    required this.rating,
    required this.deliveryMinutes,
    required this.image,
  });

  final String id;
  final String name;
  final String restaurant;
  final String description;
  final double price;
  final double rating;
  final int deliveryMinutes;
  final String image;

  @override
  List<Object?> get props => [id];
}
