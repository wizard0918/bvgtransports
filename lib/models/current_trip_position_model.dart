class CurrentTripPositionModel {
  final String? type;
  final double? latitude;
  final double? longitude;

  CurrentTripPositionModel({this.type, this.latitude, this.longitude});

  factory CurrentTripPositionModel.fromJson(Map<String, dynamic> json) {
    return CurrentTripPositionModel(
      type: json['type'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'type': type, 'latitude': latitude, 'longitude': longitude};
  }
}
