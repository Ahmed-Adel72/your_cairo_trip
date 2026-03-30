import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';

class HeadlineWidget extends StatelessWidget {
  const HeadlineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textDirection: TextDirection.rtl,
      text: TextSpan(
        style: AppTextStyles.headlineBase,
        children: [
          TextSpan(text: AppStrings.headlineStart),
          TextSpan(
            text: AppStrings.headlineMiddle,
            style: AppTextStyles.headlineHighlight,
          ),
          TextSpan(text: AppStrings.headlineEnd),
        ],
      ),
    );
  }
}
