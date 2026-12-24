import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

enum OptionTileState { neutral, selected, correct, incorrect }

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.label,
    this.state = OptionTileState.neutral,
    this.onTap,
  });

  final String label;
  final OptionTileState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final successColor =
        isDark ? AppColors.successDark : AppColors.successLight;
    final errorColor = isDark ? AppColors.errorDark : AppColors.errorLight;

    Color borderColor = cs.outlineVariant;
    Color bgColor = isDark ? AppColors.cardDark : AppColors.cardLight;
    IconData? trailingIcon;
    Color? trailingColor;

    switch (state) {
      case OptionTileState.neutral:
        break;
      case OptionTileState.selected:
        borderColor = cs.primary;
        bgColor = cs.primaryContainer.withValues(alpha: 0.45);
        break;
      case OptionTileState.correct:
        borderColor = successColor;
        bgColor = successColor.withValues(alpha: 0.14);
        trailingIcon = Icons.check_circle;
        trailingColor = successColor;
        break;
      case OptionTileState.incorrect:
        borderColor = errorColor;
        bgColor = errorColor.withValues(alpha: 0.14);
        trailingIcon = Icons.cancel;
        trailingColor = errorColor;
        break;
    }

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: borderColor,
              width: state == OptionTileState.neutral ? 1 : 2,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, color: trailingColor, size: 22),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
