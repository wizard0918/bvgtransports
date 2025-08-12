import 'package:bvg_transport/models/operator_model.dart';

class LineModel {
  final String? type;
  final String? id;
  final String? fahrtNr;
  final String? name;
  final bool? public;
  final String? adminCode;
  final String? productName;
  final String? mode;
  final String? product;
  final OperatorModel? operatorInfo;

  LineModel({
    this.type,
    this.id,
    this.fahrtNr,
    this.name,
    this.public,
    this.adminCode,
    this.productName,
    this.mode,
    this.product,
    this.operatorInfo,
  });

  factory LineModel.fromJson(Map<String, dynamic> json) {
    return LineModel(
      type: json['type'] as String?,
      id: json['id'] as String?,
      fahrtNr: json['fahrtNr'] as String?,
      name: json['name'] as String?,
      public: json['public'] as bool?,
      adminCode: json['adminCode'] as String?,
      productName: json['productName'] as String?,
      mode: json['mode'] as String?,
      product: json['product'] as String?,
      operatorInfo: json['operator'] != null
          ? OperatorModel.fromJson(json['operator'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'id': id,
      'fahrtNr': fahrtNr,
      'name': name,
      'public': public,
      'adminCode': adminCode,
      'productName': productName,
      'mode': mode,
      'product': product,
      'operator': operatorInfo?.toJson(),
    };
  }
}
