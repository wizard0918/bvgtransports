import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:bvg_transport/constants/color_constants.dart';
import 'package:bvg_transport/constants/icon_constants.dart';
import 'package:bvg_transport/constants/string_constants.dart';
import 'package:bvg_transport/models/departure_list_model.dart';
import 'package:bvg_transport/utils/constants.dart';
import 'package:bvg_transport/utils/functions.dart';
import 'package:bvg_transport/widgets/custom_svg_icon.dart';
import 'package:flutter/material.dart';

class DepartureCard extends StatefulWidget {
  final DepartureModel? item;
  const DepartureCard({super.key, this.item});

  @override
  State<DepartureCard> createState() => _DepartureCardState();
}

class _DepartureCardState extends State<DepartureCard> {
  String getProductIcon(String? productIcon) {
    switch (productIcon!.toLowerCase()) {
      case 'suburban':
        return IconConstants.suburbanIcon;
      case 'subway':
        return IconConstants.subwayIcon;
      case 'tram':
        return IconConstants.tramIcon;
      case 'bus':
        return IconConstants.busIcon;
      case 'ferry':
        return IconConstants.ferryIcon;
      case 'express':
        return IconConstants.expressIcon;
      case 'regional':
        return IconConstants.regionalIcon;
      default:
        return 'Unknown Transport';
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDelayed = ((widget.item?.delay ?? 0) > 0);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.s16,
            horizontal: AppSpacing.s16,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: AppSpacing.s2,
                      children: [
                        CustomSvgIcon(
                          assetName: getProductIcon(widget.item?.line?.product),
                          size: 20,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.s8,
                            vertical: AppSpacing.s2,
                          ),
                          decoration: BoxDecoration(
                            color: ColorConstants.white,
                            borderRadius: BorderRadius.circular(
                              AppRadius.small,
                            ),
                            border: Border.all(
                              color: ColorConstants.black,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            "${widget.item?.line?.name}",
                            style: Theme.of(
                              context,
                            ).textTheme.labelLarge?.copyWith(height: 1),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    Text(
                      "${widget.item?.direction}",
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.s2),
                    RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontSize: AppFontSize.f16,
                        ),
                        children: [
                          TextSpan(text: "${widget.item?.destination?.name}"),
                          if (widget.item?.plannedPlatform != null) ...[
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.s4,
                                ),
                                alignment: Alignment.center,
                                width: AppSpacing.s4,
                                height: AppSpacing.s4,
                                decoration: BoxDecoration(
                                  color: ColorConstants.black,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            TextSpan(
                              text:
                                  "${StringConstants.platform} ${widget.item?.plannedPlatform}",
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: AppSpacing.s12),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s8,
                  vertical: AppSpacing.s20,
                ),
                decoration: BoxDecoration(
                  color: isDelayed
                      ? ColorConstants.red50
                      : ColorConstants.successBg,
                  borderRadius: BorderRadius.circular(AppRadius.small),
                ),
                child: Column(
                  children: [
                    Text(
                      dateTimeFormat(
                        dateTime: widget.item?.plannedWhen,
                        formatKey: DateFormats.timeHHmm,
                      ),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isDelayed
                            ? ColorConstants.errorText
                            : ColorConstants.successText,
                      ),
                    ),
                    Text(
                      isDelayed
                          ? StringConstants.delayed
                          : StringConstants.onTime,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isDelayed
                            ? ColorConstants.errorText
                            : ColorConstants.successText,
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
    );
  }
}
