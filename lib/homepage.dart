import 'package:blazeai/profile.dart';
import 'package:blazeai/screens/devices_screen.dart';
import 'package:blazeai/screens/room_screen.dart';
import 'package:blazeai/services/notif_service.dart';
import 'package:blazeai/services/realtime_db.dart';
import 'package:blazeai/services/settings_service.dart';
import 'package:blazeai/services/weather_models.dart';
import 'package:blazeai/services/weather_service.dart';
import 'package:blazeai/themes/color.dart';
import 'package:blazeai/themes/fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with TickerProviderStateMixin {
  final _weatherService = WeatherService('8f51e5d168b4b9ae22773e2d7218a2d7',); //api key
  Weather? _weather;
  int _selectedIndex = 0;
  late PageController _pageController;
  late AnimationController _tabAnimationController;
  late AnimationController _loadingAnimationController;

  dynamic temperature;
  dynamic humidity;
  dynamic fire;
  dynamic smoke;
  Color fireColor = Colors.black;
  String anim = 'assets/safe.json';
  Color smokeColor = Colors.blue;
  String smokeStatus = 'Safe';
  String smokeDesc = 'Tidak terdeteksi asap. Lingkungan rumah dalam kondisi normal.';

  bool _isLoading = true;
  bool _notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    _initializeHomepage();
  }
  
  void _initializeHomepage() async {
    NotifService().initNotification();
    _loadingAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    
    _loadSettings();
    requestLocationPermission();
    _fetchWeather();
    _setupDatabaseListeners();
    _pageController = PageController();
    _tabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  void _loadSettings() async {
    _notificationsEnabled = await SettingsService().getNotificationsEnabled();
  }

  void _checkLoadingStatus() {
    if (_weather != null &&
        temperature != null &&
        humidity != null &&
        fire != null &&
        smoke != null) {
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      });
    }
  }

  Future<void> requestLocationPermission() async {
    var status = await Permission.location.request();
    if (status.isDenied || status.isPermanentlyDenied) {
      openAppSettings();
    }
  }

  _fetchWeather() async {
    try {
      const locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 100,
      );
      Position position = await Geolocator.getCurrentPosition(locationSettings: locationSettings);
      final weather = await _weatherService.getWeatherByCoordinates(
        position.latitude,
        position.longitude,
      );
      if (mounted) {
        setState(() {
          _weather = weather;
        });
        _checkLoadingStatus();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }
  
  void _setupDatabaseListeners() {
    dataSuhu.onValue.listen((event) {
      if(mounted) {
        setState(() => temperature = event.snapshot.value);
        _checkLoadingStatus();
      }
    });

    dataKelembaban.onValue.listen((event) {
      if(mounted) {
        setState(() => humidity = event.snapshot.value);
        _checkLoadingStatus();
      }
    });

    dataApi.onValue.listen((event) {
      if(mounted) {
        setState(() {
        if (event.snapshot.value == 1){
          fire = "No Fire Detected";
          fireColor = AppColors.lightPink;
          anim = 'assets/safe.json';
        } else {
          if(_notificationsEnabled) {
            NotifService().showNotification(
              title:"Fire Detected! 🔥",
              body: "Segera cari sumber api dan lakukan tindakan pencegahan!"
            );
          }
          fire = "Fire Detected!";
          fireColor = Colors.deepOrange;
          anim = 'assets/fire.json';
        }
      });
      _checkLoadingStatus();
      }
    });

    dataAsap.onValue.listen((event) {
      if(mounted) {
        setState(() {
        smoke = event.snapshot.value;
        _updateSmokeStatus();
      });
      _checkLoadingStatus();
      }
    });
  }
  
  void _updateSmokeStatus() {
     if (smoke <= 300) {
        smokeStatus = "Safe";
        smokeDesc = "Tidak terdeteksi asap. Lingkungan rumah dalam kondisi normal.";
        smokeColor = const Color(0xff6AB0E3);
     } else if (smoke <= 400) {
        smokeStatus = "Alert";
        smokeDesc = "Terdeteksi asap ringan. Periksa area sekitar untuk memastikan tidak ada potensi bahaya.";
        smokeColor = const Color(0xff87AB69);
     } else if (smoke <= 500) {
        if(_notificationsEnabled) {
          NotifService().showNotification(
            title:"Smoke Detected!💨 Status : STANDBY!",
            body: "Segera cari sumber asap dan lakukan tindakan pencegahan!"
          );
        }
        smokeStatus = "Standby!";
        smokeDesc = "Tingkat asap cukup tinggi. Segera cari sumber asap dan lakukan tindakan pencegahan.";
        smokeColor = const Color(0xffFCDB6D);
     } else if (smoke <= 600) {
         if(_notificationsEnabled) {
           NotifService().showNotification(
               title:"Smoke Detected!💨 Status : DANGER!",
               body: "Potensi kebakaran meningkat, siapkan evakuasi jika diperlukan."
           );
         }
        smokeStatus = "Danger!";
        smokeDesc = "Asap tebal terdeteksi. Potensi kebakaran meningkat, siapkan evakuasi jika diperlukan.";
        smokeColor = const Color(0xffFFB76B);
     } else if (smoke <= 700) {
         if(_notificationsEnabled) {
           NotifService().showNotification(
               title:"Smoke Detected!💨 Status : EMERGENCY!",
               body: "Kemungkinan besar terjadi kebakaran, segera evakuasi dan hubungi pemadam."
           );
         }
        smokeStatus = "Emergency!";
        smokeDesc = "Asap sangat pekat. Kemungkinan besar terjadi kebakaran, segera evakuasi dan hubungi pemadam.";
        smokeColor = const Color(0xffFF4848);
     } else {
         if(_notificationsEnabled) {
           NotifService().showNotification(
               title:"Smoke Detected!💨 Status : EXTREME!",
               body: "Kemungkinan besar terjadi kebakaran, segera evakuasi dan hubungi pemadam."
           );
         }
        smokeStatus = "Extreme Danger!";
        smokeColor = const Color(0xffFF0000);
        smokeDesc = "Asap sangat pekat. Kemungkinan besar terjadi kebakaran, segera evakuasi dan hubungi pemadam.";
        smoke = 800;
     }
  }

  String getWeatherIcon(String? mainCondition) {
    if (mainCondition == null) return 'assets/sunny.png';
    switch (mainCondition.toLowerCase()) {
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
        return 'assets/clouds.png';
      case 'rain':
      case 'drizzle':
      case 'shower rain':
        return 'assets/rain.png';
      case 'thunderstorm':
        return 'assets/thunderstorm.png';
      case 'clear':
        return 'assets/sunny.png';
      default:
        return 'assets/sunny.png';
    }
  }
  
  @override
  void dispose() {
    _pageController.dispose();
    _tabAnimationController.dispose();
    _loadingAnimationController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 700),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: _isLoading ? _buildLoadingScreen() : _buildMainContent(),
    );
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      key: const ValueKey('loading'),
      backgroundColor: AppColors.darkpurple.withOpacity(0.5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: _loadingAnimationController,
              child: Lottie.asset(
                'assets/loading.json',
                height: 200,
                width: 200,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return Scaffold(
      key: const ValueKey('main_content'),
      backgroundColor: AppColors.darkpurple,
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    getWeatherIcon(_weather?.mainCondition),
                    height: 30,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${_weather?.temperature.round() ?? '...'}°C',
                    style: UIFonts.hlLightPink,
                  ),
                ],
              ),
              Text(
                "Today's Weather",
                style: UIFonts.tLightPink,
              ),
            ],
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.purple,
                AppColors.darkpurple,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Profilepage()),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.lightPink,
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/profile.jpg',
                    height: 35,
                    width: 35,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.01),
          _buildCustomTabBar(context),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => _selectedIndex = index);
              },
              children: [
                RoomScreen(
                  temperature: temperature,
                  humidity: humidity,
                  fire: fire,
                  fireColor: fireColor,
                  anim: anim,
                  smoke: smoke,
                  smokeColor: smokeColor,
                  smokeStatus: smokeStatus,
                  smokeDesc: smokeDesc,
                ),
                const DevicesScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomTabBar(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.07,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.lightPink.withOpacity(0.3),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            alignment: _selectedIndex == 0 ? Alignment.centerLeft : Alignment.centerRight,
            duration: const Duration(milliseconds: 400),
            curve: Curves.fastOutSlowIn,
            child: Container(
              width: MediaQuery.of(context).size.width / 2 - 25,
              height: MediaQuery.of(context).size.height * 0.06,
              decoration: BoxDecoration(
                color: AppColors.darkpurple,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              _buildTabItem(context, 'Room', 0),
              _buildTabItem(context, 'Devices', 1),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(BuildContext context, String title, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _onItemTapped(index),
        child: Container(
          color: Colors.transparent,
          alignment: Alignment.center,
          child: Text(
            title,
            style: _selectedIndex == index
                ? UIFonts.hLightPink
                : UIFonts.hPurple.copyWith(color: Colors.black38),
          ),
        ),
      ),
    );
  }
}
