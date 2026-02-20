import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/app/fonts_configs.dart';
import '../../../../../configs/theme/theme_colors.dart';

class ExpandableText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final TextStyle? linkStyle;
  final int trimLines;

  const ExpandableText({
    super.key,
    required this.text,
    this.textStyle,
    this.linkStyle,
    this.trimLines = 3,
  });

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final descStyle = widget.textStyle ?? FontTheme.textTheme.bodyMedium;
    final linkStyle =
        widget.linkStyle ??
        FontTheme.textTheme.bodyMedium?.copyWith(
          color: ThemeColors.kThemeGreyColor,
          fontWeight: FontWeight.w500,
        );

    return LayoutBuilder(
      builder: (context, size) {
        final span = TextSpan(text: widget.text, style: descStyle);
        final tp = TextPainter(
          text: span,
          maxLines: widget.trimLines,
          textDirection: TextDirection.ltr,
        );
        tp.layout(maxWidth: size.maxWidth);
        final isOverflow = tp.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              style: descStyle,
              maxLines: isExpanded ? null : widget.trimLines,
              overflow: isExpanded
                  ? TextOverflow.visible
                  : TextOverflow.ellipsis,
            ),
            if (isOverflow)
              GestureDetector(
                onTap: () => setState(() => isExpanded = !isExpanded),
                child: Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: Text(
                    isExpanded ? "Read less" : "Read more",
                    style: linkStyle,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
