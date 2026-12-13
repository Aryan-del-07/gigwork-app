import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 110,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 8,
            left: 16,
            child: _Dot(size: 8, color: AppColors.primaryLight.withValues(alpha: 0.45)),
          ),
          Positioned(
            top: 22,
            right: 10,
            child: _Dot(size: 7, color: AppColors.priorityMedium.withValues(alpha: 0.8)),
          ),
          Positioned(
            bottom: 14,
            left: 8,
            child: _Dot(size: 6, color: AppColors.priorityLow.withValues(alpha: 0.65)),
          ),
          Positioned(
            bottom: 20,
            right: 16,
            child: _Dot(size: 9, color: AppColors.primary.withValues(alpha: 0.35)),
          ),
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.28),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 44,
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final double size;
  final Color color;

  const _Dot({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
