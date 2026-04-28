import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:async';

class ConversionPage extends StatefulWidget {
  @override
  _ConversionPageState createState() => _ConversionPageState();
}

class _ConversionPageState extends State<ConversionPage> {
  // Logic Konversi Waktu
  late Timer _timer;
  DateTime _now = DateTime.now();

  // Logic Konversi Mata Uang
  final TextEditingController _amountController = TextEditingController();
  double _result = 0;
  String _selectedCurrency = 'USD';

  // Data Kurs Statis (Sesuai kriteria integrasi konsep, bisa dikembangkan ke API)
  final Map<String, double> _rates = {
    'USD': 15800.0, // 1 USD ke IDR
    'SGD': 11700.0, // 1 SGD ke IDR
    'EUR': 17100.0, // 1 EUR ke IDR
  };

  @override
  void initState() {
    super.initState();
    // Update waktu setiap detik
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _amountController.dispose();
    super.dispose();
  }

  String _formatTime(DateTime time, int offset) {
    // Offset dalam jam dari UTC
    return DateFormat(
      'HH:mm:ss',
    ).format(time.toUtc().add(Duration(hours: offset)));
  }

  void _convertCurrency() {
    double amount = double.tryParse(_amountController.text) ?? 0;
    setState(() {
      _result = amount * (_rates[_selectedCurrency] ?? 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Travel & Safety Tools"),
        backgroundColor: Colors.redAccent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- SECTION 1: KONVERSI WAKTU ---
            _buildSectionTitle("World Safety Time (UTC Sync)"),
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _timeRow("WIB (Jakarta)", _formatTime(_now, 7)),
                    _timeRow("WITA (Bali)", _formatTime(_now, 8)),
                    _timeRow("WIT (Papua)", _formatTime(_now, 9)),
                    _timeRow("London (BST/GMT)", _formatTime(_now, 1)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),

            // --- SECTION 2: KONVERSI MATA UANG ---
            _buildSectionTitle("Emergency Fund Converter"),
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Masukkan Nominal",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.money),
                      ),
                      onChanged: (value) => _convertCurrency(),
                    ),
                    SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedCurrency,
                      items: _rates.keys.map((String code) {
                        return DropdownMenuItem(value: code, child: Text(code));
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCurrency = value!;
                          _convertCurrency();
                        });
                      },
                      decoration: InputDecoration(labelText: "Pilih Mata Uang"),
                    ),
                    Divider(height: 32),
                    Text(
                      "Hasil ke IDR:",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    Text(
                      "Rp ${NumberFormat('#,###.00').format(_result)}",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _timeRow(String label, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 16)),
          Text(
            time,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Courier', // Gaya jam digital
              color: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }
}
