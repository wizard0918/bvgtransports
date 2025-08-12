class ProductModel {
  final bool suburban;
  final bool subway;
  final bool tram;
  final bool bus;
  final bool ferry;
  final bool express;
  final bool regional;

  ProductModel({
    required this.suburban,
    required this.subway,
    required this.tram,
    required this.bus,
    required this.ferry,
    required this.express,
    required this.regional,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      suburban: json['suburban'] ?? false,
      subway: json['subway'] ?? false,
      tram: json['tram'] ?? false,
      bus: json['bus'] ?? false,
      ferry: json['ferry'] ?? false,
      express: json['express'] ?? false,
      regional: json['regional'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'suburban': suburban,
      'subway': subway,
      'tram': tram,
      'bus': bus,
      'ferry': ferry,
      'express': express,
      'regional': regional,
    };
  }
}
