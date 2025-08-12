import 'dart:convert';
import 'dart:developer';
import 'package:bvg_transport/networking/api_constants.dart';
import 'package:intl/intl.dart';

void logApiResponse({
  required String method,
  required String url,
  int? statusCode,
  dynamic requestParams,
  dynamic response,
  dynamic error,
}) {
  log(
    jsonEncode({
      "method": method,
      "apiURL": "${ApiConstants.baseUrl}$url",
      "statusCode": statusCode,
      "requestParams": response != null ? jsonEncode(response) : null,
      "response": response != null ? jsonEncode(response) : null,
      "error": error?.toString(),
    }),
  );
}

String dateTimeFormat({required dynamic dateTime, required String formatKey}) {
  try {
    final dt = dateTime is DateTime
        ? dateTime
        : DateTime.parse(dateTime.toString());
    return DateFormat(formatKey).format(dt);
  } catch (_) {
    return "";
  }
}
