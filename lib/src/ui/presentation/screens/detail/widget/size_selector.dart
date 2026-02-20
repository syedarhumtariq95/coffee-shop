import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../configs/theme/theme_colors.dart';

class SizeSelector extends StatefulWidget {
  final void Function(String)? onSelected;

  const SizeSelector({super.key, this.onSelected});

  @override
  State<SizeSelector> createState() => _SizeSelectorState();
}

class _SizeSelectorState extends State<SizeSelector> {
  String selectedSize = '';

  final List<String> sizes = ['S', 'M', 'L'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: sizes.map((size) {
        final bool isSelected = selectedSize == size;
        final int index = sizes.indexOf(size);

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedSize = size;
            });
            if (widget.onSelected != null) widget.onSelected!(size);
          },
          child: Container(
            margin: EdgeInsets.only(
              right: index != sizes.length - 1 ? 20.w : 0,
            ),
            height: 52.h,
            width: 106.w,
            decoration: BoxDecoration(
              color: isSelected
                  ? ThemeColors.kThemeBrownColor.withOpacity(0.15)
                  : ThemeColors.kFontWhiteColor,
              borderRadius: BorderRadius.circular(16.r),

              border: Border.all(
                color: isSelected
                    ? ThemeColors.kThemeBrownColor
                    : ThemeColors.kLineGreyColor,
                width: 2,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              size,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: isSelected ? ThemeColors.kThemeBrownColor : Colors.black,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
