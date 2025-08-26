import 'package:flutter/material.dart';
import 'package:fluttter_simple_workspace/assets.dart';
import 'package:fluttter_simple_workspace/design/components/f_svg.dart';
import 'package:fluttter_simple_workspace/design/themes/f_colors.dart';
import 'package:fluttter_simple_workspace/design/themes/f_font_styles.dart';
import 'package:gap/gap.dart';

enum FSortDropdownType { normal, small }

class FSortDropdown extends StatelessWidget {
  const FSortDropdown._({required this.label, required this.type, this.onTap});

  factory FSortDropdown.normal({required String label, VoidCallback? onTap}) {
    return FSortDropdown._(
      label: label,
      onTap: onTap,
      type: FSortDropdownType.normal,
    );
  }

  factory FSortDropdown.small({required String label, VoidCallback? onTap}) {
    return FSortDropdown._(
      label: label,
      onTap: onTap,
      type: FSortDropdownType.small,
    );
  }

  final String label;
  final VoidCallback? onTap;
  final FSortDropdownType type;

  TextStyle _textStyle(BuildContext context) {
    switch (type) {
      case FSortDropdownType.normal:
        return FTextStyles.bodyL.b.copyWith(
          color: FColors.of(context).solidStrong,
        );
      case FSortDropdownType.small:
        return FTextStyles.bodyM.r.copyWith(
          color: FColors.of(context).solidStrong,
        );
    }
  }

  // Todo: 아이콘 이상 확인해보기
  String get _iconAsset {
    switch (type) {
      case FSortDropdownType.normal:
      // return Assets.iconsNormalChevronDownSmallThick;
      case FSortDropdownType.small:
        // return Assets.iconsNormalChevronDownNormalThin;
        return Assets.svgChevronDown;
    }
  }

  double get _gap {
    switch (type) {
      case FSortDropdownType.normal:
        return 4;
      case FSortDropdownType.small:
        return 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap?.call(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Text(label, style: _textStyle(context)),
            Gap(_gap),
            FSvg.asset(
              _iconAsset,
              width: 16,
              height: 16,
              color: FColors.of(context).labelAlternative,
            ),
          ],
        ),
      ),
    );
  }
}
