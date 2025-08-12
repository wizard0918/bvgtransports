import 'dart:async';
import 'package:bvg_transport/bloc/search_location/search_location_bloc.dart';
import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:bvg_transport/models/routing_model.dart';
import 'package:bvg_transport/routing/routes.dart';
import 'package:bvg_transport/widgets/custom_loader.dart';
import 'package:bvg_transport/widgets/custom_search_bar.dart';
import 'package:bvg_transport/widgets/list_cards/search_location_card.dart';
import 'package:bvg_transport/widgets/list_empty.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchStationScreen extends StatefulWidget {
  const SearchStationScreen({super.key});

  @override
  State<SearchStationScreen> createState() => _SearchStationScreenState();
}

class _SearchStationScreenState extends State<SearchStationScreen> {
  SearchLocationBloc searchLocationBloc = SearchLocationBloc();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  handleSearch({String? value}) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(seconds: 1), () {
      searchLocationBloc.add(GetSearchLocationEvent(searchQuery: value));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomSearchBar(
            onBackTap: () => Navigator.pop(context),
            onCancelTap: () => handleSearch(value: ""),
            onChanged: (value) => handleSearch(value: value),
          ),
          Flexible(
            child: BlocConsumer<SearchLocationBloc, SearchLocationState>(
              bloc: searchLocationBloc,
              listener: (context, state) {},
              builder: (context, state) {
                if (state is SearchLocationLoadingState) {
                  return CustomLoader();
                } else if (state is SearchLocationSuccessState) {
                  final stops = state.searchLocation
                      ?.where((item) => item.type.toLowerCase() == 'stop')
                      .toList();

                  if (stops == null || stops.isEmpty) {
                    return ListEmpty();
                  }

                  return ListView.builder(
                    itemCount: stops.length,
                    padding: EdgeInsets.fromLTRB(
                      0,
                      AppSpacing.s2,
                      0,
                      AppSpacing.s40,
                    ),
                    itemBuilder: (context, index) {
                      return SearchLocationCard(
                        item: state.searchLocation?[index],
                        onCardPress: () => Navigator.pushNamed(
                          context,
                          Routes.departureListRoute,
                          arguments: DepartureScreenArgs(
                            id: stops[index].id,
                            name: stops[index].name,
                          ),
                        ),
                      );
                    },
                  );
                }
                return Container();
              },
            ),
          ),
        ],
      ),
    );
  }
}
