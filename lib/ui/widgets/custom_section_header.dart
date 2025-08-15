import 'package:flutter/material.dart';
import 'package:rsu_mobile/utils/colors.dart';

class CustomSectionHeader extends StatelessWidget {
  final String title;
  const CustomSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: kLightGreyColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: kBlack45Color,
        ),
      ),
    );
  }
}
