import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../app/app_colors.dart';
import '../../app/app_images.dart';
import '../explore/explore_screen.dart';
import '../hotel/hotel_list_screen.dart';
import '../notifications/notifications_screen.dart';
import '../transport/transport_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      _QuickActionData(
        title: 'Hotels',
        subtitle: 'Find best stays',
        icon: Icons.apartment_rounded,
        illustration: Icons.location_city_rounded,
        colors: const [Color(0xFFF6F0FF), Color(0xFFE9F1FF)],
        bubbleColor: const Color(0xFF7A64FF),
        illustrationTint: const Color(0xFF89A0FF),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const HotelListScreen()),
        ),
      ),
      _QuickActionData(
        title: 'Transport',
        subtitle: 'Book your rides',
        icon: Icons.train_rounded,
        illustration: Icons.directions_bus_filled_rounded,
        colors: const [Color(0xFFEAF4FF), Color(0xFFF3F8FF)],
        bubbleColor: const Color(0xFF567DFF),
        illustrationTint: const Color(0xFF82B7FF),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TransportScreen()),
        ),
      ),
      _QuickActionData(
        title: 'Offers',
        subtitle: 'Best deals for you',
        icon: Icons.discount_rounded,
        illustration: Icons.shopping_bag_rounded,
        colors: const [Color(0xFFEFFFF4), Color(0xFFF7FFF9)],
        bubbleColor: const Color(0xFF7C57F8),
        illustrationTint: const Color(0xFF91DB8D),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ExploreScreen()),
        ),
      ),
    ];

    final places = const [
      _PlaceData('Paris', 'France', 4.9, AppImages.paris,
          [Color(0xFF506A9C), Color(0xFFF8B49C)]),
      _PlaceData('Bali', 'Indonesia', 4.8, AppImages.bali,
          [Color(0xFF406654), Color(0xFFC9A56D)]),
      _PlaceData('Dubai', 'UAE', 4.7, AppImages.dubai,
          [Color(0xFF7A5A52), Color(0xFFF3B68D)]),
      _PlaceData('Swiss', 'Switzerland', 4.6, AppImages.mountains,
          [Color(0xFF4E7090), Color(0xFFA8D0E6)]),
    ];

    return SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final isDesktop = width >= 900;
          final horizontalPadding = isDesktop ? 28.0 : 10.0;
          final promoHeight = isDesktop ? 280.0 : 178.0;
          final actionHeight = isDesktop ? 134.0 : 96.0;
          final placeCardWidth = isDesktop ? 240.0 : 138.0;
          final placeTitleSize = isDesktop ? 28.0 : 20.0;
          final destinationsHeight = isDesktop ? 270.0 : 196.0;
          final headerTitleSize = isDesktop ? 30.0 : 18.0;

          return ListView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              16,
              horizontalPadding,
              24,
            ),
            children: [
              Row(
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF8A6BFF),
                        width: 2,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        AppImages.travelerAvatar,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFFE3E7F2),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.person,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Text(
                              'Hello, Ayush',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.waving_hand_rounded,
                              color: AppColors.accent,
                              size: 14,
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Where do you\nwant to go?',
                          style: TextStyle(
                            fontSize: headerTitleSize,
                            height: 1.05,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.cardShadow,
                          blurRadius: 18,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NotificationsScreen(),
                        ),
                      ),
                      icon: const Icon(
                        Icons.notifications_none_rounded,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _PromoBanner(height: promoHeight),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 0; i < actions.length; i++) ...[
                    Expanded(
                      child: _QuickActionCard(
                        data: actions[i],
                        height: actionHeight,
                      ),
                    ),
                    if (i != actions.length - 1) const SizedBox(width: 10),
                  ],
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    'Popular destinations',
                    style: TextStyle(
                      fontSize: isDesktop ? 24 : 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ExploreScreen()),
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textSecondary,
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'View all',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        SizedBox(width: 2),
                        Icon(Icons.arrow_forward_rounded, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: destinationsHeight,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: places.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, index) => _PlaceCard(
                    place: places[index],
                    width: placeCardWidth,
                    titleSize: placeTitleSize,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  final double height;

  const _PromoBanner({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 28,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            _NetworkFillImage(
              imageUrl: AppImages.summerPromo,
              fallback: const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF49A2FF), Color(0xFF1276E0)],
                  ),
                ),
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xEE146FD4),
                    Color(0xE61E88EF),
                    Color(0x551D8CF0),
                  ],
                  stops: [0.0, 0.62, 1.0],
                ),
              ),
            ),
            Positioned(
              right: -8,
              top: 14,
              bottom: 14,
              child: SizedBox(
                width: height * 0.72,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 22,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white.withValues(alpha: 0.44),
                              Colors.white.withValues(alpha: 0.10),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Center(
                      child: Icon(
                        Icons.beach_access_rounded,
                        size: 54,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: height * 0.18,
              right: height * 0.49,
              child: Transform.rotate(
                angle: 0.28,
                child: Icon(
                  Icons.flight_rounded,
                  color: Colors.white,
                  size: height * 0.13,
                ),
              ),
            ),
            Positioned(
              left: 16,
              top: 14,
              right: height * 0.64,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Summer',
                    style: GoogleFonts.oleoScript(
                      fontSize: height > 200 ? 36 : 27,
                      height: 0.95,
                      color: const Color(0xFFFFCC2E),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Special',
                    style: TextStyle(
                      fontSize: height > 200 ? 40 : 28,
                      height: 0.95,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: height > 200 ? 12 : 8),
                  Text(
                    'Save up to 30% on selected\ninternational packages',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontSize: height > 200 ? 15 : 11.5,
                      height: 1.32,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: height > 200 ? 16 : 12),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: height > 200 ? 16 : 12,
                      vertical: height > 200 ? 9 : 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC42E),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.confirmation_number_outlined,
                          size: height > 200 ? 16 : 13,
                          color: const Color(0xFF403000),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Use code: TRIP30',
                          style: TextStyle(
                            color: const Color(0xFF403000),
                            fontSize: height > 200 ? 13 : 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 10,
              bottom: 18,
              child: Container(
                width: height > 200 ? 76 : 62,
                height: height > 200 ? 76 : 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFF4E0),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.82),
                    width: 2,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '30%\nOFF',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFFF38B1A),
                    fontSize: height > 200 ? 20 : 16,
                    height: 0.98,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final _QuickActionData data;
  final double height;

  const _QuickActionCard({required this.data, required this.height});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: data.onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: data.colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: 14,
                left: 10,
                child: Container(
                  height: height > 110 ? 28 : 24,
                  width: height > 110 ? 28 : 24,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    data.icon,
                    color: data.bubbleColor,
                    size: height > 110 ? 15 : 13,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: height > 110 ? 54 : 46,
                      height: height > 110 ? 54 : 46,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: data.illustrationTint.withValues(alpha: 0.20),
                      ),
                    ),
                    Icon(
                      data.illustration,
                      size: height > 110 ? 36 : 31,
                      color: data.illustrationTint,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 10,
                right: 10,
                bottom: 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      data.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: height > 110 ? 16 : 12,
                        height: 1.0,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: height > 110 ? 12 : 10,
                        height: 1.1,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlaceCard extends StatelessWidget {
  final _PlaceData place;
  final double width;
  final double titleSize;

  const _PlaceCard({
    required this.place,
    required this.width,
    required this.titleSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            _NetworkFillImage(
              imageUrl: place.imageUrl,
              fallback: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: place.fallbackColors,
                  ),
                ),
              ),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x12000000),
                    Color(0x00000000),
                    Color(0xCF000000),
                  ],
                  stops: [0, 0.45, 1],
                ),
              ),
            ),
            Positioned(
              left: 10,
              top: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 13,
                      color: Color(0xFFFFB020),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      place.rating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.94),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.favorite_border,
                  size: 16,
                  color: AppColors.danger,
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: titleSize,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        size: 13,
                        color: Colors.white70,
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          place.country,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NetworkFillImage extends StatelessWidget {
  final String imageUrl;
  final Widget fallback;

  const _NetworkFillImage({required this.imageUrl, required this.fallback});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return fallback;
      },
      errorBuilder: (_, __, ___) => fallback,
    );
  }
}

class _QuickActionData {
  final String title;
  final String subtitle;
  final IconData icon;
  final IconData illustration;
  final List<Color> colors;
  final Color bubbleColor;
  final Color illustrationTint;
  final VoidCallback onTap;

  const _QuickActionData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.illustration,
    required this.colors,
    required this.bubbleColor,
    required this.illustrationTint,
    required this.onTap,
  });
}

class _PlaceData {
  final String name;
  final String country;
  final double rating;
  final String imageUrl;
  final List<Color> fallbackColors;

  const _PlaceData(
    this.name,
    this.country,
    this.rating,
    this.imageUrl,
    this.fallbackColors,
  );
}
