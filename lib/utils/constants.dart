const int apiStatusCode = 200;
const int numberOfResult = 30;
Map<String, String> apiHeader = {"Accept": "application/json"};

class DateFormats {
  static const String dateMMDDYYYY = "MM-dd-yyyy";
  static const String dateDDMMYYYY = "dd-MM-yyyy";
  static const String timeHHmm = "HH:mm"; // 24-hour
  static const String timehhmmA = "hh:mm a"; // 12-hour with AM/PM
}
