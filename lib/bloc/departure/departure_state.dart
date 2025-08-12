part of 'departure_bloc.dart';

@immutable
abstract class DepartureState {}

class DepartureInitialState extends DepartureState {}

class DepartureLoadingState extends DepartureState {}

class DepartureSuccessState extends DepartureState {
  final DeparturesResponse? departure;
  DepartureSuccessState({this.departure});
}

class DepartureErrorState extends DepartureState {
  final String? error;
  DepartureErrorState({this.error});
}
