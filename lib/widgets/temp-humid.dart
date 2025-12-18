import 'package:flutter/material.dart';
import '../themes/color.dart';
import '../themes/fonts.dart';

class BoxContainer extends StatelessWidget {
  final String icon;
  final String title;
  final String value;
  final String unit;
  final Color color;
  const BoxContainer({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.unit, required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.symmetric(vertical: 15),
      width: MediaQuery.of(context).size.width / 2 - 25,
      height: MediaQuery.of(context).size.height * 0.16,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.3)],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$value$unit', style: UIFonts.hlPurple.copyWith(fontSize: 30, color: Colors.white)),
              Container(
                padding: EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: AppColors.lightPink,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  icon,
                  height: 20,
                  color: AppColors.darkpurple,
                ),
              ),
            ],
          ),
          Text(title, style: UIFonts.hsBlack),
        ],
      ),
    );
  }
}
