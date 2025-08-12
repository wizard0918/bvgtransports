import 'package:bvg_transport/bloc/departure/departure_bloc.dart';
import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:bvg_transport/models/routing_model.dart';
import 'package:bvg_transport/utils/constants.dart';
import 'package:bvg_transport/widgets/custom_loader.dart';
import 'package:bvg_transport/widgets/departure_app_bar.dart';
import 'package:bvg_transport/widgets/list_cards/departure_card.dart';
import 'package:bvg_transport/widgets/list_empty.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DepartureListScreen extends StatefulWidget {
  final DepartureScreenArgs? args;
  const DepartureListScreen({super.key, this.args});

  @override
  State<DepartureListScreen> createState() => _DepartureListScreenState();
}

class _DepartureListScreenState extends State<DepartureListScreen> {
  DepartureBloc departureBloc = DepartureBloc();

  @override
  void initState() {
    super.initState();
    handleDepartureApi();
  }

  handleDepartureApi() {
    departureBloc.add(
      GetDepartureEvent(id: widget.args?.id ?? "", results: numberOfResult),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          DepartureAppBar(
            headerTitle: widget.args?.name ?? "",
            onCloseTap: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
          Flexible(
            child: BlocConsumer<DepartureBloc, DepartureState>(
              bloc: departureBloc,
              listener: (context, state) {},
              builder: (context, state) {
                if (state is DepartureLoadingState) {
                  return CustomLoader();
                } else if (state is DepartureSuccessState) {
                  if (state.departure!.departures.isEmpty) {
                    return ListEmpty();
                  }
                  List departuresSorted = List.from(
                    state.departure!.departures,
                  );

                  departuresSorted.sort((a, b) {
                    DateTime dateA = a.plannedWhen is DateTime
                        ? a.plannedWhen
                        : DateTime.parse(a.plannedWhen);
                    DateTime dateB = b.plannedWhen is DateTime
                        ? b.plannedWhen
                        : DateTime.parse(b.plannedWhen);

                    return dateA.compareTo(dateB);
                  });

                  return ListView.builder(
                    itemCount: departuresSorted.length,
                    padding: EdgeInsets.fromLTRB(
                      0,
                      AppSpacing.s2,
                      0,
                      AppSpacing.s40,
                    ),
                    itemBuilder: (context, index) {
                      return DepartureCard(item: departuresSorted[index]);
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
