import 'package:equatable/equatable.dart';

/// A single dish that can be browsed and ordered.
class Food extends Equatable {
  Food({
    this.id,
    this.name,
    this.restaurant,
    this.description,
    this.price,
    this.rating,
    this.deliveryMinutes,
    this.image,
  });

  String? id;
  String? name;
  String? restaurant;
  String? description;
  double? price;
  double? rating;
  int? deliveryMinutes;
  String? image;

  @override
  List<Object?> get props => [id];
}
