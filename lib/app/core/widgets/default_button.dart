import 'package:flutter/material.dart';
import 'package:to_do_flutter/app/core/theme/app_colors.dart';

class DefaultButton extends StatelessWidget {
  final String txtButton;
  final Color textColor;
  final Color colorButton;
  final bool filled;
  final EdgeInsets? margin;
  final Function()? onTap;

  const DefaultButton({
    super.key,
    required this.txtButton,
    this.textColor = AppColors.white,
    this.colorButton = AppColors.primaryColor,
    this.filled = true,
    this.margin,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: onTap == null ? .4 : 1,
        child: Container(
          height: 52,
          margin: margin,
          decoration: BoxDecoration(
            color: filled ? colorButton : AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: filled ? null : Border.all(color: colorButton, width: 1),
          ),
          alignment: Alignment.center,
          child: Text(
            txtButton,
            style: TextStyle(color: filled ? textColor : colorButton),
          ),
        ),
      ),
    );
  }
}
