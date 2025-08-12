import 'package:bvg_transport/models/current_trip_position_model.dart';
import 'package:bvg_transport/models/line_model.dart';
import 'package:bvg_transport/models/remark_model.dart';
import 'package:bvg_transport/models/stop_model.dart';

class DeparturesResponse {
  final List<DepartureModel> departures;
  final int? realtimeDataUpdatedAt;

  DeparturesResponse({required this.departures, this.realtimeDataUpdatedAt});

  factory DeparturesResponse.fromJson(Map<String, dynamic> json) {
    return DeparturesResponse(
      departures: (json['departures'] as List<dynamic>)
          .map((e) => DepartureModel.fromJson(e))
          .toList(),
      realtimeDataUpdatedAt: json['realtimeDataUpdatedAt'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'departures': departures.map((e) => e.toJson()).toList(),
      'realtimeDataUpdatedAt': realtimeDataUpdatedAt,
    };
  }
}

class DepartureModel {
  final String? tripId;
  final StopModel? stop;
  final String? when;
  final String? plannedWhen;
  final int? delay;
  final String? platform;
  final String? plannedPlatform;
  final String? prognosisType;
  final String? direction;
  final String? provenance;
  final LineModel? line;
  final List<RemarkModel>? remarks;
  final dynamic origin;
  final StopModel? destination;
  final CurrentTripPositionModel? currentTripPosition;

  DepartureModel({
    this.tripId,
    this.stop,
    this.when,
    this.plannedWhen,
    this.delay,
    this.platform,
    this.plannedPlatform,
    this.prognosisType,
    this.direction,
    this.provenance,
    this.line,
    this.remarks,
    this.origin,
    this.destination,
    this.currentTripPosition,
  });

  factory DepartureModel.fromJson(Map<String, dynamic> json) {
    return DepartureModel(
      tripId: json['tripId'] as String?,
      stop: json['stop'] != null ? StopModel.fromJson(json['stop']) : null,
      when: json['when'] as String?,
      plannedWhen: json['plannedWhen'] as String?,
      delay: json['delay'] as int?,
      platform: json['platform'] as String?,
      plannedPlatform: json['plannedPlatform'] as String?,
      prognosisType: json['prognosisType'] as String?,
      direction: json['direction'] as String?,
      provenance: json['provenance'] as String?,
      line: json['line'] != null ? LineModel.fromJson(json['line']) : null,
      remarks: (json['remarks'] as List<dynamic>?)
          ?.map((e) => RemarkModel.fromJson(e))
          .toList(),
      origin: json['origin'],
      destination: json['destination'] != null
          ? StopModel.fromJson(json['destination'])
          : null,
      currentTripPosition: json['currentTripPosition'] != null
          ? CurrentTripPositionModel.fromJson(json['currentTripPosition'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tripId': tripId,
      'stop': stop?.toJson(),
      'when': when,
      'plannedWhen': plannedWhen,
      'delay': delay,
      'platform': platform,
      'plannedPlatform': plannedPlatform,
      'prognosisType': prognosisType,
      'direction': direction,
      'provenance': provenance,
      'line': line?.toJson(),
      'remarks': remarks?.map((e) => e.toJson()).toList(),
      'origin': origin,
      'destination': destination?.toJson(),
      'currentTripPosition': currentTripPosition?.toJson(),
    };
  }
}
