import 'dart:math';

import 'package:adminpanel/constants/colors.dart';
import 'package:adminpanel/firebase.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';


final GlobalKey<_CardsState> cardsKey = GlobalKey<_CardsState>();
bool isProWindow = false;

void main() async {

  // Ensure that Firebase is initialized before runApp

  WidgetsFlutterBinding.ensureInitialized();


  // Initialize Firebase with your web-specific options

  // REPLACE THESE VALUES WITH YOUR ACTUAL firebaseConfig FROM STEP 2

  await Firebase.initializeApp(

    options: const FirebaseOptions(

      apiKey: "", // e.g., "AIzaSyC0..."
      authDomain: "", // e.g., "maher-app-cf6a2.firebaseapp.com"
      databaseURL: "",
      projectId: "",
      storageBucket: "",
      messagingSenderId: "",
      appId: "",
        measurementId: ""
    ),

  );


  runApp(const MyApp()); // Your main app widget

}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Admin Panel',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.light(
          primary: AppColors.bar,
          secondary: const Color(0xFFD32F2F),
          background: const Color(0xFFE3E3EE),
          surface: AppColors.white,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onBackground: Colors.black87,
          onSurface: Colors.black87,
          error: Colors.red,
          onError: Colors.white,
        ),
      ),
      home: const MyHomePage(title: 'Welcome, Maher!'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _FreeVersion();
}

class _FreeVersion extends State<MyHomePage> {
  int _selectedWindow = 1; // 1 = window(), 2 = window2()

  void _changeWindow(int windowIndex) {
    setState(() {
      _selectedWindow = windowIndex;
    });
  }
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: <Widget>[
          dashboard(_changeWindow),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  welcomeBar(),
                  Expanded(
                      child: _selectedWindow == 1
                          ? freeWindow()
                          : _selectedWindow == 2
                          ? proWindow()
                          : _selectedWindow == 3
                          ? settingsWindow()
                          : Center(child: Text("Not Found")),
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



Widget dashboard(Function(int) onSelectWindow) {
  return Padding(
    padding: const EdgeInsets.only(left: 10, top: 20, bottom: 20),
    child: Container(
      width: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.blue,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Admin Panel',
              style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Navigation',
              style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 8),
            ),
          ),
          const SizedBox(height: 10),
            // ✅ Navigation buttons
          GestureDetector(
            onTap: () => {onSelectWindow(1),
              AppColors.freebtn=AppColors.selected,
              AppColors.probtn=AppColors.bar,
              AppColors.setting=AppColors.bar,
            isProWindow=false,
            cardsKey.currentState?.fetchData()
            },
            child: dashboardButton('Free version', Icons.dashboard, AppColors.freebtn),
          ),
          GestureDetector(
            onTap: () => {onSelectWindow(2),
            AppColors.freebtn=AppColors.bar,
            AppColors.probtn=AppColors.selected,
            AppColors.setting=AppColors.bar,
            isProWindow=true,
            cardsKey.currentState?.fetchData()
            },
            child: dashboardButton('Pro Version', Icons.dashboard, AppColors.probtn),
          ),
          const Spacer(),
          /*GestureDetector(
            onTap: () => {onSelectWindow(3),
              AppColors.freebtn=AppColors.bar,
              AppColors.probtn=AppColors.bar,
              AppColors.setting=AppColors.selected},
            child: dashboardButton('Settings', Icons.settings, AppColors.setting),
          )*/
        ],
      ),
    ),
  );
}

Widget dashboardButton(String name, IconData icon, Color color) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10, right: 10),
    child: Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.bar,
              borderRadius: BorderRadius.circular(50),
            ),
            padding: const EdgeInsets.all(4),
            child: Icon(
              icon,
              color: AppColors.white,
              size: 15,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            name,
            style: const TextStyle(
                color: AppColors.white, fontWeight: FontWeight.bold, fontSize: 10),
          )
        ],
      ),
    ),
  );
}

Widget welcomeBar() {
  return const Padding(
    padding: EdgeInsets.only(top: 20, bottom: 20),
    child: Text(
      'Welcome, Dear Maher!',
      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
    ),
  );
}

Widget freeWindow() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
       Cards(key: cardsKey),
      const SizedBox(height: 20),
      Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: 10,right: 0,top: 0,bottom: 20),
            child: listWindow(),
          )
      ), // fill remaining vertical space
    ],
  );
}

Widget proWindow() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
       Cards(key: cardsKey),
      const SizedBox(height: 20),
      Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: 10,right: 0,top: 0,bottom: 20),
            child: listWindow(),
          )
      ), // fill remaining vertical space
    ],
  );
}

Widget settingsWindow() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Cards(),
      const SizedBox(height: 20),
      Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: 10,right: 0,top: 0,bottom: 20),
            child: listWindow(),
          )
      ), // fill remaining vertical space
    ],
  );
}

