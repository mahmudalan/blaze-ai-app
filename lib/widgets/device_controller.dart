import 'package:flutter/material.dart';
import '../themes/color.dart';
import '../themes/fonts.dart';

class DeviceController extends StatelessWidget {
  final String icon;
  final String device;
  final String status;
  final bool value;
  final bool isEnabled;
  final ValueChanged<bool>? onChanged;

  const DeviceController({
    super.key,
    required this.icon,
    required this.device,
    required this.status,
    required this.value,
    this.isEnabled = true,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.12,
      padding: EdgeInsets.all(15),
      margin: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.darkpurple.withOpacity(0.8),
            AppColors.darkpurple.withOpacity(0.3),
          ],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.lightPink.withOpacity(0.3),
                ),
                child: Image.asset(
                  icon,
                  height: 25,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(device, style: UIFonts.hsLightPink),
                  Text(status, style: UIFonts.tBlack),
                ],
              ),
            ],
          ),
          Switch(
            value: value,
            onChanged: isEnabled ? onChanged : null,
            activeColor: AppColors.darkpurple,
            inactiveThumbColor: Colors.grey,
            inactiveTrackColor: Colors.grey.withOpacity(0.5),
          ),
        ],
      ),
    );
  }
}
