import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../configs/theme/theme_colors.dart';

class SlideSelector extends StatefulWidget {
  final List<String> items;
  final void Function(int)? onSelected;

  const SlideSelector({super.key, required this.items, this.onSelected});

  @override
  State<SlideSelector> createState() => _SlideSelectorState();
}

class _SlideSelectorState extends State<SlideSelector> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final double itemWidth =
        (MediaQuery.of(context).size.width - 38.w) / widget.items.length;

    return Container(
      height: 54.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: ThemeColors.kBoxxGreyColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            left: selectedIndex * itemWidth,
            top: 0,
            bottom: 0,
            child: Container(
              width: 200.w,
              decoration: BoxDecoration(
                color: ThemeColors.kThemeBrownColor,
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
          ),
          Row(
            children: List.generate(widget.items.length, (index) {
              final bool isSelected = selectedIndex == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                    if (widget.onSelected != null) widget.onSelected!(index);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    child: Text(
                      widget.items[index],
                      style: TextStyle(
                        color: isSelected
                            ? ThemeColors.kFontWhiteColor
                            : ThemeColors.kFontBlackColor,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
