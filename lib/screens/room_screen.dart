import 'package:blazeai/themes/color.dart';
import 'package:blazeai/themes/fonts.dart';
import 'package:blazeai/widgets/temp-humid.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/smoke_indicator.dart';

Future<void> _launchEmergencyCall(BuildContext context) async {
  final Uri url = Uri.parse('tel:113');
  if (!await launchUrl(url)) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak dapat melakukan panggilan darurat.')),
      );
    }
  }
}

class RoomScreen extends StatelessWidget {
  final dynamic temperature;
  final dynamic humidity;
  final String? fire;
  final Color fireColor;
  final String anim;
  final dynamic smoke;
  final Color smokeColor;
  final String smokeStatus;
  final String smokeDesc;

  const RoomScreen({
    super.key,
    required this.temperature,
    required this.humidity,
    required this.fire,
    required this.fireColor,
    required this.anim,
    required this.smoke,
    required this.smokeColor,
    required this.smokeStatus,
    required this.smokeDesc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.lightPink,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.lightPink.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 5, bottom: 20),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.purple,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
          Text('Current Conditions', style: UIFonts.hBlack),
          SizedBox(height: 5,),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: BoxContainer(
                          icon: 'assets/heat.png',
                          title: 'Temperature',
                          value: '$temperature',
                          unit: '°C',
                          color: const Color(0xffFFA85D),
                        ),
                      ),
                      const SizedBox(width: 10),
                       Expanded(
                         child: BoxContainer(
                          icon: 'assets/humid.png',
                          title: 'Humidity',
                          value: '$humidity',
                          unit: '%',
                          color: const Color(0xffB1C9EF),
                                               ),
                       ),
                    ],
                  ),
                
                  Container(
                    padding: const EdgeInsets.all(15),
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(7),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color:
                                          AppColors.lightPink.withOpacity(0.5),
                                    ),
                                    child: Image.asset(
                                      'assets/fire.png',
                                      height: 18,
                                      color: AppColors.black,
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  Text(
                                    'Fire Monitor',
                                    style: UIFonts.hsBlack,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text('$fire',
                                  style: UIFonts.hPurple
                                      .copyWith(color: fireColor)),
                              const SizedBox(height: 15),
                              if (fire == "Fire Detected!")
                                ElevatedButton.icon(
                                  onPressed: () => _launchEmergencyCall(context),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color.fromARGB(255, 211, 63, 52),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  icon: const Icon(Icons.call,
                                      color: Colors.white, size: 16),
                                  label: const Text(
                                    'Panggilan Darurat',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'Roboto',
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Lottie.asset(anim, width: 80)
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.purple, width: 1.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          spacing: 7,
                          children: [
                            Container(
                              padding: EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.darkpurple.withOpacity(0.3),
                              ),
                              child: Image.asset('assets/smoke.png', height: 18, color: AppColors.black,),
                            ),
                            Text(
                              'Smoke Indicator',
                              style: UIFonts.hsBlack,
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 200,
                              width: 200,
                              child: TweenAnimationBuilder<double>(
                                duration: const Duration(milliseconds: 1500),
                                curve: Curves.elasticOut,
                                tween: Tween<double>(
                                  begin: 0,
                                  end: smoke == null ? 0 : (smoke / 400.0).clamp(0.0, 1.1),
                                ),
                                builder: (context, progressValue, child) {
                                  return Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      CustomPaint(
                                        size: const Size(200, 200),
                                        painter: SmokeIndicatorPainter(
                                          progress: progressValue,
                                          smokeColor: smokeColor,
                                        ),
                                      ),
                                      child!,
                                    ],
                                  );
                                },
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TweenAnimationBuilder<double>(
                                      duration: const Duration(milliseconds: 1000),
                                      curve: Curves.easeOutBack,
                                      tween: Tween<double>(begin: 0.5, end: 1.0),
                                      builder: (context, scale, _) =>
                                          Transform.scale(
                                        scale: scale,
                                        child: Container(
                                          padding: const EdgeInsets.all(15),
                                          decoration: BoxDecoration(
                                            color: AppColors.lightPink,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: smokeColor.withOpacity(0.3),
                                                blurRadius: 10,
                                                spreadRadius: 2,
                                              ),
                                            ],
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                '${smoke ?? 0}',
                                                style: UIFonts.hlBlack,
                                              ),
                                              Text(
                                                'PPM',
                                                style: UIFonts.tBlack,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [smokeColor.withOpacity(0.5), smokeColor],
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                            ),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: smokeColor.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width * 0.35,
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                    color: AppColors.lightPink,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/warning.png',
                                      color: AppColors.black,
                                      height: 18,
                                    ),
                                     const SizedBox(width: 7),
                                    Text(
                                      smokeStatus,
                                      style: UIFonts.hsBlack,
                                    )
                                  ],
                                ),
                              ),
                               const SizedBox(height: 5),
                              Text(
                                textAlign: TextAlign.justify,
                                smokeDesc,
                                style: UIFonts.tbBlack.copyWith(color: Colors.black38),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
} 