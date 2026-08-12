import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:fl_chart/fl_chart.dart';

class FertilizerCalculatorScreen extends StatefulWidget {
  @override
  _FertilizerCalculatorScreenState createState() => _FertilizerCalculatorScreenState();
}

class _FertilizerCalculatorScreenState extends State<FertilizerCalculatorScreen> {
  List<dynamic> crops = [];
  String? selectedCrop;
  Map<String, dynamic>? selectedCropData;

  @override
  void initState() {
    super.initState();
    loadCropData();
  }

  Future<void> loadCropData() async {
    String jsonString = await rootBundle.loadString('assets/crops.json');
    setState(() {
      crops = json.decode(jsonString);
    });
  }

  List<PieChartSectionData> getPieChartSections() {
    if (selectedCropData == null) return [];

    double n = selectedCropData!['N'].toDouble();
    double p = selectedCropData!['P'].toDouble();
    double k = selectedCropData!['K'].toDouble();

    double total = n + p + k; // Calculate total for percentage
    double nPercentage = (n / total) * 100;
    double pPercentage = (p / total) * 100;
    double kPercentage = (k / total) * 100;

    return [
      PieChartSectionData(
        color: Colors.blue,
        value: n,
        title: '${nPercentage.toStringAsFixed(1)}%',
        radius: 50,
        titleStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      PieChartSectionData(
        color: Colors.red,
        value: p,
        title: '${pPercentage.toStringAsFixed(1)}%',
        radius: 50,
        titleStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      PieChartSectionData(
        color: Colors.green,
        value: k,
        title: '${kPercentage.toStringAsFixed(1)}%',
        radius: 50,
        titleStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    ];
  }

  void calculateFertilizer() {
    if (selectedCropData == null) return;

    double n = selectedCropData!['N'].toDouble();
    double p = selectedCropData!['P'].toDouble();
    double k = selectedCropData!['K'].toDouble();

    double urea = (n / 0.46);
    double dap = (p / 0.46);
    double mop = (k / 0.60);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text('Fertilizer Requirement', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('For 1 Hectare of **$selectedCrop**, you need:', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text('🌱 Urea: ${urea.toStringAsFixed(2)} kg\n'
                '🌱 DAP: ${dap.toStringAsFixed(2)} kg\n'
                '🌱 MOP: ${mop.toStringAsFixed(2)} kg',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green[800])),
            const SizedBox(height: 10),
            Text('💡 Ensure proper application for best growth!', style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Fertilizer Calculator', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green[700]!, Colors.green[400]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Crop:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 10),

            // Crop Dropdown
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
              ),
              child: DropdownButtonFormField<String>(
                value: selectedCrop,
                hint: Text('Choose Crop', style: TextStyle(fontSize: 16)),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    selectedCrop = value;
                    selectedCropData = crops.firstWhere((crop) => crop['name'] == value);
                  });
                },
                items: crops.map<DropdownMenuItem<String>>((crop) {
                  return DropdownMenuItem<String>(
                    value: crop['name'],
                    child: Text(crop['name'], style: TextStyle(fontSize: 16)),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Pie Chart for NPK values
            if (selectedCropData != null) ...[
              Text('NPK Composition:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 10),
              Container(
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
                ),
                padding: EdgeInsets.all(16),
                child: PieChart(
                  PieChartData(
                    sections: getPieChartSections(),
                    centerSpaceRadius: 40,
                    sectionsSpace: 2,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Calculate Button
              Center(
                child: ElevatedButton.icon(
                  onPressed: calculateFertilizer,
                  icon: Icon(Icons.calculate, color: Colors.white),
                  label: Text('Calculate Fertilizer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
