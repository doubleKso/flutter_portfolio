import 'package:flutter/material.dart';
import '../constants/style.dart';
import 'glass_container.dart';
import 'glow_circle.dart';

class WhatIDoSection extends StatelessWidget {
  const WhatIDoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {
        'icon': Icons.devices,
        'title': 'FLUTTER & DESKTOP DEVELOPMENT',
        'description':
            'Build high-performance apps for iOS, Android, and Windows desktop from a single Flutter codebase.',
      },
      {
        'icon': Icons.trending_up,
        'title': 'STATE MANAGEMENT & PERFORMANCE',
        'description':
            'Design scalable Flutter architectures using Bloc, Riverpod, GetX, and Provider with optimized performance.',
      },
      {
        'icon': Icons.cloud_queue,
        'title': 'API & FIREBASE INTEGRATION',
        'description':
            'Integrate REST APIs and Firebase services for secure authentication, real-time data, and cloud features.',
      },
      {
        'icon': Icons.design_services,
        'title': 'CUSTOM UI & RESPONSIVE DESIGN',
        'description':
            'Create clean, responsive Flutter UIs with reusable components and smooth animations.',
      },
      {
        'icon': Icons.security,
        'title': 'AUTHENTICATION & SECURITY',
        'description':
            'Implement secure login flows using Firebase Auth, OAuth, and best security practices.',
      },
      {
        'icon': Icons.build_circle,
        'title': 'TESTING & CI/CD',
        'description':
            'Ensure reliability with automated testing and CI/CD pipelines for multi-platform deployment.',
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;
        final isTablet = constraints.maxWidth < 1100;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final crossAxisCount = isMobile ? 1 : (isTablet ? 2 : 3);
        final spacing = isMobile ? 20.0 : 40.0;
        final childAspectRatio = isMobile ? 1.2 : (isTablet ? 1.3 : 1.4);
        final titleSize = isMobile ? 32.0 : 48.0;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                isDark ? KStyle.c26BlackColor : KStyle.cLightBackgroundColor,
                isDark ? KStyle.cNightBlueColor : KStyle.cLightSurfaceColor,
              ],
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -120,
                right: -80,
                child: GlowCircle(
                  size: 260,
                  color: KStyle.cSecondaryColor,
                  opacity: 0.12,
                  blur: 24,
                ),
              ),
              Positioned(
                bottom: -140,
                left: -80,
                child: GlowCircle(
                  size: 240,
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
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section Title
                        Text(
                          'Services',
                          style: KStyle.titleTextStyle.copyWith(
                            color: KStyle.cPinkOrgColor,
                            fontSize: titleSize,
                          ),
                        ),

                        SizedBox(height: isMobile ? 30 : 60),

                        // Services Grid
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: services.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: spacing,
                            mainAxisSpacing: spacing,
                            childAspectRatio: childAspectRatio,
                          ),
                          itemBuilder: (context, index) {
                            final service = services[index];
                            return _ServiceCard(
                              icon: service['icon'] as IconData,
                              title: service['title'] as String,
                              description: service['description'] as String,
                              isMobile: isMobile,
                            );
                          },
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
}

class _ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isMobile;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isMobile,
  });

  @override
  __ServiceCardState createState() => __ServiceCardState();
}

class __ServiceCardState extends State<_ServiceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor =
        isDark ? KStyle.cTextPrimaryColor : KStyle.cLightSurfaceColor;
    final titleColor = isDark ? KStyle.cTextPrimaryColor : KStyle.cLightTextColor;
    final bodyColor =
        isDark ? KStyle.cTextSecondaryColor : KStyle.cLightSecondaryTextColor;
    final borderColor =
        isDark ? KStyle.cTextPrimaryColor : KStyle.cLightMutedColor;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
        child: GlassContainer(
          padding: EdgeInsets.all(widget.isMobile ? 20 : 25),
          borderRadius: BorderRadius.circular(20),
          opacity: 0.08,
          borderOpacity: 0.18,
          blur: 22,
          tintColor: cardColor,
          borderColor:
              _isHovered ? KStyle.cPinkOrgColor : borderColor,
          boxShadow: [
            BoxShadow(
              color: (isDark ? KStyle.cSecondaryColor : Colors.black)
                  .withOpacity(
                _isHovered ? 0.15 : 0.08,
              ),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                widget.icon,
                color: KStyle.cPinkOrgColor,
                size: widget.isMobile ? 32 : 40,
              ),
              const SizedBox(height: 20),

              // Title
              Text(
                widget.title,
                style: KStyle.paraTitleTextStyle.copyWith(
                  color: titleColor,
                  fontSize: widget.isMobile ? 15 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              // Description
              Flexible(
                child: Text(
                  widget.description,
                  style: KStyle.paragraphTextStyle.copyWith(
                    color: bodyColor,
                    fontSize: widget.isMobile ? 13 : 14,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}