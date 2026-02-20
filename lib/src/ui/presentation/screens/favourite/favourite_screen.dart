import 'package:coffee_shop_ui/src/ui/presentation/screens/favourite/provider/favourite_provider.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/favourite/widgets/favourite_header_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../configs/texts/texts.dart';
import '../../../../configs/theme/theme_colors.dart';
import '../home/widgets/header_row.dart';
import '../home/widgets/list_item.dart';

class FavouriteScreen extends StatelessWidget {
  final VoidCallback? onProfileTap;

  const FavouriteScreen({super.key, this.onProfileTap});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final favorites = favoritesProvider.favorites;

    return Scaffold(
      backgroundColor: ThemeColors.kThemeBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 0.08.sw,
                vertical: 0.02.sh,
              ),
              child: FavouriteHeaderRow(title: CustomTexts.favourite),
            ),

            Expanded(
              child: favorites.isEmpty
                  ? const SizedBox()
                  : Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: GridView.builder(
                        itemCount: favorites.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 14.h,
                          crossAxisSpacing: 14.w,
                          childAspectRatio: 0.55.sw / 0.38.sh,
                        ),
                        itemBuilder: (context, index) {
                          final item = favorites[index];
                          return ListItem(
                            docId: item['id'],
                            image: item['image'],
                            title: item['title'],
                            subtitle: item['subtitle'],
                            rating: item['rating'],
                            price: item['price'],
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
