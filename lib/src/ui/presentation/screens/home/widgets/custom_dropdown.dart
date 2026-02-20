import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/texts/texts.dart';
import '../../../../../configs/theme/theme_colors.dart';

class CustomLocationDropdown extends StatelessWidget {
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const CustomLocationDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,

        // remove default icon
        icon: const SizedBox.shrink(),
        iconSize: 0,

        // dropdown background
        dropdownColor: Colors.black,

        // text style selected value
        style: TextStyle(fontSize: 20.sp, color: Colors.white),

        // hint nothing selected
        hint: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              CustomTexts.selectLocation,
              style: TextStyle(
                fontSize: 20.sp,
                color: ThemeColors.kFontGreyLocationColor,
              ),
            ),
            SizedBox(width: 6.w),
            Icon(Icons.keyboard_arrow_down, size: 22.sp, color: Colors.white),
          ],
        ),

        // selected item icon never
        selectedItemBuilder: (context) {
          return items.map((e) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  e,
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: ThemeColors.kThemeGreyColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(width: 6.w),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 22.sp,
                  color: Colors.white,
                ),
              ],
            );
          }).toList();
        },

        // dropdown menu items
        items: items.map((e) {
          return DropdownMenuItem<String>(
            value: e,
            child: Text(
              e,
              style: TextStyle(fontSize: 18.sp, color: Colors.white),
            ),
          );
        }).toList(),

        onChanged: onChanged,
      ),
    );
  }
}
