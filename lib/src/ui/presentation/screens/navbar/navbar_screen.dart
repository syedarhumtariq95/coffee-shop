import 'package:coffee_shop_ui/src/ui/presentation/screens/cart/cart_screen.dart';

import 'package:coffee_shop_ui/src/ui/presentation/screens/notification/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../configs/theme/theme_colors.dart';
import '../../../generics/widgets/navigation/custom_bottom_navbar.dart';

import '../favourite/favourite_screen.dart';
import '../home/home_screen.dart';

class NavbarScreen extends StatefulWidget {
  final int initialIndex;
  const NavbarScreen({super.key, this.initialIndex = 0});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  late int _selectedIndex;
  late final List<Widget> _screens;
  ModalRoute<dynamic>? _route;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;

    _screens = [
      HomeScreen(onProfileTap: _goToProfile),
      FavouriteScreen(onProfileTap: _goToProfile),
      CartScreen(onProfileTap: _goToProfile),
      const NotificationScreen(),
    ];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _route ??= ModalRoute.of(context);
    _route?.addScopedWillPopCallback(_onBackPressed);
  }

  @override
  void dispose() {
    _route?.removeScopedWillPopCallback(_onBackPressed);
    super.dispose();
  }

  void _goToProfile() {
    setState(() {
      _selectedIndex = 2;
    });
  }

  void _onItemSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<bool> _onBackPressed() async {
    if (_selectedIndex != 0) {
      setState(() {
        _selectedIndex = 0;
      });
      return false;
    }
    SystemNavigator.pop();
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: ThemeColors.kFontWhiteColor,
      body: _screens[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex,
        onItemSelected: _onItemSelected,
      ),
    );
  }
}
