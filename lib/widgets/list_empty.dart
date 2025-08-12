import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:bvg_transport/constants/icon_constants.dart';
import 'package:bvg_transport/constants/string_constants.dart';
import 'package:flutter/material.dart';

class ListEmpty extends StatelessWidget {
  const ListEmpty({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: AppSpacing.s40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            IconConstants.noDataEmoji,
            style: Theme.of(context).textTheme.displayLarge,
          ),
          SizedBox(height: 10),
          Text(
            StringConstants.noDataFound,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
