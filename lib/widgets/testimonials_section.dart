import 'package:flutter/material.dart';
import '../constants/style.dart';
import 'glow_circle.dart';

class WhatDidTheySaySection extends StatefulWidget {
  const WhatDidTheySaySection({super.key});

  @override
  State<WhatDidTheySaySection> createState() => _WhatDidTheySaySectionState();
}

class _WhatDidTheySaySectionState extends State<WhatDidTheySaySection> {
  late PageController _pageController;
  int _currentIndex = 0;

  final List<Map<String, String>> _testimonials = [
    {
      'name': 'Chit Myat Noe Wai',
      'role': 'Senior Team Lead',
      'text':
          'I confidently recommend Kaung Khant Shien Oo as a junior developer. He is hardworking, reliable, and has demonstrated both technical ability and strong potential for growth. Any development team would benefit from having him.',
    },
    {
      'name': 'May Khine Thin Han',
      'role': 'Manager',
      'text':
          'Kaung Khant Shein Oo is a very talented developer. He is a great team player and always delivers high-quality work. I would be happy to work with him again.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) {
      return '';
    }
    final first = parts.first.isNotEmpty ? parts.first[0] : '';
    final last = parts.length > 1 && parts.last.isNotEmpty ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  Widget _buildNavArrow({
    required IconData icon,
    required VoidCallback onTap,
    required bool isMobile,
    required bool isDark,
  }) {
    final backgroundColor = isDark
        ? Colors.white.withOpacity(0.1)
        : KStyle.cLightSurfaceColor;
    final borderColor = isDark ? Colors.transparent : KStyle.cLightMutedColor;
    final iconColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightTextColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(isMobile ? 10 : 15),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: borderColor, width: isDark ? 0 : 1),
        ),
        child: Icon(icon, color: iconColor, size: isMobile ? 24 : 30),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final titleSize = isMobile ? 32.0 : 48.0;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                isDark ? KStyle.cNightBlueColor : KStyle.cLightBackgroundColor,
                isDark ? KStyle.c26BlackColor : KStyle.cLightSurfaceColor,
              ],
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -110,
                left: -80,
                child: GlowCircle(
                  size: 240,
                  color: KStyle.cSecondaryColor,
                  opacity: 0.12,
                  blur: 24,
                ),
              ),
              Positioned(
                bottom: -120,
                right: -80,
                child: GlowCircle(
                  size: 260,
                  color: KStyle.cPinkOrgColor,
                  opacity: 0.1,
                  blur: 22,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 40,
                  vertical: isMobile ? 40 : 60,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Column(
                      children: [
                        // Section Title
                        Text(
                          'Testimonials',
                          style: KStyle.titleTextStyle.copyWith(
                            color: KStyle.cPinkOrgColor,
                            fontSize: titleSize,
                          ),
                        ),

                        SizedBox(height: isMobile ? 40 : 60),

                        SizedBox(
                          height: isMobile ? 400 : 350,
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: _testimonials.length,
                            onPageChanged: (index) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                            itemBuilder: (context, index) {
                              final testimonial = _testimonials[index];
                              return _buildTestimonialCard(
                                testimonial,
                                isMobile,
                                isDark,
                              );
                            },
                          ),
                        ),

                        SizedBox(height: isMobile ? 30 : 50),

                        // Navigation Controls
                        if (_testimonials.length > 1)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildNavArrow(
                                icon: Icons.chevron_left,
                                onTap: () {
                                  _pageController.previousPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                isMobile: isMobile,
                                isDark: isDark,
                              ),
                              const SizedBox(width: 16),
                              Row(
                                children: List.generate(
                                  _testimonials.length,
                                  (index) => Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: index == _currentIndex
                                          ? KStyle.cPinkOrgColor
                                          : (isDark
                                                ? KStyle.cTextSecondaryColor
                                                : KStyle.cLightMutedColor),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              _buildNavArrow(
                                icon: Icons.chevron_right,
                                onTap: () {
                                  _pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                isMobile: isMobile,
                                isDark: isDark,
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTestimonialCard(
    Map<String, String> testimonial,
    bool isMobile,
    bool isDark,
  ) {
    final imagePath = testimonial['image'];
    final hasImage = imagePath != null && imagePath.isNotEmpty;
    final imageSize = isMobile ? 96.0 : 120.0;
    final titleColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightTextColor;
    final bodyColor = isDark
        ? KStyle.cTextSecondaryColor
        : KStyle.cLightSecondaryTextColor;

    return Column(
      children: [
        // Profile Image or Initials
        Container(
          width: imageSize,
          height: imageSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isDark
                  ? KStyle.cWhiteColor.withOpacity(0.2)
                  : KStyle.cLightMutedColor,
              width: 2,
            ),
            image: hasImage
                ? DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.cover,
                  )
                : null,
            gradient: hasImage
                ? null
                : LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      KStyle.cPinkOrgColor.withOpacity(0.3),
                      KStyle.cSecondaryColor.withOpacity(0.3),
                    ],
                  ),
          ),
          child: hasImage
              ? null
              : Center(
                  child: Text(
                    _initials(testimonial['name'] ?? ''),
                    style: KStyle.titleTextStyle.copyWith(
                      color: titleColor,
                      fontSize: isMobile ? 24 : 28,
                    ),
                  ),
                ),
        ),

        SizedBox(height: isMobile ? 24 : 30),

        // Person Name
        Text(
          testimonial['name'] ?? '',
          style: KStyle.paraTitleTextStyle.copyWith(
            color: titleColor,
            fontSize: isMobile ? 18 : 20,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 10),

        // Testimonial Title/Role
        Text(
          testimonial['role'] ?? '',
          style: KStyle.paraTitleTextStyle.copyWith(
            color: bodyColor,
            fontSize: isMobile ? 16 : 18,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: isMobile ? 20 : 30),

        // Testimonial Text
        Text(
          testimonial['text'] ?? '',
          style: KStyle.paragraphTextStyle.copyWith(
            color: bodyColor,
            fontSize: isMobile ? 14 : 16,
            height: 1.6,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
