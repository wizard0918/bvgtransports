part of 'search_location_bloc.dart';

@immutable
abstract class SearchLocationEvent {}

class GetSearchLocationEvent extends SearchLocationEvent {
  final String? searchQuery;
  GetSearchLocationEvent({this.searchQuery});
}
