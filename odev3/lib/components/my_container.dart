import 'package:flutter/material.dart';
import 'package:odev3/theme/app_colors.dart';

class MyContainer extends StatelessWidget {
  final String txt;
  final Icon vIcon;
  final double vWidth;
  const MyContainer({
    super.key,
    required this.txt,
    required this.vIcon,
    required this.vWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: vWidth,
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: AppColors.divColor,
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      child: Row(
        children: [
          vIcon,
          SizedBox(width: 8),
          Expanded(
            child: Center(
              child: Text(
                txt,
                style: TextStyle(color: AppColors.textColor, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
