import 'package:flutter/material.dart';
import '../constants/style.dart';
import 'glass_container.dart';
import 'glow_circle.dart';

class PortfolioSection extends StatelessWidget {
  const PortfolioSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      const _PortfolioEntry(
        title: 'AsiaRoyal Hospital Booking App',
        // imagePath: 'assets/images/sedona.png',
        description:
            'AsiaRoyal Hospital Booking App is a patient-focused mobile solution designed to simplify healthcare access. Users can easily book doctor appointments, manage schedules, view hospital services, and receive timely notifications. The app enhances patient experience by reducing wait times and providing a seamless, efficient booking process.',
      ),
      const _PortfolioEntry(
        title: 'GrandHantha Hospital Booking App',
        // imagePath: 'assets/images/vitelle.png',
        description:
            'GrandHantha Hospital Booking App offers a modern and convenient way for patients to connect with healthcare providers. The app enables appointment scheduling, doctor availability tracking, and service information access, ensuring a smooth and reliable hospital visit experience through a user-friendly interface.',
      ),
      const _PortfolioEntry(
        title: 'YKKOPOS',
        // imagePath: 'assets/images/eLearning.png',
        description:
            'YKKOPOS is a point-of-sale system developed exclusively for Food & Beverage operations. The application focuses on efficient order management, menu and modifier handling, kitchen workflow integration, and real-time sales processing. It is designed for online-first environments, enabling instant data synchronization and centralized control for F&B businesses.',
      ),
      const _PortfolioEntry(
        title: 'EzPOS',
        // imagePath: 'assets/images/formflow.png',
        description:
            'EzPOS is a cross-platform point-of-sale solution built with Flutter for both retail and Food & Beverage businesses, including full support for Windows desktop applications. The system features adaptive layouts for large screens, fast billing, inventory and menu management, and multi-payment processing. EzPOS implements offline transaction processing with local data persistence and background synchronization, ensuring uninterrupted operations across mobile and desktop platforms.',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;
        final isTablet = constraints.maxWidth < 1100;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final crossAxisCount = isMobile ? 1 : (isTablet ? 2 : 3);
        final spacing = isMobile ? 20.0 : 40.0;
        final childAspectRatio = isMobile ? 1.0 : (isTablet ? 1.1 : 1.2);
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
                left: -90,
                child: GlowCircle(
                  size: 260,
                  color: KStyle.cSecondaryColor,
                  opacity: 0.12,
                  blur: 24,
                ),
              ),
              Positioned(
                bottom: -140,
                right: -90,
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
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      children: [
                        // Section Title
                        Text(
                          'Projects',
                          style: KStyle.titleTextStyle.copyWith(
                            color: KStyle.cPinkOrgColor,
                            fontSize: titleSize,
                          ),
                        ),

                        SizedBox(height: isMobile ? 40 : 80),

                        // Portfolio Grid
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: projects.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                crossAxisSpacing: spacing,
                                mainAxisSpacing: spacing,
                                childAspectRatio: childAspectRatio,
                              ),
                          itemBuilder: (context, index) {
                            final project = projects[index];
                            return _PortfolioCard(
                              entry: project,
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

class _PortfolioCard extends StatefulWidget {
  final _PortfolioEntry entry;
  final bool isMobile;

  const _PortfolioCard({required this.entry, required this.isMobile});

  @override
  __PortfolioCardState createState() => __PortfolioCardState();
}

class __PortfolioCardState extends State<_PortfolioCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightSurfaceColor;
    final titleColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightTextColor;
    final bodyColor = isDark
        ? KStyle.cTextSecondaryColor
        : KStyle.cLightSecondaryTextColor;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => _showPortfolioDetail(context, widget.entry),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
          child: GlassContainer(
            padding: EdgeInsets.zero,
            borderRadius: BorderRadius.circular(20),
            opacity: 0.08,
            borderOpacity: widget.entry.isHighlighted ? 0.22 : 0.18,
            blur: 22,
            tintColor: cardColor,
            borderColor: widget.entry.isHighlighted
                ? KStyle.cPinkOrgColor
                : (isDark ? KStyle.cTextPrimaryColor : KStyle.cLightMutedColor),
            boxShadow: [
              BoxShadow(
                color:
                    (widget.entry.isHighlighted
                            ? KStyle.cPinkOrgColor
                            : KStyle.cSecondaryColor)
                        .withOpacity(_isHovered ? 0.2 : 0.12),
                blurRadius: 22,
                offset: const Offset(0, 10),
              ),
            ],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Portfolio Image Section (Top 60%)
                Expanded(
                  flex: 7,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          // child: _buildImage(widget.entry.imagePath),
                        ),
                        // Gradient overlay for better text readability
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.3),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Portfolio Content Section (Bottom 40%)
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          widget.entry.title,
                          style: KStyle.paraTitleTextStyle.copyWith(
                            color: titleColor,
                            fontSize: widget.isMobile ? 18 : 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Description
                        Expanded(
                          child: Text(
                            widget.entry.description,
                            style: KStyle.paragraphTextStyle.copyWith(
                              color: bodyColor,
                              fontSize: widget.isMobile ? 13 : 14,
                              height: 1.4,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        // Click indicator
                        const SizedBox(height: 12),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: KStyle.cPinkOrgColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: KStyle.cPinkOrgColor.withOpacity(0.3),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: KStyle.cPinkOrgColor.withOpacity(0.1),
                                blurRadius: 4,
                                spreadRadius: 0,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.visibility_outlined,
                                color: KStyle.cPinkOrgColor,
                                size: 14,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'View Details',
                                style: KStyle.paragraphTextStyle.copyWith(
                                  color: KStyle.cPinkOrgColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: KStyle.cPinkOrgColor,
                                size: 10,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget _buildImage(String path) {
  //   return Image.asset(
  //     path,
  //     fit: BoxFit.cover,
  //     width: double.infinity,
  //     height: double.infinity,
  //     errorBuilder: (context, error, stackTrace) {
  //       final isDark = Theme.of(context).brightness == Brightness.dark;
  //       return Container(
  //         color: isDark ? KStyle.c25BlackColor : KStyle.cLightSurfaceColor,
  //         child: Center(
  //           child: Icon(
  //             Icons.image_outlined,
  //             color: isDark
  //                 ? KStyle.cTextSecondaryColor
  //                 : KStyle.cLightSecondaryTextColor,
  //             size: 40,
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  void _showPortfolioDetail(BuildContext context, _PortfolioEntry entry) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 700;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final dialogWidth = isMobile ? size.width * 0.92 : size.width * 0.8;
    final dialogHeight = isMobile ? size.height * 0.85 : size.height * 0.7;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: dialogWidth,
            height: dialogHeight,
            decoration: BoxDecoration(
              color: isDark ? KStyle.c26BlackColor : KStyle.cLightSurfaceColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: KStyle.cPinkOrgColor, width: 2),
            ),
            child: Column(
              children: [
                // Header with close button
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: KStyle.cPinkOrgColor.withOpacity(0.1),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          entry.title,
                          style: KStyle.paraTitleTextStyle.copyWith(
                            color: isDark
                                ? KStyle.cTextPrimaryColor
                                : KStyle.cLightTextColor,
                            fontSize: isMobile ? 20 : 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: KStyle.cPinkOrgColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: SizedBox(
                            height: isMobile ? 180 : 220,
                            width: double.infinity,
                            // child: _buildImage(entry.imagePath),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Description
                        Text(
                          'Project Description',
                          style: KStyle.paraTitleTextStyle.copyWith(
                            color: KStyle.cPinkOrgColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          entry.description,
                          style: KStyle.paragraphTextStyle.copyWith(
                            color: isDark
                                ? KStyle.cTextSecondaryColor
                                : KStyle.cLightSecondaryTextColor,
                            fontSize: 16,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PortfolioEntry {
  final String title;
  // final String imagePath;
  final String description;
  final bool isHighlighted;

  const _PortfolioEntry({
    required this.title,
    // required this.imagePath,
    required this.description,
    this.isHighlighted = false,
  });
}
