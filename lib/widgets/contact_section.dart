import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/style.dart';
import 'glow_circle.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 900;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final titleSize = isMobile ? 28.0 : 36.0;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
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
                right: -90,
                child: GlowCircle(
                  size: 240,
                  color: KStyle.cSecondaryColor,
                  opacity: 0.12,
                  blur: 24,
                ),
              ),
              Positioned(
                bottom: -120,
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
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: isMobile
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildContactInfo(titleSize, isMobile, isDark),
                              const SizedBox(height: 40),
                              _buildSocialSection(isMobile, isDark),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 1,
                                child: _buildContactInfo(
                                  titleSize,
                                  isMobile,
                                  isDark,
                                ),
                              ),
                              const SizedBox(width: 60),
                              Expanded(
                                flex: 1,
                                child: _buildSocialSection(isMobile, isDark),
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

  Widget _buildContactInfo(double titleSize, bool isMobile, bool isDark) {
    final bodyColor =
        isDark ? KStyle.cTextPrimaryColor : KStyle.cLightSecondaryTextColor;
    final mutedColor =
        isDark ? KStyle.cTextSecondaryColor : KStyle.cLightSecondaryTextColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Text(
          'Contact',
          style: KStyle.titleTextStyle.copyWith(
            color: KStyle.cPinkOrgColor,
            fontSize: titleSize,
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 30),

        // Email
        Text(
          'kaungkhantsheinoo98.ucsm@gmail.com',
          style: KStyle.paragraphTextStyle.copyWith(
            color: bodyColor,
            fontSize: isMobile ? 16 : 18,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 20),

        // Phone Numbers
        Text(
          '+959796400195',
          style: KStyle.paragraphTextStyle.copyWith(
            color: bodyColor,
            fontSize: isMobile ? 16 : 18,
            fontWeight: FontWeight.w500,
          ),
        ),

        SizedBox(height: isMobile ? 30 : 80),

        // Copyright
        Text(
          'COPYRIGHT ${DateTime.now().year} | ALL RIGHTS RESERVED',
          style: KStyle.paragraphTextStyle.copyWith(
            color: mutedColor,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialSection(bool isMobile, bool isDark) {
    final textColor =
        isDark ? KStyle.cTextPrimaryColor : KStyle.cLightSecondaryTextColor;

    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        // Social Title
        Text(
          'SOCIAL',
          style: KStyle.paraTitleTextStyle.copyWith(
            color: textColor,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),

        SizedBox(height: isMobile ? 30 : 80),

        // Social Media Icons
        Row(
          mainAxisAlignment:
              isMobile ? MainAxisAlignment.start : MainAxisAlignment.end,
          children: [
            _buildSocialIcon(
              'assets/icons/facebook.svg',
              'https://www.facebook.com/kaung.khant.shein.oo.2025/',
              isDark,
            ),
            const SizedBox(width: 20),
            _buildSocialIcon(
              'assets/icons/github.svg',
              'https://github.com/doubleKso',
              isDark,
            ),
            const SizedBox(width: 20),
            _buildSocialIcon(
              'assets/icons/linkedin.svg',
              'https://www.linkedin.com/in/kaung-khant-shein-oo-747874212/',
              isDark,
            ),
            const SizedBox(width: 20),
            _buildSocialIcon(
              'assets/icons/instagram.svg',
              'https://www.instagram.com/doublekso/',
              isDark,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(String iconPath, String url, bool isDark) {
    final backgroundColor =
        isDark ? KStyle.c25BlackColor : KStyle.cLightSurfaceColor;
    final borderColor = isDark ? Colors.grey[700]! : KStyle.cLightMutedColor;
    final iconColor =
        isDark ? KStyle.cTextPrimaryColor : KStyle.cLightTextColor;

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
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              offset: const Offset(0, 2),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Center(
          child: SvgPicture.asset(
            iconPath,
            height: 24,
            width: 24,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}