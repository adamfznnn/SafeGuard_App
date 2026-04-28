import 'dart:async';
import 'package:sensors_plus/sensors_plus.dart';

class SensorService {
  // Langganan stream sensor agar bisa dihentikan saat tidak dipakai
  StreamSubscription<UserAccelerometerEvent>? _accelSubscription;
  StreamSubscription<GyroscopeEvent>? _gyroSubscription;

  // Callback fungsi yang akan dijalankan saat guncangan terdeteksi
  Function? onEmergencyDetected;

  // Variabel untuk menyimpan data sensor terakhir (untuk kebutuhan UI)
  double lastX = 0, lastY = 0, lastZ = 0;

  void startListening({required Function onEmergency}) {
    onEmergencyDetected = onEmergency;

    // 1. Menggunakan Sensor Accelerometer (Kriteria Sensor 1)
    // UserAccelerometer mengecualikan gaya gravitasi, jadi lebih akurat untuk deteksi guncangan
    _accelSubscription = userAccelerometerEvents.listen((
      UserAccelerometerEvent event,
    ) {
      lastX = event.x;
      lastY = event.y;
      lastZ = event.z;

      // Ambang batas (Threshold) guncangan. Nilai 25-30 biasanya berarti guncangan keras/jatuh.
      if (event.x.abs() > 30 || event.y.abs() > 30 || event.z.abs() > 30) {
        onEmergencyDetected!();
      }
    });

    // 2. Menggunakan Sensor Gyroscope (Kriteria Sensor 2)
    // Mendeteksi rotasi atau perputaran perangkat
    _gyroSubscription = gyroscopeEvents.listen((GyroscopeEvent event) {
      // Jika rotasi sangat cepat (misal HP terlempar/berputar saat jatuh)
      if (event.y.abs() > 10) {
        onEmergencyDetected!();
      }
    });
  }

  void stopListening() {
    _accelSubscription?.cancel();
    _gyroSubscription?.cancel();
  }
}
