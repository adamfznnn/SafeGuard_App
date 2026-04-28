import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart'; // LBS
import 'package:sensors_plus/sensors_plus.dart'; // Sensor
import 'dart:async';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // LBS: Koordinat awal (Contoh: UPN Veteran Yogyakarta)
  static const LatLng _center = LatLng(-7.7735, 110.4147);
  late GoogleMapController mapController;

  // Sensor: Accelerometer
  double _accelX = 0, _accelY = 0, _accelZ = 0;
  StreamSubscription? _accelSubscription;

  // Search & Notification Dummy
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    // Mengaktifkan Sensor Accelerometer (Kriteria Minimal 2 Sensor)
    _accelSubscription = userAccelerometerEvents.listen((
      UserAccelerometerEvent event,
    ) {
      setState(() {
        _accelX = event.x;
        _accelY = event.y;
        _accelZ = event.z;
      });

      // Deteksi Guncangan Keras (Kriteria Integrasi Konsep)
      if (event.x.abs() > 25 || event.y.abs() > 25) {
        _showEmergencyAlert("Guncangan Hebat Terdeteksi!");
      }
    });
  }

  void _showEmergencyAlert(String message) {
    // Kriteria: Notifikasi
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _accelSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SafeGuard Dashboard"),
        backgroundColor: Colors.red,
        actions: [
          IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Fasilitas Pencarian (Kriteria)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari titik aman atau RS terdekat...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (val) => _searchQuery = val,
            ),
          ),

          // LBS: Tampilan Peta (Kriteria LBS)
          Container(
            height: 250,
            margin: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _center,
                zoom: 15.0,
              ),
              onMapCreated: (controller) => mapController = controller,
              markers: {
                Marker(
                  markerId: MarkerId("upn"),
                  position: _center,
                  infoWindow: InfoWindow(title: "Titik Aman Terdekat"),
                ),
              },
            ),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.all(12),
              children: [
                // Info Sensor (Kriteria Sensor)
                Card(
                  color: Colors.grey[100],
                  child: ListTile(
                    leading: Icon(Icons.sensors, color: Colors.blue),
                    title: Text("Status Sensor Accelerometer"),
                    subtitle: Text(
                      "X: ${_accelX.toStringAsFixed(2)} Y: ${_accelY.toStringAsFixed(2)}",
                    ),
                  ),
                ),

                // AI Assistant Integration (Kriteria LLM)
                GestureDetector(
                  onTap: () {
                    // Di sini panggil fungsi Gemini API
                    _showEmergencyAlert("Menghubungkan ke Gemini AI...");
                  },
                  child: Card(
                    color: Colors.red[50],
                    child: ListTile(
                      leading: Icon(Icons.psychology, color: Colors.red),
                      title: Text("Tanya SafeBot (AI Assistant)"),
                      subtitle: Text("Konsultasi keamanan real-time."),
                      trailing: Icon(Icons.arrow_forward_ios),
                    ),
                  ),
                ),

                // Fasilitas Pemilihan (Kriteria)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    "Opsi Bantuan Darurat:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                _buildEmergencyOption(Icons.local_police, "Kantor Polisi"),
                _buildEmergencyOption(Icons.local_hospital, "Rumah Sakit"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyOption(IconData icon, String label) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.red,
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(label),
      trailing: ElevatedButton(onPressed: () {}, child: Text("Pilih")),
    );
  }
}
