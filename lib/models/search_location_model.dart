import 'dart:convert';
import 'package:bvg_transport/models/location_model.dart';
import 'package:bvg_transport/models/product_model.dart';

class SearchLocationModel {
  final String type;
  final String? id;
  final String? name;
  final LocationModel? location;
  final ProductModel? products;
  final double? latitude;
  final double? longitude;
  final String? address;
  final bool? poi;

  SearchLocationModel({
    required this.type,
    this.id,
    this.name,
    this.location,
    this.products,
    this.latitude,
    this.longitude,
    this.address,
    this.poi,
  });

  factory SearchLocationModel.fromJson(Map<String, dynamic> json) {
    return SearchLocationModel(
      type: json['type'] ?? '',
      id: json['id']?.toString(),
      name: json['name'],
      location: json['location'] != null
          ? LocationModel.fromJson(json['location'])
          : null,
      products: json['products'] != null
          ? ProductModel.fromJson(json['products'])
          : null,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      address: json['address'],
      poi: json['poi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'id': id,
      'name': name,
      'location': location?.toJson(),
      'products': products?.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'poi': poi,
    };
  }

  static List<SearchLocationModel> listFromJson(String str) {
    final jsonData = json.decode(str);
    return List<SearchLocationModel>.from(
      jsonData.map((item) => SearchLocationModel.fromJson(item)),
    );
  }
}
