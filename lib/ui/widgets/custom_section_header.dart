import 'package:flutter/material.dart';
import 'package:rsu_mobile/utils/colors.dart';

class CustomSectionHeader extends StatelessWidget {
  final String title;
  const CustomSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16, bottom: 8),
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        textAlign: TextAlign.left,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: kBlackColor,
        ),
      ),
    );
  }
}
