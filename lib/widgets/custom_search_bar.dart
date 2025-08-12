import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:bvg_transport/constants/icon_constants.dart';
import 'package:bvg_transport/widgets/custom_svg_icon.dart';
import 'package:flutter/material.dart';
import '../constants/color_constants.dart';
import '../constants/string_constants.dart';

class CustomSearchBar extends StatefulWidget {
  final TextEditingController? searchController;
  final Function()? onBackTap;
  final Function(String)? onChanged;
  final Function()? onCancelTap;

  const CustomSearchBar({
    super.key,
    this.searchController,
    this.onBackTap,
    this.onChanged,
    this.onCancelTap,
  });

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  late TextEditingController _controller;
  bool _showCancelBtn = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.searchController ?? TextEditingController();
    _controller.addListener(() {
      setState(() {
        _showCancelBtn = _controller.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    if (widget.searchController == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: false,
      child: Column(
        children: [
          Row(
            spacing: AppSpacing.s4,
            children: [
              InkWell(
                onTap: widget.onBackTap,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: AppSpacing.s20,
                    right: AppSpacing.s12,
                  ),
                  child: CustomSvgIcon(
                    assetName: IconConstants.arrowLeftAltIcon,
                    size: 30,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    0,
                    AppSpacing.s16,
                    0,
                    AppSpacing.s16,
                  ),
                  child: TextField(
                    controller: _controller,
                    onChanged: widget.onChanged,
                    autofocus: true,
                    cursorHeight: AppSpacing.s16,
                    style: Theme.of(context).textTheme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: StringConstants.searchHint,
                      hintStyle: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: ColorConstants.grey600),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.s10,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
              ),
              if (_showCancelBtn)
                InkWell(
                  onTap: () {
                    _controller.clear();
                    setState(() {
                      _showCancelBtn = false;
                    });
                    widget.onCancelTap?.call();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: AppSpacing.s20,
                      left: AppSpacing.s12,
                    ),
                    child: CustomSvgIcon(
                      assetName: IconConstants.cancelIcon,
                      size: 30,
                    ),
                  ),
                ),
            ],
          ),
          const Divider(color: ColorConstants.black, height: 1),
        ],
      ),
    );
  }
}
