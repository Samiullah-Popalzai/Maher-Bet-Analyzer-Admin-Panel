

import 'package:firebase_database/firebase_database.dart';

void getData(){
  final dbRef = FirebaseDatabase.instance.ref("maherlicensekey");
  Future<void> readLicenseData() async {
    final snapshot = await dbRef.get();
    if (snapshot.exists) {
      print("License Data: ${snapshot.value}");
    } else {
      print("No data found");
    }
  }
  readLicenseData();
}