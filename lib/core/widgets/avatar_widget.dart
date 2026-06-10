import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_colors.dart';

class AvatarWidget extends StatelessWidget {
  final String name;
  final double size;
  final int? colorIndex;
  final Widget? child;

  const AvatarWidget({
    super.key,
    required this.name,
    this.size = 40,
    this.colorIndex,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final initials = _getInitials(name);
    final color = colorIndex != null
        ? AppColors.avatarColors[colorIndex! % AppColors.avatarColors.length]
        : _getColorFromName(name);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppTheme.radiusSM),
      ),
      child: child ??
          Center(
            child: Text(
              initials,
              style: TextStyle(
                color: AppColors.surfaceColor,
                fontWeight: FontWeight.w600,
                fontSize: size * 0.4,
              ),
            ),
          ),
    );
  }

  String _getInitials(String name) {
    final words = name.trim().split(' ');
    if (words.isEmpty) return '?';
    if (words.length == 1) return words[0][0].toUpperCase();
    return '${words[0][0]}${words[1][0]}'.toUpperCase();
  }

  Color _getColorFromName(String name) {
    int sum = 0;
    for (var i = 0; i < name.length; i++) {
      sum += name.codeUnitAt(i);
    }
    return AppColors.avatarColors[sum % AppColors.avatarColors.length];
  }
}
