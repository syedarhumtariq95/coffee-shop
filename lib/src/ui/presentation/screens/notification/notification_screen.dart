import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/texts/texts.dart';
import '../../../../configs/theme/theme_colors.dart';
import '../../../../configs/icons/icons_path.dart';

import 'list/notification_list.dart';
import 'widget/notification_card.dart';
import 'widget/notification_header_row.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.kThemeBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 0.08.sw,
                vertical: 0.02.sh,
              ),
              child: NotificationHeaderRow(
                backIconPath: CustomIconsPath.arrowleftPath,
                onBackTap: () => Navigator.pop(context),
                title: CustomTexts.notification,
              ),
            ),

            SizedBox(height: 12.h),

            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  return NotificationCard(notification: notifications[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
