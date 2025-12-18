import 'package:blazeai/services/realtime_db.dart';
import 'package:blazeai/widgets/device_controller.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import '../themes/color.dart';
import '../themes/fonts.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  bool _isManualMode = false;
  bool _fanOn = false;
  bool _pumpOn = false;
  bool _servoOn = false;

  late List<StreamSubscription> _subscriptions;

  @override
  void initState() {
    super.initState();
    _subscriptions = [
      deviceState.onValue.listen((event) {
        final val = event.snapshot.value;
        if (mounted) {
          setState(() {
            _isManualMode = (val == 1);
          });
        }
      }),
      fanState.onValue.listen((event) {
        final val = event.snapshot.value;
        if (mounted) {
          setState(() {
            _fanOn = (val == 1);
          });
        }
      }),
      pumpState.onValue.listen((event) {
        final val = event.snapshot.value;
        if (mounted) {
          setState(() {
            _pumpOn = (val == 1);
          });
        }
      }),
      servoState.onValue.listen((event) {
        final val = event.snapshot.value;
        if (mounted) {
          setState(() {
            _servoOn = (val == 1);
          });
        }
      }),
    ];
  }

  @override
  void dispose() {
    for (var sub in _subscriptions) {
      sub.cancel();
    }
    super.dispose();
  }

  void _setDeviceState(bool isManual) {
    deviceState.set(isManual ? 1 : 0);
  }

  void _setFanState(bool isOn) {
    fanState.set(isOn ? 1 : 0);
  }

  void _setPumpState(bool isOn) {
    pumpState.set(isOn ? 1 : 0);
  }

  void _setServoState(bool isOn) {
    servoState.set(isOn ? 1 : 0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.lightPink,
        borderRadius: const BorderRadius.only(topRight: Radius.circular(40)),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('All Devices', style: UIFonts.hBlack),
                  Text(_isManualMode ? 'Manual Mode' : 'Automatic Mode',
                      style: UIFonts.tbDarkPurple),
                ],
              ),
              Switch(
                value: _isManualMode,
                onChanged: _setDeviceState,
                activeColor: AppColors.darkpurple,
              ),
            ],
          ),
          const SizedBox(height: 15),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DeviceController(
                    icon: 'assets/fan.png',
                    device: 'Exhaust Fan',
                    status: _fanOn ? 'ON' : 'OFF',
                    value: _fanOn,
                    isEnabled: _isManualMode,
                    onChanged: _setFanState,
                  ),
                  DeviceController(
                    icon: 'assets/water-pump.png',
                    device: 'Water Pump',
                    status: _pumpOn ? 'ON' : 'OFF',
                    value: _pumpOn,
                    isEnabled: _isManualMode,
                    onChanged: _setPumpState,
                  ),
                  DeviceController(
                    icon: 'assets/window.png',
                    device: 'Servo Window',
                    status: _servoOn ? 'ON' : 'OFF',
                    value: _servoOn,
                    isEnabled: _isManualMode,
                    onChanged: _setServoState,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
