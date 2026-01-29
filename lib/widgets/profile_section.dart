import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/style.dart';
import 'glow_circle.dart';

class ProfileSection extends StatefulWidget {
  const ProfileSection({super.key});

  @override
  State<ProfileSection> createState() => _ProfileSectionState();
}

class _ProfileSectionState extends State<ProfileSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  String _aboutMeText = '';
  int _aboutMeTextIndex = 0;
  Timer? _typingTimer;
  final String _fullAboutMeText =
      'I am a passionate and hardworking mobile application developer with a strong focus on building high-quality, scalable apps. I am a fast learner who quickly adapts to new technologies and enjoys solving complex problems. Currently working at the Linux Lab Myanmar Company Limited as a Mobile Application Developer, I am committed to continuous improvement and delivering impactful mobile solutions through clean architecture and modern development practices.';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_animationController);
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _animationController.forward();
    _startTypingAnimation();
  }

  void _startTypingAnimation() {
    _typingTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (_aboutMeTextIndex < _fullAboutMeText.length) {
        setState(() {
          _aboutMeText += _fullAboutMeText[_aboutMeTextIndex];
          _aboutMeTextIndex++;
        });
      } else {
        _typingTimer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _typingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;
        final isTablet = constraints.maxWidth < 1100;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final double profileImageSize = isMobile
            ? (constraints.maxWidth < 380 ? 220 : 280)
            : 500;

        final backgroundColors = isDark
            ? [KStyle.c26BlackColor, KStyle.cNightBlueColor]
            : [KStyle.cLightBackgroundColor, KStyle.cLightSurfaceColor];
        final titleColor = isDark
            ? KStyle.cTextPrimaryColor
            : KStyle.cLightTextColor;
        final bodyColor = isDark
            ? KStyle.cTextSecondaryColor
            : KStyle.cLightSecondaryTextColor;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: backgroundColors,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -140,
                left: -90,
                child: GlowCircle(
                  size: 260,
                  color: KStyle.cPinkOrgColor,
                  opacity: 0.1,
                  blur: 24,
                ),
              ),
              Positioned(
                bottom: -160,
                right: -80,
                child: GlowCircle(
                  size: 280,
                  color: KStyle.cSecondaryColor,
                  opacity: 0.12,
                  blur: 26,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: isMobile ? 20 : 40,
                  right: isMobile ? 20 : 40,
                  top: isMobile ? 30 : 30,
                  bottom: isMobile ? 40 : 80,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            children: [
                              Text(
                                'About ',
                                style: KStyle.titleTextStyle.copyWith(
                                  color: titleColor,
                                  fontSize: isMobile ? 28 : 40,
                                ),
                              ),
                              Text(
                                'Me',
                                style: KStyle.titleTextStyle.copyWith(
                                  color: KStyle.cPinkOrgColor,
                                  fontSize: isMobile ? 28 : 40,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: isMobile ? 20 : 30),

                        // Main Profile Content
                        isMobile
                            ? _buildMobileProfileContent(
                                profileImageSize: profileImageSize,
                                bodyColor: bodyColor,
                                isDark: isDark,
                              )
                            : _buildDesktopProfileContent(
                                profileImageSize: profileImageSize,
                                isTablet: isTablet,
                                bodyColor: bodyColor,
                                isDark: isDark,
                              ),

                        SizedBox(height: isMobile ? 40 : 80),

                        // Technology Icons Section
                        Column(
                          children: [
                            Text(
                              'Technologies & Tools',
                              style: KStyle.titleTextStyle.copyWith(
                                color: titleColor,
                                fontSize: isMobile ? 24 : 32,
                              ),
                            ),
                            const SizedBox(height: 20),
                            isMobile
                                ? _buildMobileTechIcons(isDark: isDark)
                                : _buildDesktopTechIcons(),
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

  Widget _buildMobileProfileContent({
    required double profileImageSize,
    required Color bodyColor,
    required bool isDark,
  }) {
    return Column(
      children: [
        // Profile Image (Top on mobile)
        Container(
          height: profileImageSize,
          width: profileImageSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                KStyle.cPinkOrgColor.withOpacity(0.25),
                KStyle.cSecondaryColor.withOpacity(0.35),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: KStyle.cPinkOrgColor.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
            image: const DecorationImage(
              image: AssetImage('assets/images/kkso.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 30),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Name
            FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Text(
                  'KAUNG KHANT SHEIN OO',
                  style: KStyle.headingTextStyle.copyWith(
                    color: KStyle.cPinkOrgColor,
                    fontSize: 38,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // About Paragraph
            Stack(
              children: [
                Text(
                  _fullAboutMeText,
                  style: KStyle.paragraphTextStyle.copyWith(
                    color: Colors.transparent,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                Text(
                  _aboutMeText,
                  style: KStyle.paragraphTextStyle.copyWith(
                    color: bodyColor,
                    fontSize: 14,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.left,
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Social Media Icons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(
                  'assets/icons/linkedin.svg',
                  'https://www.linkedin.com/in/kaung-khant-shein-oo-747874212/',
                  isDark: isDark,
                ),
                const SizedBox(width: 20),
                _buildSocialIcon(
                  'assets/icons/github.svg',
                  'https://github.com/doubleKso',
                  isDark: isDark,
                ),
                const SizedBox(width: 20),
                _buildSocialIcon(
                  'assets/icons/facebook.svg',
                  'https://www.facebook.com/kaung.khant.shein.oo.2025/',
                  isDark: isDark,
                ),
                const SizedBox(width: 20),
                _buildSocialIcon(
                  'assets/icons/instagram.svg',
                  'https://www.instagram.com/doublekso/',
                  isDark: isDark,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopProfileContent({
    required double profileImageSize,
    required bool isTablet,
    required Color bodyColor,
    required bool isDark,
  }) {
    final double headingSize = isTablet ? 60 : 80;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Side - Profile Image
        Expanded(
          flex: 2,
          child: Container(
            height: profileImageSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(90),
              boxShadow: [
                BoxShadow(
                  color: KStyle.cSecondaryColor.withOpacity(0.25),
                  blurRadius: 30,
                  offset: const Offset(0, 15),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(90),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/kkso.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: KStyle.c25BlackColor,
                        child: Center(
                          child: Icon(
                            Icons.image_outlined,
                            color: KStyle.cTextSecondaryColor,
                            size: 48,
                          ),
                        ),
                      );
                    },
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          KStyle.cSecondaryColor.withOpacity(0.2),
                          KStyle.cPinkOrgColor.withOpacity(0.1),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        SizedBox(width: isTablet ? 50 : 80),

        // Right Side - Text Content
        Expanded(
          flex: 3,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    'KAUNG KHANT',
                    style: KStyle.headingTextStyle.copyWith(
                      color: KStyle.cPinkOrgColor,
                      fontSize: headingSize,
                    ),
                  ),
                  Text(
                    'SHEIN OO',
                    style: KStyle.headingTextStyle.copyWith(
                      color: KStyle.cPinkOrgColor,
                      fontSize: headingSize,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // About Paragraph
                  Stack(
                    children: [
                      Text(
                        _fullAboutMeText,
                        style: KStyle.paragraphTextStyle.copyWith(
                          color: Colors.transparent,
                          fontSize: 16,
                          height: 1.6,
                        ),
                      ),
                      Text(
                        _aboutMeText,
                        style: KStyle.paragraphTextStyle.copyWith(
                          color: bodyColor,
                          fontSize: 16,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Social Media Icons
                  Row(
                    children: [
                      _buildSocialIcon(
                        'assets/icons/linkedin.svg',
                        'https://www.linkedin.com/in/kaung-khant-shein-oo-747874212/',
                        isDark: isDark,
                      ),
                      const SizedBox(width: 20),
                      _buildSocialIcon(
                        'assets/icons/github.svg',
                        'https://github.com/doubleKso',
                        isDark: isDark,
                      ),
                      const SizedBox(width: 20),
                      _buildSocialIcon(
                        'assets/icons/facebook.svg',
                        'https://www.facebook.com/kaung.khant.shein.oo.2025/',
                        isDark: isDark,
                      ),
                      const SizedBox(width: 20),
                      _buildSocialIcon(
                        'assets/icons/instagram.svg',
                        'https://www.instagram.com/doublekso/',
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
    );
  }

  Widget _buildMobileTechIcons({required bool isDark}) {
    return SizedBox(
      height: 80,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _TechIcon('assets/images/flutter.png', 'Flutter', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/dart.png', 'Dart', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/java.png', 'Java', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/html.png', 'HTML', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/css.png', 'CSS', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/nodejs.png', 'Node.js', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/firebase.png', 'Firebase', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/mysql.png', 'MySQL', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/mongodb.png', 'MongoDB', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/github.png', 'GitHub', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/aws.png', 'AWS', isDark: isDark),
          const SizedBox(width: 20),
          _TechIcon('assets/images/vscode.png', 'VS Code', isDark: isDark),
        ],
      ),
    );
  }

  Widget _buildDesktopTechIcons() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _TechIcon('assets/images/flutter.png', 'Flutter'),
        _TechIcon('assets/images/dart.png', 'Dart'),
        _TechIcon('assets/images/java.png', 'Java'),
        _TechIcon('assets/images/html.png', 'HTML'),
        _TechIcon('assets/images/css.png', 'CSS'),
        _TechIcon('assets/images/nodejs.png', 'Node.js'),
        _TechIcon('assets/images/firebase.png', 'Firebase'),
        _TechIcon('assets/images/mysql.png', 'MySQL'),
        _TechIcon('assets/images/mongodb.png', 'MongoDB'),
        _TechIcon('assets/images/github.png', 'GitHub'),
        _TechIcon('assets/images/aws.png', 'AWS'),
        _TechIcon('assets/images/vscode.png', 'VS Code'),
      ],
    );
  }

  Widget _buildSocialIcon(String iconPath, String url, {required bool isDark}) {
    final backgroundColor = isDark
        ? KStyle.c25BlackColor
        : KStyle.cLightSurfaceColor;
    final borderColor = isDark
        ? KStyle.cDeepNavyColor
        : KStyle.cLightMutedColor;
    final iconColor = isDark
        ? KStyle.cTextPrimaryColor
        : KStyle.cLightTextColor;

    return GestureDetector(
      onTap: () async {
        final Uri uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SvgPicture.asset(iconPath, color: iconColor),
        ),
      ),
    );
  }
}

class _TechIcon extends StatefulWidget {
  final String imgPath;
  final String label;
  final bool isDark;

  const _TechIcon(this.imgPath, this.label, {this.isDark = false});

  @override
  __TechIconState createState() => __TechIconState();
}

class __TechIconState extends State<_TechIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark
        ? Colors.white.withOpacity(0.1)
        : KStyle.cLightMutedColor;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.1 : 1.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(10),
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: KStyle.cPinkOrgColor.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ]
                    : [],
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Image.asset(widget.imgPath, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.label,
              style: KStyle.paragraphTextStyle.copyWith(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
