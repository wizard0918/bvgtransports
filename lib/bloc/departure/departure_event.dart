part of 'departure_bloc.dart';

@immutable
abstract class DepartureEvent {}

class GetDepartureEvent extends DepartureEvent {
  final String? id;
  final int? results;
  GetDepartureEvent({this.id, this.results});
}
