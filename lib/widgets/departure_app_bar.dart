import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:bvg_transport/constants/icon_constants.dart';
import 'package:bvg_transport/widgets/custom_svg_icon.dart';
import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

class DepartureAppBar extends StatefulWidget {
  final String? headerTitle;
  final Function()? onCloseTap;

  const DepartureAppBar({super.key, this.headerTitle, this.onCloseTap});

  @override
  State<DepartureAppBar> createState() => _DepartureAppBarState();
}

class _DepartureAppBarState extends State<DepartureAppBar> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: false,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    0,
                    AppSpacing.s20,
                    0,
                    AppSpacing.s20,
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: AppSpacing.s32),
                      Expanded(
                        child: Text(
                          widget.headerTitle ?? '',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      InkWell(
                        onTap: widget.onCloseTap,
                        child: CustomSvgIcon(
                          assetName: IconConstants.closeIcon,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s20),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: ColorConstants.black, height: 1.5),
        ],
      ),
    );
  }
}
