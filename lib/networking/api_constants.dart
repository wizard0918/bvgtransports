import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String baseUrl = dotenv.env['baseUrl'] ?? "";

  //End Points
  static String searchLocationsEndpoint(String? searchQuery) =>
      "/locations?query=$searchQuery";
  static String departureEndpoint({String? id, int? results}) =>
      "/stops/$id/departures?results=$results";
}
