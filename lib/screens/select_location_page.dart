import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

class SelectLocationPage extends StatefulWidget {
  const SelectLocationPage({super.key});

  @override
  State<SelectLocationPage> createState() => _SelectLocationPageState();
}

class _SelectLocationPageState extends State<SelectLocationPage> {
  LatLng selectedLocation = LatLng(32.8445, 13.1370);
  final MapController mapController = MapController();

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  Future<void> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print("GPS OFF");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final current = LatLng(
      position.latitude,
      position.longitude,
    );

    setState(() {
      selectedLocation = current;
    });

    mapController.move(current, 15);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // التعديل 1: تغيير لون النص والأيقونات في الـ AppBar للأعلى إلى البرتقالي
      appBar: AppBar(
        backgroundColor: Colors.white, // خلفية بيضاء لكي يبرز اللون البرتقالي
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.deepOrange), // لون سهم العودة
        title: const Text(
          "Select Location",
          style: TextStyle(
            color: Colors.deepOrange, // لون النص برتقالي
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialCenter: LatLng(32.8445, 13.1370),
              initialZoom: 15,
              onTap: (tapPosition, point) {
                setState(() {
                  selectedLocation = point;
                });
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://a.tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.food_delivry_app',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: selectedLocation,
                    width: 60,
                    height: 60,
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.deepOrange, // غيرت الماركر أيضاً ليتناسق مع اللون البرتقالي
                      size: 50,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // التعديل 2: تحسين شكل ولون زر التأكيد (البطمة)
          Positioned(
            bottom: 30, // زيادة الارتفاع قليلاً لشكل أجمل
            left: 40,
            right: 40,
            child: SizedBox(
              height: 55, // تحديد طول مناسب للزر
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange, // لون البطمة برتقالي غامق وجذاب
                  foregroundColor: Colors.white, // لون النص داخل البطمة (أبيض)
                  elevation: 4, // ضل خفيف يعطي عمق للزر
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25), // حواف دائرية عصرية
                  ),
                ),
                onPressed: () {
                  Navigator.pop(
                    context,
                    selectedLocation,
                  );
                },
                child: const Text(
                  "Confirm Location",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}