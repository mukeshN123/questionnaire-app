import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';

class CommonLoader extends StatelessWidget {
  final double size;

  const CommonLoader({
    super.key,
    this.size = 30,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: const CircularProgressIndicator(
        strokeWidth: 3,
        color: AppColors.primary,
      ),
    );
  }
}