class Cards extends StatefulWidget {
  const Cards({super.key});

  @override
  State<Cards> createState() => _CardsState();
}

class _CardsState extends State<Cards> {
  final databaseRef = FirebaseDatabase.instance.ref();
  int totalCount = 0;
  double totalSold = 0;
  int expiredCount = 0;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    print("fetchData called");
    final snapshot = await databaseRef.get(); // or databaseRef.once()
    final data = snapshot.value as Map<dynamic, dynamic>?;

    if (data != null) {
      int count = 0;
      double sold = 0;
      int expired = 0;

      data.forEach((key, value) {
        final record = Map<String, dynamic>.from(value);

        bool isPro = record['pro'] ?? false;

        if (isProWindow) {
          if (!isPro) return;
        } else {
          if (isPro) return;
        }

        count++;
        sold += double.tryParse(record['paid']?.toString() ?? '0') ?? 0;
        if (record['is_expired'] == true) {
          expired++;
        }
      });

      setState(() {
        totalCount = count;
        totalSold = sold;
        expiredCount = expired;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        card('Count', totalCount.toString(), AppColors.bar),
        card('Sold', '${totalSold}', AppColors.bar),
        LicenseProgress(expiredLicenses: expiredCount, totalLicenses: totalCount),
      ],
    );
  }
}


Widget card(String title, String number, Color color) {
  return SizedBox(
    width: 130,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text(number,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: color))
          ],
        ),
      ),
    ),
  );
}

class LicenseProgress extends StatelessWidget {
  final int expiredLicenses;
  final int totalLicenses;

  const LicenseProgress({
    super.key,
    required this.expiredLicenses,
    required this.totalLicenses,
  });

  @override
  Widget build(BuildContext context) {
    double percentExpired = expiredLicenses / totalLicenses;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Expiration', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            CircularPercentIndicator(
              radius: 50.0,
              lineWidth: 5.0,
              animation: true,
              percent: percentExpired,
              center: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "$expiredLicenses Expired",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.warning),
                  ),
                  Text(
                    "${totalLicenses - expiredLicenses} Active",
                    style: const TextStyle(fontSize: 14, color: AppColors.bar),
                  ),
                ],
              ),
              circularStrokeCap: CircularStrokeCap.round,
              progressColor: AppColors.warning,
              backgroundColor: AppColors.bar,
            ),
          ],
        ),
      ),
    );
  }
}

Widget listWindow() {
  return BothScrollExample();
}

class BothScrollExample extends StatefulWidget {
  const BothScrollExample({super.key});

  @override
  State<BothScrollExample> createState() => _BothScrollExampleState();
}
class _BothScrollExampleState extends State<BothScrollExample> {
  final databaseRef = FirebaseDatabase.instance.ref(); // parent node
  Map<String, dynamic> licenses = {}; // will hold all license records

  @override
  void initState() {
    super.initState();
    fetchLicenses(); // call fetch function when widget loads
  }

