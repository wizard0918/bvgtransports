import 'package:bloc/bloc.dart';
import 'package:bvg_transport/networking/api_constants.dart';
import 'package:bvg_transport/networking/api_functions.dart';
import 'package:bvg_transport/utils/constants.dart';
import 'package:meta/meta.dart';
import 'package:bvg_transport/models/search_location_model.dart';

part 'search_location_event.dart';
part 'search_location_state.dart';

class SearchLocationBloc
    extends Bloc<SearchLocationEvent, SearchLocationState> {
  SearchLocationBloc() : super(SearchLocationInitialState()) {
    on<GetSearchLocationEvent>((event, emit) async {
      try {
        emit(SearchLocationLoadingState());
        final response = await ApiService().get(
          ApiConstants.searchLocationsEndpoint(event.searchQuery),
        );

        if (response?.statusCode == apiStatusCode) {
          final List<SearchLocationModel> locations =
              (response?.data as List<dynamic>)
                  .map((e) => SearchLocationModel.fromJson(e))
                  .toList();
          emit(SearchLocationSuccessState(searchLocation: locations));
        } else {
          emit(
            SearchLocationErrorState(
              error: "API failed with status code: ${response?.statusCode}",
            ),
          );
        }
      } catch (e) {
        emit(SearchLocationErrorState(error: e.toString()));
      }
    });
  }
}
