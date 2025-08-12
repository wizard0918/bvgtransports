import 'package:bvg_transport/routing/routes.dart';
import 'package:flutter/material.dart';
import '../constants/string_constants.dart';
import '../constants/icon_constants.dart';
import '../constants/app_dimensions.dart';
import '../constants/color_constants.dart';
import '../widgets/home_search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          HomeSearchBar(
            onTap: () =>
                Navigator.pushNamed(context, Routes.searchStationRoute),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              color: ColorConstants.grey100,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.s24,
                    0,
                    AppSpacing.s24,
                    AppSpacing.s40,
                  ),
                  child: Column(
                    spacing: AppSpacing.s16,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Emoji
                      Padding(
                        padding: const EdgeInsets.only(
                          top: AppSpacing.s40,
                          bottom: AppSpacing.s8,
                        ),
                        child: Text(
                          IconConstants.eyeEmoji,
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                      ),
                      Text(
                        StringConstants.homeTitle,
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      Text(
                        StringConstants.homeSubtitle,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        StringConstants.section1Title,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Text(
                        StringConstants.section1Body,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        StringConstants.section2Title,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Text(
                        StringConstants.section2Body,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
