import 'package:flutter/material.dart';

import '../profile_store.dart';
import '../theme.dart';

/// The profile picture, painted from whatever she picked in حسابي: a circle by
/// default, or a rounded square like the one in the home header.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.size,
    this.cornerRadius,
    this.borderWidth = 3,
    this.shadowBlur = 18,
    this.shadowOffset = 8,
  });

  /// Authored against the 390 pt design grid; scaled by [MetricsScope].
  final double size;
  final double? cornerRadius;
  final double borderWidth;
  final double shadowBlur;
  final double shadowOffset;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final ProfileStore store = ProfileScope.of(context);
    final bool circle = cornerRadius == null;
    final double outer = circle ? size / 2 : cornerRadius!;
    final double inner = circle ? size / 2 : cornerRadius! - borderWidth / 2;

    return Container(
      width: m(size),
      height: m(size),
      decoration: BoxDecoration(
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(m(outer)),
        border: Border.all(color: Colors.white, width: m(borderWidth)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.plum.withValues(alpha: 0.16),
            blurRadius: m(shadowBlur),
            offset: Offset(0, m(shadowOffset)),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(m(inner)),
        child: Image(
          image: store.image,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.high,
        ),
      ),
    );
  }
}
