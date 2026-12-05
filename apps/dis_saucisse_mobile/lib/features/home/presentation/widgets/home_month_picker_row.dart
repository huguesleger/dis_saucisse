import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/core/i18n/translations.g.dart';
import 'package:flutter/material.dart';

class HomeMonthPickerRow extends StatelessWidget {
  const HomeMonthPickerRow({
    super.key,
    required this.label,
    required this.photoCount,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int photoCount;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? DsColors.surfaceStrong : Colors.transparent,
    borderRadius: DsRadius.mediumAll,
    child: InkWell(
      onTap: onTap,
      borderRadius: DsRadius.mediumAll,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: DsSpacing.m, vertical: DsSpacing.s),
        child: Row(
          children: <Widget>[
            Expanded(child: Text(label, style: DsTextStyles.bodyBold)),
            Text(
              photoCount == 1 ? t.home.monthPicker.photosSingle : t.home.monthPicker.photosSeveral(count: photoCount),
              style: DsTextStyles.caption,
            ),
            const SizedBox(width: DsSpacing.s),
            Icon(
              selected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: selected ? DsColors.text : DsColors.border,
            ),
          ],
        ),
      ),
    ),
  );
}
