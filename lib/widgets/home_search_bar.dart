import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:bvg_transport/constants/icon_constants.dart';
import 'package:bvg_transport/widgets/custom_svg_icon.dart';
import 'package:flutter/material.dart';
import '../constants/color_constants.dart';
import '../constants/string_constants.dart';

class HomeSearchBar extends StatelessWidget {
  final Function()? onTap;

  const HomeSearchBar({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s20,
              AppSpacing.s24,
              AppSpacing.s20,
              AppSpacing.s24,
            ),
            child: TextField(
              onTap: onTap,
              readOnly: true,
              decoration: InputDecoration(
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(
                    left: AppSpacing.s20,
                    right: AppSpacing.s12,
                  ),
                  child: CustomSvgIcon(
                    assetName: IconConstants.searchIcon,
                    size: 30,
                  ),
                ),
                hintText: StringConstants.searchHint,
                hintStyle: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: ColorConstants.grey600),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(
                    color: ColorConstants.grey300,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(
                    color: ColorConstants.grey600,
                    width: 1.5,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(
                    color: ColorConstants.grey600,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
          const Divider(color: ColorConstants.black, height: 1),
        ],
      ),
    );
  }
}