  // Fetch function
  void fetchLicenses() {
    databaseRef.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      if (data != null) {
        setState(() {
          licenses = Map<String, dynamic>.from(data); // all top-level nodes
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final horizontalController = ScrollController();
    final verticalController = ScrollController();

    return Scrollbar(
      controller: horizontalController,
      thumbVisibility: true,
      child: SingleChildScrollView(
        controller: horizontalController,
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OutlinedButton(
              onPressed: () {
                showAddRecordDialog(context);
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.bar,
              ),
              child: Text('Add New Record',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 10
                ),
              ),
            ),

            SizedBox(height: 10,),
            Expanded(
              child: Scrollbar(
                controller: verticalController,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: verticalController,
                  scrollDirection: Axis.vertical,
                  child: Column(
                    children: licenses.entries.map((entry) {
                      final licenseKey = entry.key;
                      final data = Map<String, dynamic>.from(entry.value);
                      return ConstrainedBox(
                        constraints: BoxConstraints(minWidth: 1000),
                        child: singleList(licenseKey, data,context),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void updateRecordInFirebase(
    bool pro,
    String license,
    String validUntil,
    bool used,
    bool expired,
    String userName,
    String email,
    String phone,
    String price,
    String paid,
    String remaining,
    ) {
  final databaseRef = FirebaseDatabase.instance.ref(license);

  databaseRef.update({
    "valid_until": validUntil,
    "is_license_used": used,
    "is_expired": expired,
    "user_name": userName,
    "email": email,
    "phone": phone,
    "price": price,
    "paid": paid,
    "remaining": remaining,
    "pro": pro,
  }).then((_) {
    print("Record $license updated successfully!");
  }).catchError((error) {
    print("Failed to update record: $error");
  });
}
Future<void> showEditRecordDialog(BuildContext context, String license, Map<String, dynamic> data) async {
  final validController = TextEditingController(text: data['valid_until'] ?? "");
  String usedValue = (data['is_license_used'] ?? false).toString();
  String expiredValue = (data['is_expired'] ?? false).toString();
  String proValue = (data['pro'] ?? false).toString();
  final userNameController = TextEditingController(text: data['user_name'] ?? "");
  final emailController = TextEditingController(text: data['email'] ?? "");
  final phoneController = TextEditingController(text: data['phone'] ?? "");
  final priceController = TextEditingController(text: data['price'] ?? "0");
  final paidController = TextEditingController(text: data['paid'] ?? "0");
  final remainingController = TextEditingController(text: data['remaining'] ?? "0");

  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Edit Record - $license'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Similar to Add, but license is fixed (read-only)
              Text('License: $license', style: const TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                controller: validController,
                decoration: const InputDecoration(labelText: 'Valid Until'),
                readOnly: true,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2023),
                    lastDate: DateTime(2030),
                  );
                  if (pickedDate != null) {
                    validController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                  }
                },
              ),
              DropdownButtonFormField<String>(
                value: usedValue,
                decoration: const InputDecoration(labelText: 'Used'),
                items: const [
                  DropdownMenuItem(value: "true", child: Text("true")),
                  DropdownMenuItem(value: "false", child: Text("false")),
                ],
                onChanged: (value) => usedValue = value!,
              ),
              DropdownButtonFormField<String>(
                value: expiredValue,
                decoration: const InputDecoration(labelText: 'Expired'),
                items: const [
                  DropdownMenuItem(value: "true", child: Text("true")),
                  DropdownMenuItem(value: "false", child: Text("false")),
                ],
                onChanged: (value) => expiredValue = value!,
              ),
              DropdownButtonFormField<String>(
                value: proValue,
                decoration: const InputDecoration(labelText: 'pro'),
                items: const [
                  DropdownMenuItem(value: "true", child: Text("true")),
                  DropdownMenuItem(value: "false", child: Text("false")),
                ],
                onChanged: (value) => proValue = value!,
              ),
              TextField(controller: userNameController, decoration: const InputDecoration(labelText: 'User Name')),
              TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
              TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Phone')),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                onChanged: (_) => updateRemaining(priceController, paidController, remainingController),
              ),
              TextField(
                controller: paidController,
                decoration: const InputDecoration(labelText: 'Paid'),
                onChanged: (_) => updateRemaining(priceController, paidController, remainingController),
              ),
              TextField(controller: remainingController, decoration: const InputDecoration(labelText: 'Remaining'), readOnly: true),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              updateRecordInFirebase(
                proValue  == "false",
                license,
                validController.text,
                usedValue == "true",
                expiredValue == "true",
                userNameController.text,
                emailController.text,
                phoneController.text,
                priceController.text,
                paidController.text,
                remainingController.text,
              );
              Navigator.of(context).pop();
            },
            child: const Text('Save'),
          ),
        ],
      );
    },
  );
}
void deleteRecordFromFirebase(String license) {
  final databaseRef = FirebaseDatabase.instance.ref(license);

  databaseRef.remove().then((_) {
    print("Record $license deleted successfully!");
  }).catchError((error) {
    print("Failed to delete record: $error");
  });
}


Widget singleList(String license, Map<String, dynamic> data,BuildContext context) {

  bool isPro = data['pro'] ?? false;
  if(isProWindow){
    if (!isPro) {
      return const SizedBox.shrink();
    }
  }else{
    if (isPro) {
      return const SizedBox.shrink();
    }
  }
  return Card(
    child: Padding(
      padding: EdgeInsets.only(left: 5, right: 10, top: 10, bottom: 10),
      child: Row(
        children: [
          OutlinedButton(
            onPressed: () {showEditRecordDialog(context, license, data);}, // Edit button
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.editbtn,
            ),
            child: Text(
              'Edit',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
          SizedBox(width: 20),
          OutlinedButton(
            onPressed: () {deleteRecordFromFirebase(license);}, // Delete button
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.deletebtn,
            ),
            child: Text(
              'Delete',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
          SizedBox(width: 20),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('License',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text(license)],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Valid',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text(data['valid_until'] ?? '')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Used',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text( (data['is_license_used'] ?? false) ? 'Yes' : 'No')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Expiration',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text( (data['is_expired'] ?? false) ? 'Expired' : 'Not Expired')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('User Name',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text( data['user_name'] ?? '')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Email',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text( data['email'] ?? '')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Phone',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text(data['phone'] ?? '')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Price',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text( data['price'] ?? '')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Paid',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text(data['paid'] ?? '')],
          ),
          SizedBox(width: 20,),
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Remaining',
              style: TextStyle( fontSize: 10, color: AppColors.cardTitle),),Text(data['remaining'] ?? '')],
          ),

        ],
      ),
    ),
  );
}

