class OperatorModel {
  final String? type;
  final String? id;
  final String? name;

  OperatorModel({this.type, this.id, this.name});

  factory OperatorModel.fromJson(Map<String, dynamic> json) {
    return OperatorModel(
      type: json['type'] as String?,
      id: json['id'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'type': type, 'id': id, 'name': name};
  }
}
