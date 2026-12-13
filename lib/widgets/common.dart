import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';

/// Tinted PNG icon: every icon asset is a black-on-transparent mask, so the
/// same file can be painted in any colour of the palette.
class AppIcon extends StatelessWidget {
  const AppIcon(this.name, {super.key, required this.size, this.color});

  final String name;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/icons/$name.png',
      width: size,
      height: size,
      color: color,
      colorBlendMode: color == null ? null : BlendMode.srcIn,
      filterQuality: FilterQuality.high,
      isAntiAlias: true,
    );
  }
}

/// Rounded white button used in the header (bell, bookmark).
class SoftIconButton extends StatelessWidget {
  const SoftIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.showDot = false,
    this.size = 40,
  });

  final String icon;
  final VoidCallback onTap;
  final bool showDot;
  final double size;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: m(size),
        height: m(size + 2),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(m(14)),
          border: Border.all(color: AppColors.border, width: m(1)),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(0xFF6B4A63).withValues(alpha: 0.06),
              blurRadius: m(12),
              offset: Offset(0, m(4)),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            AppIcon(icon, size: m(19), color: AppColors.ink),
            if (showDot)
              Positioned(
                top: m(9),
                right: m(9),
                child: Container(
                  width: m(7),
                  height: m(7),
                  decoration: const BoxDecoration(
                    color: AppColors.blush,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Small eight-petal mark that sits next to the greeting.
class FlowerMark extends StatelessWidget {
  const FlowerMark({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _FlowerPainter()),
    );
  }
}

class _FlowerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final petalLength = size.width * 0.44;
    final petalWidth = size.width * 0.30;
    final paint = Paint()..color = const Color(0xFFA9709C);
    for (var i = 0; i < 8; i++) {
      final angle = (i * 3.1415926535 / 4);
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      final rect = Rect.fromCenter(
        center: Offset(0, -petalLength * 0.55),
        width: petalWidth,
        height: petalLength,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(petalWidth / 2)),
        paint,
      );
      canvas.restore();
    }
    canvas.drawCircle(
      center,
      size.width * 0.13,
      Paint()..color = const Color(0xFFF3E4EF),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Page transition used for every navigation in the app.
Route<T> smoothRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 330),
    reverseTransitionDuration: const Duration(milliseconds: 240),
    pageBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondary,
    ) => page,
    transitionsBuilder:
        (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondary,
          Widget child,
        ) {
          final CurvedAnimation curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeInCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.035),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
  );
}

/// Background gradient shared by every screen.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppColors.pageGradient),
      child: child,
    );
  }
}

/// Header used by the secondary pages: back arrow + title.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(m(20), m(8), m(20), m(8)),
      child: Row(
        children: <Widget>[
          GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: m(40),
              height: m(40),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(m(14)),
                border: Border.all(color: AppColors.border, width: m(1)),
              ),
              child: Icon(
                Icons.arrow_forward_rounded,
                size: m(20),
                color: AppColors.ink,
              ),
            ),
          ),
          SizedBox(width: m(12)),
          Expanded(
            child: Text(
              title,
              style: m.screenTitle,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (trailing != null) ...<Widget>[SizedBox(width: m(8)), trailing!],
        ],
      ),
    );
  }
}

/// Card container used across the secondary pages.
class SoftCard extends StatelessWidget {
  const SoftCard({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final Widget content = Container(
      padding: padding ?? EdgeInsets.all(m(16)),
      decoration: BoxDecoration(
        color: color ?? AppColors.surface,
        borderRadius: BorderRadius.circular(m(20)),
        border: Border.all(color: AppColors.border, width: m(1)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0xFF6B4A63).withValues(alpha: 0.05),
            blurRadius: m(16),
            offset: Offset(0, m(6)),
          ),
        ],
      ),
      child: child,
    );
    if (onTap == null) return content;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: content,
    );
  }
}

/// Small label pill (used for the style tags and the meta rows).
class TagPill extends StatelessWidget {
  const TagPill({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: m(10), vertical: m(3.5)),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(m(20)),
      ),
      child: Text(label, style: m.tag.copyWith(color: foreground)),
    );
  }
}

/// Row of [icon] + label used for the minutes on the style cards.
class MetaRow extends StatelessWidget {
  const MetaRow({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AppIcon('ic_clock', size: m(13), color: color),
        SizedBox(width: m(5)),
        Flexible(
          child: Text(
            label,
            style: m.cardMeta.copyWith(color: color),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// The square style card used on the home grid and in the collection pages.
class StyleCard extends StatelessWidget {
  const StyleCard({
    super.key,
    required this.style,
    required this.onTap,
    this.imageHeight = 81,
  });

  final HijabStyle style;
  final VoidCallback onTap;
  final double imageHeight;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final bool dark = style.dark;
    final Color body = dark ? AppColors.cardDark : AppColors.cardLight;
    final Color ink = dark ? Colors.white : AppColors.ink;
    final Color pillBg = dark
        ? Colors.white.withValues(alpha: 0.42)
        : Colors.white.withValues(alpha: 0.92);
    final Color pillFg = dark ? const Color(0xFF4A3149) : AppColors.plum;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: body,
          borderRadius: BorderRadius.circular(m(20)),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(0xFF6B4A63)
                  .withValues(alpha: dark ? 0.20 : 0.12),
              blurRadius: m(18),
              offset: Offset(0, m(8)),
            ),
          ],
        ),
        padding: EdgeInsets.all(m(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(m(14)),
              child: SizedBox(
                height: m(imageHeight),
                child: Image.asset(
                  style.image,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
            SizedBox(height: m(5)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: m(6)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    Text(
                      style.name,
                      style: m.cardTitle.copyWith(color: ink),
                      textAlign: TextAlign.right,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: m(4)),
                    Row(
                      children: <Widget>[
                        AppIcon('ic_clock', size: m(13), color: ink),
                        SizedBox(width: m(5)),
                        Flexible(
                          child: Text(
                            style.minutesLabel,
                            style: m.cardMeta.copyWith(color: ink),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: m(6)),
                        TagPill(
                          label: style.tag,
                          background: pillBg,
                          foreground: pillFg,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
