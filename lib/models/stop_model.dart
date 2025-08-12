import 'package:bvg_transport/models/location_model.dart';
import 'package:bvg_transport/models/product_model.dart';

class StopModel {
  final String? type;
  final String? id;
  final String? name;
  final LocationModel? location;
  final ProductModel? products;

  StopModel({this.type, this.id, this.name, this.location, this.products});

  factory StopModel.fromJson(Map<String, dynamic> json) {
    return StopModel(
      type: json['type'] as String?,
      id: json['id'] as String?,
      name: json['name'] as String?,
      location: json['location'] != null
          ? LocationModel.fromJson(json['location'])
          : null,
      products: json['products'] != null
          ? ProductModel.fromJson(json['products'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'id': id,
      'name': name,
      'location': location?.toJson(),
      'products': products?.toJson(),
    };
  }
}
