import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';
import '../constants/style.dart';
import 'glow_circle.dart';
import 'glass_container.dart';

class WorkExperienceSection extends StatelessWidget {
  const WorkExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final experiences = [
      const _ExperienceEntry(
        title: 'MOBILE APPLICATION DEVELOPER',
        // company: 'BIM GROUPS OF COMPANY LIMITED',
        company: 'LINUX LAB MYNAMAR COMPANY LIMITED',
        dates: 'February 2026 - Present',
        isHighlighted: true,
      ),
      const _ExperienceEntry(
        title: 'JUNIOR MOBILE APPLICATION DEVELOPER',
        company: 'MYANMAR INFORMATION TECHNOLOGY COMPANY LIMITED',
        dates: 'April 2024 - January 2026',
      ),
      const _ExperienceEntry(
        title: 'INTERNSHIP',
        company: 'TECH PLUS SOLUTION COMPANY LIMITED',
        dates: 'August 2023 - February 2024',
      ),
      const _ExperienceEntry(
        title: 'REGIONAL TEAM LEADER',
        company: 'RENT 2 OWN MYANMAR COMPANY LIMITED',
        dates: 'July 2021 - May 2023',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 900;
        final isDark = Theme.of(context).brightness == Brightness.dark;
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
                right: -90,
                child: GlowCircle(
                  size: 260,
                  color: KStyle.cSecondaryColor,
                  opacity: 0.12,
                  blur: 24,
                ),
              ),
              Positioned(
                bottom: -130,
                left: -90,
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
                      children: [
                        // Section Title
                        Text(
                          'Experience',
                          style: KStyle.titleTextStyle.copyWith(
                            color: KStyle.cPinkOrgColor,
                            fontSize: titleSize,
                          ),
                        ),

                        SizedBox(height: isMobile ? 40 : 80),

                        if (isMobile)
                          _buildMobileTimeline(experiences, isDark: isDark)
                        else
                          _buildDesktopTimeline(experiences, isDark: isDark),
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

  Widget _buildMobileTimeline(
    List<_ExperienceEntry> experiences, {
    required bool isDark,
  }) {
    return Column(
      children: [
        for (int index = 0; index < experiences.length; index++)
          Padding(
            padding: EdgeInsets.only(
              bottom: index == experiences.length - 1 ? 0 : 24,
            ),
            child: _buildExperienceCard(
              experiences[index].title,
              experiences[index].company,
              experiences[index].dates,
              isHighlighted: experiences[index].isHighlighted,
              isDark: isDark,
            ),
          ),
      ],
    );
  }

  Widget _buildDesktopTimeline(
    List<_ExperienceEntry> experiences, {
    required bool isDark,
  }) {
    final lineColor = isDark ? Colors.grey[700]! : KStyle.cLightMutedColor;

    return Column(
      children: List.generate(experiences.length, (index) {
        final entry = experiences[index];
        final isLeft = index.isEven;

        return TimelineTile(
          alignment: TimelineAlign.manual,
          lineXY: 0.5,
          isFirst: index == 0,
          isLast: index == experiences.length - 1,
          indicatorStyle: IndicatorStyle(
            width: 20,
            height: 20,
            indicator: Container(
              decoration: BoxDecoration(
                color: entry.isHighlighted
                    ? KStyle.cPinkOrgColor
                    : (isDark ? Colors.grey[800] : KStyle.cLightMutedColor),
                shape: BoxShape.circle,
                border: entry.isHighlighted
                    ? null
                    : Border.all(
                        color: isDark
                            ? Colors.grey[600]!
                            : KStyle.cLightMutedColor,
                        width: 1,
                      ),
                boxShadow: entry.isHighlighted
                    ? [
                        BoxShadow(
                          color: KStyle.cPinkOrgColor.withOpacity(0.6),
                          blurRadius: 15,
                          spreadRadius: 2,
                        ),
                        BoxShadow(
                          color: KStyle.cPinkOrgColor.withOpacity(0.3),
                          blurRadius: 25,
                          spreadRadius: 5,
                        ),
                      ]
                    : null,
              ),
            ),
          ),
          beforeLineStyle: LineStyle(color: lineColor, thickness: 3),
          afterLineStyle: LineStyle(color: lineColor, thickness: 3),
          startChild: isLeft
              ? _buildTimelineSide(entry, isLeft: true, isDark: isDark)
              : const SizedBox.shrink(),
          endChild: isLeft
              ? const SizedBox.shrink()
              : _buildTimelineSide(entry, isLeft: false, isDark: isDark),
        );
      }),
    );
  }

  Widget _buildTimelineSide(
    _ExperienceEntry entry, {
    required bool isLeft,
    required bool isDark,
  }) {
    final connector = Container(
      height: 2,
      width: 40,
      color: isDark ? Colors.grey[700] : KStyle.cLightMutedColor,
    );

    return Row(
      children: isLeft
          ? [
              Expanded(
                child: _buildExperienceCard(
                  entry.title,
                  entry.company,
                  entry.dates,
                  isHighlighted: entry.isHighlighted,
                  isDark: isDark,
                ),
              ),
              connector,
            ]
          : [
              connector,
              Expanded(
                child: _buildExperienceCard(
                  entry.title,
                  entry.company,
                  entry.dates,
                  isHighlighted: entry.isHighlighted,
                  isDark: isDark,
                ),
              ),
            ],
    );
  }

  Widget _buildExperienceCard(
    String jobTitle,
    String company,
    String dates, {
    required bool isHighlighted,
    required bool isDark,
  }) {
    final cardColor = isHighlighted
        ? KStyle.cPinkOrgColor
        : (isDark
              ? KStyle.cWhiteColor.withOpacity(0.1)
              : KStyle.cLightSurfaceColor);
    final titleColor = isHighlighted
        ? Colors.white
        : (isDark ? KStyle.cTextPrimaryColor : KStyle.cLightTextColor);
    final bodyColor = isHighlighted
        ? Colors.white
        : (isDark
              ? KStyle.cTextSecondaryColor
              : KStyle.cLightSecondaryTextColor);
    final dateColor = isHighlighted
        ? Colors.white
        : (isDark
              ? KStyle.cTextSecondaryColor
              : KStyle.cLightSecondaryTextColor);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Job Title
        Text(
          jobTitle,
          style: KStyle.paraTitleTextStyle.copyWith(
            color: titleColor,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 10),

        // Company Name
        Text(
          company,
          style: KStyle.paragraphTextStyle.copyWith(
            color: bodyColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 8),

        // Dates
        Text(
          dates,
          style: KStyle.paragraphTextStyle.copyWith(
            color: dateColor,
            fontSize: 14,
          ),
        ),
      ],
    );

    if (isHighlighted) {
      return Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: KStyle.cPinkOrgColor.withOpacity(0.22),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: KStyle.cPinkOrgColor.withOpacity(0.35),
              offset: const Offset(0, 10),
              blurRadius: 24,
              spreadRadius: 0,
            ),
          ],
        ),
        child: content,
      );
    }

    return GlassContainer(
      padding: const EdgeInsets.all(25),
      borderRadius: BorderRadius.circular(15),
      opacity: 0.08,
      borderOpacity: 0.18,
      blur: 22,
      tintColor: isDark ? KStyle.cTextPrimaryColor : KStyle.cLightSurfaceColor,
      borderColor: isDark ? KStyle.cTextPrimaryColor : KStyle.cLightMutedColor,
      boxShadow: [
        BoxShadow(
          color: KStyle.cSecondaryColor.withOpacity(0.08),
          offset: const Offset(0, 8),
          blurRadius: 22,
        ),
      ],
      child: content,
    );
  }
}

class _ExperienceEntry {
  final String title;
  final String company;
  final String dates;
  final bool isHighlighted;

  const _ExperienceEntry({
    required this.title,
    required this.company,
    required this.dates,
    this.isHighlighted = false,
  });
}
