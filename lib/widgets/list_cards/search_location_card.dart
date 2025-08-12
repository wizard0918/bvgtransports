import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:bvg_transport/constants/color_constants.dart';
import 'package:bvg_transport/constants/icon_constants.dart';
import 'package:bvg_transport/models/search_location_model.dart';
import 'package:bvg_transport/widgets/custom_svg_icon.dart';
import 'package:flutter/material.dart';

class SearchLocationCard extends StatefulWidget {
  final SearchLocationModel? item;
  final Function()? onCardPress;
  const SearchLocationCard({super.key, this.item, this.onCardPress});

  @override
  State<SearchLocationCard> createState() => _SearchLocationCardState();
}

class _SearchLocationCardState extends State<SearchLocationCard> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onCardPress,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.s16,
              horizontal: AppSpacing.s16,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s12,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.s2),
                  child: CustomSvgIcon(
                    assetName: IconConstants.exploreNearbyIcon,
                    size: 28,
                  ),
                ),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${widget.item?.name}",
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppSpacing.s4),
                            if (widget.item?.products != null)
                              Row(
                                spacing: AppSpacing.s4,
                                children: [
                                  if (widget.item?.products?.suburban == true)
                                    CustomSvgIcon(
                                      assetName: IconConstants.suburbanIcon,
                                      size: 20,
                                    ),
                                  if (widget.item?.products?.subway == true)
                                    CustomSvgIcon(
                                      assetName: IconConstants.subwayIcon,
                                      size: 20,
                                    ),
                                  if (widget.item?.products?.tram == true)
                                    CustomSvgIcon(
                                      assetName: IconConstants.tramIcon,
                                      size: 20,
                                    ),
                                  if (widget.item?.products?.bus == true)
                                    CustomSvgIcon(
                                      assetName: IconConstants.busIcon,
                                      size: 20,
                                    ),
                                  if (widget.item?.products?.ferry == true)
                                    CustomSvgIcon(
                                      assetName: IconConstants.ferryIcon,
                                      size: 20,
                                    ),
                                  if (widget.item?.products?.express == true)
                                    CustomSvgIcon(
                                      assetName: IconConstants.expressIcon,
                                      size: 20,
                                    ),
                                  if (widget.item?.products?.regional == true)
                                    CustomSvgIcon(
                                      assetName: IconConstants.regionalIcon,
                                      size: 20,
                                    ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: AppSpacing.s10),
                        alignment: Alignment.center,
                        child: CustomSvgIcon(
                          assetName: IconConstants.chevronRightIcon,
                          size: 30,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(color: ColorConstants.grey100, height: 0.5),
        ],
      ),
    );
  }
}
