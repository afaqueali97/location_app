import 'package:flutter/material.dart';
import 'package:rsu_mobile/utils/colors.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class GeneralButton extends StatelessWidget {

  final String text;
  final Color textColor;
  final void Function()? onPressed;
  final double marginHorizontal;
  final double marginVertical;
  final Color color;
  // final Color? secondColor;
  final double fontSize;
  final double radiusLeft;
  final double radiusRight;
  final double width;
  final double height;
  final BorderSide borderSide;
  final dynamic icon;
  final dynamic suffixIcon;
  final double iconSize;

  const GeneralButton({super.key,this.borderSide=BorderSide.none, this.onPressed, this.text='Submit',this.textColor=kWhiteColor, this.marginHorizontal=0, this.marginVertical=0, this.color=kPrimaryColor, this.fontSize = 18.0, this.radiusLeft = 25, this.radiusRight = 25, this.width = 500, this.height = 44, this.icon, this.suffixIcon, this.iconSize = 19});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: marginHorizontal, vertical: marginVertical),
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed, // Disable when isEnabled is false
        style: ElevatedButton.styleFrom(
          backgroundColor: color, // Button color
          padding: EdgeInsets.all(3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.horizontal(
              left: Radius.circular(radiusLeft),
              right: Radius.circular(radiusRight),
            ),
          ),
          elevation: 2, // Optional shadow
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null)
                icon is String
                    ? Image.asset("assets/icons/$icon.png", height: iconSize)
                    : Icon(icon, size: iconSize, color: kWhiteColor),
              Text(
                " $text",
                style: TextStyle(
                  fontSize: fontSize,
                  color: textColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
              if (suffixIcon != null)
                suffixIcon is String
                    ? Image.asset("assets/icons/$suffixIcon.png", height: iconSize)
                    : Icon(suffixIcon, size: iconSize, color: kWhiteColor),
            ],
          ),
        ),
      ),
    );
  }
}