// Helper function for consistent column styling
Widget buildColumn(String title, String value) {
  return Padding(
    padding: const EdgeInsets.only(right: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 10, color: AppColors.cardTitle)),
        Text(value, style: TextStyle(fontSize: 10)),
      ],
    ),
  );
}


String generateRandomLicense(int length) {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random rnd = Random();
  return String.fromCharCodes(Iterable.generate(
      length, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));
}

void updateRemaining(
    TextEditingController priceController,
    TextEditingController paidController,
    TextEditingController remainingController,
    ) {
  final price = int.tryParse(priceController.text) ?? 0;
  final paid = int.tryParse(paidController.text) ?? 0;
  remainingController.text = (price - paid).toString();
}


Future<void> showAddRecordDialog(BuildContext context) async {
  // Controllers with default values
  final licenseController = TextEditingController(text: generateRandomLicense(12));
  final validController = TextEditingController(text: "21/03/2026");
  final usedController = TextEditingController(text: "false");
  final expiredController = TextEditingController(text: "false");
  final userNameController = TextEditingController(text: "");
  final emailController = TextEditingController(text: "");
  final phoneController = TextEditingController(text: "0");
  final priceController = TextEditingController(text: "0");
  final paidController = TextEditingController(text: "0");
  final remainingController = TextEditingController(text: "0");
  final proController = TextEditingController(text: "false");

  String usedValue = "false";
  String expiredValue = "false";
  String proValue = "false";
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Add New Record'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: licenseController, decoration: const InputDecoration(labelText: 'License')),
              DropdownButtonFormField<String>(
                value: proValue,
                decoration: const InputDecoration(labelText: 'Pro'),
                items: const [
                  DropdownMenuItem(value: "true", child: Text("true")),
                  DropdownMenuItem(value: "false", child: Text("false")),
                ],
                onChanged: (value) {
                  if (value != null) proValue = value;
                },
              ),
              // Date picker field
              TextField(
                controller: validController,
                decoration: const InputDecoration(labelText: 'Valid Until'),
                readOnly: true,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2023), // adjust as needed
                    lastDate: DateTime(2030),
                  );
                  if (pickedDate != null) {
                    validController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                  }
                },
              ),

              DropdownButtonFormField<String>(
                value: usedValue,
                decoration: const InputDecoration(labelText: 'Used (true/false)'),
                items: const [
                  DropdownMenuItem(value: "true", child: Text("true")),
                  DropdownMenuItem(value: "false", child: Text("false")),
                ],
                onChanged: (value) {
                  if (value != null) usedValue = value;
                },
              ),
              DropdownButtonFormField<String>(
                value: expiredValue,
                decoration: const InputDecoration(labelText: 'Expired'),
                items: const [
                  DropdownMenuItem(value: "true", child: Text("true")),
                  DropdownMenuItem(value: "false", child: Text("false")),
                ],
                onChanged: (value) {
                  if (value != null) expiredValue = value;
                },
              ),
              TextField(controller: userNameController, decoration: const InputDecoration(labelText: 'User Name')),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))], // only digits
              ),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
                onChanged: (_) {
                  updateRemaining(priceController, paidController, remainingController);
                },
              ),

              TextField(
                controller: paidController,
                decoration: const InputDecoration(labelText: 'Paid'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
                onChanged: (_) {
                  updateRemaining(priceController, paidController, remainingController);
                },
              ),

              TextField(
                controller: remainingController,
                decoration: const InputDecoration(labelText: 'Remaining'),
                readOnly: true, // user cannot type here
              ),


            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              addNewRecordToFirebase(
                licenseController.text,
                validController.text,
                usedValue.toLowerCase() == 'true',
                expiredValue.toLowerCase() == 'true',
                userNameController.text,
                emailController.text,
                phoneController.text,
                priceController.text,
                paidController.text,
                remainingController.text,
                proValue.toLowerCase() == 'true',

              );
              Navigator.of(context).pop();
            },
            child: const Text('Add'),
          ),
        ],
      );
    },
  );
}


void addNewRecordToFirebase(
    String license,
    String validUntil,
    bool used,
    bool expired,
    String userName,
    String email,
    String phone,
    String price,
    String paid,
    String remaining,
    bool pro
    ) {
  // Make "licenses" the parent node and license the key
  final databaseRef = FirebaseDatabase.instance.ref(license);

  databaseRef.set({
    "valid_until": validUntil,
    "is_license_used": used,
    "is_expired": expired,
    "user_name": userName,
    "email": email,
    "phone": phone,
    "price": price,
    "paid": paid,
    "remaining": remaining,
    "pro": pro
  }).then((_) {
    print("Record added successfully under $license!");
  }).catchError((error) {
    print("Failed to add record: $error");
  });
}

