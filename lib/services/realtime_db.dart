import 'package:firebase_database/firebase_database.dart';

final database = FirebaseDatabase.instance.ref();
final dataSuhu = database.child('suhu');
final dataKelembaban = database.child('kelembaban');
final dataApi = database.child('api');
final dataAsap = database.child('asap');

//Device Controller
final deviceState = database.child('deviceState');
final fanState = database.child('fanState');
final pumpState = database.child('pumpState');
final servoState = database.child('servoState');