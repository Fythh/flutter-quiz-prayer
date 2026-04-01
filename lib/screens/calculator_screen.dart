import 'package:flutter/material.dart';
import '../theme.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // 1. Siapin "pengontrol" buat baca apa yang lo ketik
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  
  double? _bmiResult;
  String _status = "";

  // 2. Fungsi buat ngitung BMI
  void _calculateBMI() {
    final double? height = double.tryParse(_heightController.text);
    final double? weight = double.tryParse(_weightController.text);

    if (height != null && weight != null && height > 0) {
      setState(() {
        // Rumus BMI: berat / (tinggi dalam meter pangkat 2)
        _bmiResult = weight / ((height / 100) * (height / 100));
        
        // Nentuin statusnya
        if (_bmiResult! < 18.5) {
          _status = "Underweight";
        } else if (_bmiResult! < 25) {
          _status = "Normal Range";
        } else if (_bmiResult! < 30) {
          _status = "Overweight";
        } else {
          _status = "Obese";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Health\nAtelier.", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, height: 1.1)),
          const SizedBox(height: 12),
          const Text("Refine your physical equilibrium through architectural precision.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),

          // INPUT TINGGI
          _buildInputCard("DIMENSIONS", "Height (cm)", _heightController, Icons.straighten),
          const SizedBox(height: 16),
          
          // INPUT BERAT
          _buildInputCard("MASS", "Weight (kg)", _weightController, Icons.monitor_weight_outlined),
          const SizedBox(height: 24),

          // TOMBOL (Sekarang udah nyambung ke fungsi hitung)
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryTeal, 
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: _calculateBMI, // <-- INI YANG BIKIN JALAN
            icon: const Icon(Icons.calculate_outlined, color: Colors.white),
            label: const Text("Calculate Result", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),

          // HASIL (Muncul kalau sudah dihitung)
          if (_bmiResult != null) ...[
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white, 
                borderRadius: BorderRadius.circular(16), 
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("CURRENT INDEX", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primaryTeal)),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(_bmiResult!.toStringAsFixed(1), style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
                      const Padding(padding: EdgeInsets.only(bottom: 12, left: 4), child: Text("kg/m²", style: TextStyle(color: Colors.grey))),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: AppTheme.primaryTeal, size: 20),
                        const SizedBox(width: 12),
                        Text("STATUS: $_status", style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ],
      ),
    );
  }

  // Widget buat inputan (TextField)
  Widget _buildInputCard(String label, String sub, TextEditingController controller, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.bgLight, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.primaryTeal)),
              Icon(icon, size: 16, color: AppTheme.primaryTeal),
            ],
          ),
          const SizedBox(height: 4),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: sub,
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}