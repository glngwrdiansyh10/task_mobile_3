import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator BMI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.blue[50],
      ),
      home: const KalkulatorScreen(),
    );
  }
}

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();
  String _gender = 'Laki-laki';

  double? _hasil;
  String? _keterangan;

  void hitungBMI() {
    final double weight = double.tryParse(_berat.text) ?? 0;
    final double height = double.tryParse(_tinggi.text) ?? 0;

    setState(() {
      if (weight > 0 && height > 0) {
        final double heightInM = height / 100;
        final double bmi = weight / (heightInM * heightInM);
        _hasil = bmi;

        // Pemisahan hasil berdasarkan gender
        if (_gender == 'Laki-laki') {
          if (bmi < 18.5) {
            _keterangan = 'Kekurangan Berat Badan';
          } else if (bmi < 25) {
            _keterangan = 'Normal (Ideal)';
          } else if (bmi < 30) {
            _keterangan = 'Kelebihan Berat Badan';
          } else {
            _keterangan = 'Obesitas';
          }
        } else {
          if (bmi < 17.5) {
            _keterangan = 'Kekurangan Berat Badan';
          } else if (bmi < 24) {
            _keterangan = 'Normal (Ideal)';
          } else if (bmi < 29) {
            _keterangan = 'Kelebihan Berat Badan';
          } else {
            _keterangan = 'Obesitas';
          }
        }
      } else {
        _hasil = null;
        _keterangan = 'Masukkan data yang valid';
      }
    });
  }

  void resetData() {
    setState(() {
      _berat.clear();
      _tinggi.clear();
      _hasil = null;
      _keterangan = null;
      _gender = 'Laki-laki';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator BMI'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Icon(Icons.fitness_center, size: 80, color: Colors.blueAccent),
              const SizedBox(height: 10),
              const Text(
                'Hitung Indeks Massa Tubuh (BMI)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _gender,
                decoration: const InputDecoration(
                  labelText: 'Jenis Kelamin',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                items: ['Laki-laki', 'Perempuan']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _gender = value!;
                  });
                },
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _berat,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  icon: Icon(Icons.monitor_weight),
                  labelText: 'Berat Badan (kg)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _tinggi,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  icon: Icon(Icons.height),
                  labelText: 'Tinggi Badan (cm)',
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: hitungBMI,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent),
                    child: const Text('Hitung'),
                  ),
                  ElevatedButton(
                    onPressed: resetData,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent),
                    child: const Text('Reset'),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              if (_hasil != null)
                Card(
                  elevation: 5,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          'Hasil BMI Anda:',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _hasil!.toStringAsFixed(2),
                          style: const TextStyle(
                            fontSize: 30,
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _keterangan ?? '',
                          style: const TextStyle(
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
