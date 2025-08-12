part of 'search_location_bloc.dart';

@immutable
abstract class SearchLocationState {}

class SearchLocationInitialState extends SearchLocationState {}

class SearchLocationLoadingState extends SearchLocationState {}

class SearchLocationSuccessState extends SearchLocationState {
  final List<SearchLocationModel>? searchLocation;
  SearchLocationSuccessState({this.searchLocation});
}

class SearchLocationErrorState extends SearchLocationState {
  final String? error;
  SearchLocationErrorState({this.error});
}
