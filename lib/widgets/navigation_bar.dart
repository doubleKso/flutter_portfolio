import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/style.dart';
import '../providers/portfolio_provider.dart';
import '../providers/theme_provider.dart';
import 'glass_container.dart';

class CustomNavigationBar extends ConsumerStatefulWidget {
  final Function(String) onNavItemTap;

  const CustomNavigationBar({super.key, required this.onNavItemTap});

  @override
  ConsumerState<CustomNavigationBar> createState() =>
      _CustomNavigationBarState();
}

class _CustomNavigationBarState extends ConsumerState<CustomNavigationBar>
    with SingleTickerProviderStateMixin {
  bool _isDrawerOpen = false;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleDrawer() {
    setState(() {
      _isDrawerOpen = !_isDrawerOpen;
      if (_isDrawerOpen) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(portfolioProvider);
    final currentSection = state.currentSection;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 768;

          if (isMobile) {
            return _buildMobileNav(context, currentSection, isDark);
          } else {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: _buildDesktopNav(context, currentSection, isDark),
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildMobileNav(
    BuildContext context,
    String currentSection,
    bool isDark,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildMobileNavBar(context, currentSection, isDark),
        SizeTransition(
          sizeFactor: _animation,
          axisAlignment: -1.0,
          child: _buildMobileDrawer(context, currentSection, isDark),
        ),
      ],
    );
  }

  Widget _buildMobileNavBar(
    BuildContext context,
    String currentSection,
    bool isDark,
  ) {
    final surfaceColor = isDark
        ? KStyle.c25BlackColor
        : KStyle.cLightSurfaceColor;
    final iconColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightTextColor;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: GlassContainer(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        borderRadius: BorderRadius.circular(50),
        opacity: 0.08,
        borderOpacity: 0.18,
        blur: 22,
        tintColor: isDark ? KStyle.cTextPrimaryColor : surfaceColor,
        borderColor: isDark
            ? KStyle.cTextPrimaryColor
            : KStyle.cLightMutedColor,
        boxShadow: [
          BoxShadow(
            color: KStyle.cSecondaryColor.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left side - Logo
            Text(
              'DK',
              style: KStyle.headingTextStyle.copyWith(
                color: KStyle.cPinkOrgColor,
                fontSize: 24,
              ),
            ),
            // Right side - CV Button, Theme Toggle, Hamburger
            Row(
              children: [
                _CvButton(isMobile: true),
                const SizedBox(width: 12),
                _buildThemeToggle(context, isDark: isDark),
                const SizedBox(width: 12),
                // Hamburger Menu
                GestureDetector(
                  onTap: _toggleDrawer,
                  child: Icon(
                    _isDrawerOpen ? Icons.close : Icons.menu,
                    color: iconColor,
                    size: 24,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileDrawer(
    BuildContext context,
    String currentSection,
    bool isDark,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: GlassContainer(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        borderRadius: BorderRadius.circular(20),
        opacity: 0.1,
        borderOpacity: 0.2,
        blur: 20,
        tintColor: isDark
            ? KStyle.cTextPrimaryColor
            : KStyle.cLightSurfaceColor,
        borderColor: isDark
            ? KStyle.cTextPrimaryColor
            : KStyle.cLightMutedColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildMobileNavItem(
              context,
              'About Me',
              'About Me',
              currentSection,
            ),
            const SizedBox(height: 15),
            _buildMobileNavItem(
              context,
              'Services',
              'Services',
              currentSection,
            ),
            const SizedBox(height: 15),
            _buildMobileNavItem(
              context,
              'Testimonials',
              'Testimonials',
              currentSection,
            ),
            const SizedBox(height: 15),
            _buildMobileNavItem(
              context,
              'Experience',
              'Experience',
              currentSection,
            ),
            const SizedBox(height: 15),
            _buildMobileNavItem(
              context,
              'Projects',
              'Projects',
              currentSection,
            ),
            const SizedBox(height: 15),
            _buildMobileNavItem(context, 'Contact', 'Contact', currentSection),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopNav(
    BuildContext context,
    String currentSection,
    bool isDark,
  ) {
    final surfaceColor = isDark
        ? KStyle.c25BlackColor
        : KStyle.cLightSurfaceColor;
    final borderColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightMutedColor;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: GlassContainer(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        borderRadius: BorderRadius.circular(50),
        opacity: 0.08,
        borderOpacity: isDark ? 0.18 : 0.22,
        blur: 22,
        tintColor: isDark ? KStyle.cTextPrimaryColor : surfaceColor,
        borderColor: borderColor,
        boxShadow: [
          BoxShadow(
            color: KStyle.cSecondaryColor.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        child: Row(
          children: [
            // Left side - Logo
            Text(
              'DK',
              style: KStyle.headingTextStyle.copyWith(
                color: KStyle.cPinkOrgColor,
                fontSize: 32,
              ),
            ),
            const SizedBox(width: 40),

            // Navigation Items
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildNavItem(
                    context,
                    'About Me',
                    'About Me',
                    currentSection,
                  ),
                  const SizedBox(width: 40),
                  _buildNavItem(
                    context,
                    'Services',
                    'Services',
                    currentSection,
                  ),
                  const SizedBox(width: 40),
                  _buildNavItem(
                    context,
                    'Testimonials',
                    'Testimonials',
                    currentSection,
                  ),
                  const SizedBox(width: 40),
                  _buildNavItem(
                    context,
                    'Experience',
                    'Experience',
                    currentSection,
                  ),
                  const SizedBox(width: 40),
                  _buildNavItem(
                    context,
                    'Projects',
                    'Projects',
                    currentSection,
                  ),
                  const SizedBox(width: 40),
                  _buildNavItem(context, 'Contact', 'Contact', currentSection),
                ],
              ),
            ),

            // CV Button
            _CvButton(),

            const SizedBox(width: 16),

            _buildThemeToggle(context, isDark: isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileNavItem(
    BuildContext context,
    String text,
    String section,
    String currentSection,
  ) {
    final isSelected = currentSection == section;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightTextColor;

    return GestureDetector(
      onTap: () {
        widget.onNavItemTap(section);
        ref.read(portfolioProvider.notifier).navigateToSection(section);
        _toggleDrawer();
      },
      child: Text(
        text,
        style: KStyle.navTextStyle.copyWith(
          color: isSelected ? KStyle.cPinkOrgColor : textColor,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    String text,
    String section,
    String currentSection,
  ) {
    final isSelected = currentSection == section;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightTextColor;

    return GestureDetector(
      onTap: () {
        widget.onNavItemTap(section);
        ref.read(portfolioProvider.notifier).navigateToSection(section);
      },
      child: Text(
        text,
        style: KStyle.navTextStyle.copyWith(
          color: isSelected ? KStyle.cPinkOrgColor : textColor,
        ),
      ),
    );
  }

  Widget _buildThemeToggle(BuildContext context, {required bool isDark}) {
    final icon = isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined;
    final backgroundColor = isDark
        ? KStyle.c26BlackColor
        : KStyle.cLightBackgroundColor;
    final borderColor = isDark ? Colors.transparent : KStyle.cLightMutedColor;
    final iconColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightTextColor;

    return GestureDetector(
      onTap: () => ref.read(themeModeProvider.notifier).toggle(),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: isDark ? 0 : 1),
        ),
        child: Icon(icon, color: iconColor, size: 18),
      ),
    );
  }
}

class _CvButton extends StatelessWidget {
  final bool isMobile;
  const _CvButton({this.isMobile = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final Uri uri = Uri.parse(
          'https://docs.google.com/document/d/10a-B2dg-d_A-g2f5s-I4x_G-J-F-Z_A/edit?usp=sharing&ouid=114389944627440027154&rtpof=true&sd=true',
        );
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 30,
          vertical: isMobile ? 8 : 12,
        ),
        decoration: BoxDecoration(
          color: KStyle.cPinkOrgColor,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          'CV',
          style: TextStyle(
            color: KStyle.cTextPrimaryColor,
            fontSize: isMobile ? 14 : 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
