class RemarkModel {
  final String? type;
  final String? code;
  final String? text;

  RemarkModel({this.type, this.code, this.text});

  factory RemarkModel.fromJson(Map<String, dynamic> json) {
    return RemarkModel(
      type: json['type'] as String?,
      code: json['code'] as String?,
      text: json['text'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'type': type, 'code': code, 'text': text};
  }
}
