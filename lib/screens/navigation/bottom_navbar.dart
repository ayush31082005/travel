import 'package:flutter/material.dart';

import '../../app/app_colors.dart';
import '../booking/booking_screen.dart';
import '../explore/explore_screen.dart';
import '../favorites/favorites_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  int index = 0;

  final screens = const [
    HomeScreen(),
    ExploreScreen(),
    FavoritesScreen(),
    BookingScreen(),
    ProfileScreen(),
  ];

  final items = const [
    _NavItemData(label: 'Home', icon: Icons.home_rounded),
    _NavItemData(label: 'Explore', icon: Icons.explore_rounded),
    _NavItemData(label: '', icon: Icons.card_travel_rounded),
    _NavItemData(label: 'Bookings', icon: Icons.calendar_month_rounded),
    _NavItemData(label: 'Profile', icon: Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 900;
            final navHorizontalPadding = isDesktop ? 80.0 : 12.0;

            return Column(
              children: [
                Expanded(child: screens[index]),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    navHorizontalPadding,
                    0,
                    navHorizontalPadding,
                    14,
                  ),
                  child: SizedBox(
                    height: 88,
                    child: LayoutBuilder(
                      builder: (context, navConstraints) {
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned.fill(
                              top: 14,
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: AppColors.cardShadow,
                                      blurRadius: 24,
                                      offset: Offset(0, 12),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: _BottomNavItem(
                                        data: items[0],
                                        active: index == 0,
                                        onTap: () => setState(() => index = 0),
                                      ),
                                    ),
                                    Expanded(
                                      child: _BottomNavItem(
                                        data: items[1],
                                        active: index == 1,
                                        onTap: () => setState(() => index = 1),
                                      ),
                                    ),
                                    const SizedBox(width: 72),
                                    Expanded(
                                      child: _BottomNavItem(
                                        data: items[3],
                                        active: index == 3,
                                        onTap: () => setState(() => index = 3),
                                      ),
                                    ),
                                    Expanded(
                                      child: _BottomNavItem(
                                        data: items[4],
                                        active: index == 4,
                                        onTap: () => setState(() => index = 4),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: -2,
                              left: (navConstraints.maxWidth / 2) - 29,
                              child: GestureDetector(
                                onTap: () => setState(() => index = 2),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 220),
                                  height: 58,
                                  width: 58,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: const LinearGradient(
                                      colors: [
                                        AppColors.primaryDark,
                                        AppColors.primary,
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x337B61FF),
                                        blurRadius: 20,
                                        offset: Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.card_travel_rounded,
                                    color: Colors.white,
                                    size: 26,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final _NavItemData data;
  final bool active;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.data,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.primaryDark : AppColors.textSecondary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(data.icon, color: color, size: 19),
              if (data.label.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  data.label,
                  style: TextStyle(
                    fontSize: 10,
                    height: 1,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: color,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItemData {
  final String label;
  final IconData icon;

  const _NavItemData({required this.label, required this.icon});
}
