import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../configs/images/custom_image.dart';
import '../../../../../configs/images/images_path.dart';

import '../../../../../configs/router/routes.dart';
import '../../../../../configs/router/screen_navigation_service.dart';
import '../../../../../configs/theme/theme_colors.dart';
import '../../../bloc/listingDetail/listing_detail_bloc.dart';
import '../../cart/provider/cart_provider.dart';
import '../../detail/detail_screen.dart';
import '../../favourite/provider/favourite_provider.dart';

class ListItem extends StatelessWidget {
  final String docId;
  final String image;
  final String title;
  final String subtitle;
  final String rating;
  final String price;

  const ListItem({
    super.key,
    required this.docId,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = favoritesProvider.isFavorite(title);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) =>
                  ListingDetailBloc()..add(FetchProductDetail(docId)),
              child: const DetailScreen(),
            ),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(22.r),
                  child: CustomImage(
                    path: image,
                    height: 180.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8.h,
                  right: 16.w,
                  child: Row(
                    children: [
                      CustomImage(
                        path: CustomImagesPath.ratingstarPath,
                        height: 16.h,
                      ),
                      SizedBox(width: 4.w),
                      Text(rating, style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w600),
            ),
            Text(subtitle, style: const TextStyle(color: Colors.grey)),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Provider.of<CartProvider>(
                      context,
                      listen: false,
                    ).addToCart({
                      'image': image,
                      'title': title,
                      'subTitle': subtitle,
                      'price': price,
                    });
                  },
                  child: Container(
                    height: 40.h,
                    width: 40.w,
                    decoration: BoxDecoration(
                      color: ThemeColors.kThemeBrownColor,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(Icons.add, color: Colors.white, size: 24.sp),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
