import 'package:flutter/material.dart';
import 'package:fluttter_simple_workspace/assets.dart';
import 'package:fluttter_simple_workspace/design/components/f_svg.dart';
import 'package:fluttter_simple_workspace/design/themes/f_colors.dart';
import 'package:fluttter_simple_workspace/design/themes/f_font_styles.dart';

class FRoundDropdown extends StatelessWidget {
  const FRoundDropdown({super.key, required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(35),
          border: Border.all(color: FColors.of(context).lineAlternative),
        ),
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  text,
                  style: FTextStyles.bodyL.copyWith(
                    color: FColors.of(context).solidStrong,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 16,
              height: 16,
              child: FSvg.asset(
                Assets.svgChevronDown,
                color: FColors.of(context).solidStrong,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
