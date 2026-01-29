import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/style.dart';
import '../providers/portfolio_provider.dart';
import '../widgets/navigation_bar.dart';
import '../widgets/profile_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/project_section.dart';
import '../widgets/service_section.dart';
import '../widgets/testimonials_section.dart';
import '../widgets/work_experience.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioView();
  }
}

class PortfolioView extends ConsumerStatefulWidget {
  const PortfolioView({super.key});

  @override
  ConsumerState<PortfolioView> createState() => _PortfolioViewState();
}

class _PortfolioViewState extends ConsumerState<PortfolioView> {
  late ScrollController _scrollController;

  // Section keys for navigation
  final GlobalKey _profileKey = GlobalKey();
  final GlobalKey _whatIDoKey = GlobalKey();
  final GlobalKey _testimonialsKey = GlobalKey();
  final GlobalKey _workExperienceKey = GlobalKey();
  final GlobalKey _portfolioKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      ref.read(portfolioProvider.notifier).load();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final RenderBox renderBox =
        key.currentContext!.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero).dy;
    final scrollPosition =
        _scrollController.offset + position - 100; // 100px offset for nav bar

    _scrollController.animateTo(
      scrollPosition,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(portfolioProvider);
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    isDark
                        ? KStyle.c26BlackColor
                        : KStyle.cLightBackgroundColor,
                    isDark ? KStyle.cDeepNavyColor : KStyle.cLightSurfaceColor,
                    isDark
                        ? KStyle.c26BlackColor
                        : KStyle.cLightBackgroundColor,
                  ],
                ),
              ),
            ),
          ),
          if (state.isLoading)
            Center(
              child: CircularProgressIndicator(color: KStyle.cPinkOrgColor),
            )
          else if (state.errorMessage != null)
            Center(
              child: Text(
                'Error: ${state.errorMessage}',
                style: TextStyle(
                  color: isDark
                      ? KStyle.cTextPrimaryColor
                      : KStyle.cLightTextColor,
                ),
              ),
            )
          else
            Stack(
              children: [
                // Main scrollable content
                SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        child: Column(
                          children: [
                            // Spacer for fixed navigation bar
                            SizedBox(height: isMobile ? 100 : 100),

                            // About Me Section
                            ProfileSection(key: _profileKey),
                          ],
                        ),
                      ),

                      // Services Section
                      WhatIDoSection(key: _whatIDoKey),

                      // Testimonials Section
                      WhatDidTheySaySection(key: _testimonialsKey),

                      // Experience Section
                      WorkExperienceSection(key: _workExperienceKey),

                      // Projects Section
                      PortfolioSection(key: _portfolioKey),

                      // Contact Section
                      ContactSection(key: _contactKey),
                    ],
                  ),
                ),

                // Fixed Navigation Bar
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: CustomNavigationBar(
                    onNavItemTap: (section) {
                      switch (section) {
                        case 'About Me':
                          _scrollToSection(_profileKey);
                          break;
                        case 'Services':
                          _scrollToSection(_whatIDoKey);
                          break;
                        case 'Testimonials':
                          _scrollToSection(_testimonialsKey);
                          break;
                        case 'Experience':
                          _scrollToSection(_workExperienceKey);
                          break;
                        case 'Projects':
                          _scrollToSection(_portfolioKey);
                          break;
                        case 'Contact':
                          _scrollToSection(_contactKey);
                          break;
                      }
                    },
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}