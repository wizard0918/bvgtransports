import 'package:bloc/bloc.dart';
import 'package:bvg_transport/models/departure_list_model.dart';
import 'package:bvg_transport/networking/api_constants.dart';
import 'package:bvg_transport/networking/api_functions.dart';
import 'package:bvg_transport/utils/constants.dart';
import 'package:meta/meta.dart';

part 'departure_event.dart';
part 'departure_state.dart';

class DepartureBloc extends Bloc<DepartureEvent, DepartureState> {
  DepartureBloc() : super(DepartureInitialState()) {
    on<GetDepartureEvent>((event, emit) async {
      try {
        emit(DepartureLoadingState());
        final response = await ApiService().get(
          ApiConstants.departureEndpoint(id: event.id, results: event.results),
        );

        if (response?.statusCode == apiStatusCode) {
          final DeparturesResponse departuresResponse =
              DeparturesResponse.fromJson(response?.data);
          emit(DepartureSuccessState(departure: departuresResponse));
        } else {
          emit(
            DepartureErrorState(
              error: "API failed with status code: ${response?.statusCode}",
            ),
          );
        }
      } catch (e) {
        emit(DepartureErrorState(error: e.toString()));
      }
    });
  }
}
