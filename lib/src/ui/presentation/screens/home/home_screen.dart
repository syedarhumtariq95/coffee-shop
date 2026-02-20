import 'package:coffee_shop_ui/src/ui/presentation/screens/home/widgets/custom_category_card.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/home/widgets/list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/dependency_injection/dependency_injection.dart';
import '../../bloc/listing/listing_bloc.dart';
import 'widgets/custom_dropdown.dart';
import 'widgets/custom_searchfield.dart';
import '../../../../configs/app/fonts_configs.dart';
import '../../../../configs/images/custom_image.dart';
import '../../../../configs/images/images_path.dart';
import '../../../../configs/texts/texts.dart';
import '../../../../configs/theme/theme_colors.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onProfileTap;

  const HomeScreen({super.key, this.onProfileTap});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    DI.i<ListingBloc>().add(FetchProducts());
  }

  String? selectedLocation;

  final List<String> locations = [
    "Karachi, Pakistan",
    "Lahore, Pakistan",
    "Islamabad, Pakistan",
    "Peshawar, Pakistan",
  ];
  final List<String> categories = [
    "All Coffee",
    "Machiato",
    "Latte",
    "American",
    "Coffee",
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.kThemeBackgroundColor,
      body: Column(
        children: [
          SizedBox(
            height: 0.45.sh,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 0.4.sh,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        ThemeColors.kThemeBlacksColor,
                        ThemeColors.kThemeBlackssColor,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.topRight,
                    ),
                  ),
                ),

                Positioned(
                  top: 0.05.sh,
                  left: 0.05.sw,
                  right: 0.05.sw,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        CustomTexts.location,
                        style: FontTheme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: ThemeColors.kThemeGreyColor,
                          fontSize: 20.sp,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      SizedBox(
                        width: 0.6.sw,
                        child: CustomLocationDropdown(
                          value: selectedLocation,
                          items: locations,
                          onChanged: (val) {
                            setState(() {
                              selectedLocation = val;
                            });
                          },
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          Container(
                            width: 0.7.sw,
                            height: 68.h,
                            child: CustomSearchField(
                              placeholder: CustomTexts.searchCoffee,
                              prefixIcon: SizedBox(
                                height: 32.h,
                                child: CustomImage(
                                  path: CustomImagesPath.searchWhiteLogoPath,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Spacer(),
                          Container(
                            height: 58.h,
                            width: 58.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: ThemeColors.kThemeBrownColor,
                            ),
                            child: Center(
                              child: CustomImage(
                                height: 34.h,
                                path: CustomImagesPath.filterWhitePath,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: 0.3.sh,
                  left: 0.05.sw,
                  right: 0.05.sw,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30.r),
                    child: CustomImage(
                      height: 0.2.sh,
                      path: CustomImagesPath.posterPath,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 80.h),
          SizedBox(
            height: 45.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              itemCount: categories.length,
              separatorBuilder: (_, __) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                return CategoryCard(
                  title: categories[index],
                  isSelected: index == selectedIndex,
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                );
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: BlocBuilder<ListingBloc, ListingState>(
                builder: (context, state) {
                  if (state is ListingLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ListingLoaded) {
                    final products = state.listings;
                    return GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12.h,
                      crossAxisSpacing: 14.w,
                      childAspectRatio: 0.55.sw / 0.38.sh,
                      children: List.generate(products.length, (index) {
                        final item = products[index];

                        return ListItem(
                          docId: item.id,
                          image: item.imageUrl,
                          title: item.title,
                          subtitle: item.subTitle,
                          rating: item.rating.toString(),
                          price: item.price.toString(),
                        );
                      }),
                    );
                  } else if (state is ListingError) {
                    return Center(child: Text(state.message));
                  }
                  return Container();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
