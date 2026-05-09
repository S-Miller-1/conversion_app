import 'package:flutter/material.dart';

void main() {
  runApp(const ConversionApp());
}

// Root widget for the Flutter application.
class ConversionApp extends StatelessWidget {
  const ConversionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Metric and Imperial Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ConversionHomePage(),
    );
  }
}

// Main page of the conversion app.
class ConversionHomePage extends StatefulWidget {
  const ConversionHomePage({super.key});

  @override
  State<ConversionHomePage> createState() => _ConversionHomePageState();
}

class _ConversionHomePageState extends State<ConversionHomePage> {
  final TextEditingController _valueController = TextEditingController();

  String _selectedCategory = 'Distance';
  String _fromUnit = 'Miles';
  String _toUnit = 'Kilometers';
  String _result = 'Result will appear here';

  final Map<String, List<String>> _conversionUnits = {
    'Distance': ['Miles', 'Kilometers', 'Feet', 'Meters'],
    'Weight': ['Pounds', 'Kilograms', 'Ounces', 'Grams'],
    'Temperature': ['Fahrenheit', 'Celsius'],
  };

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  // Updates the selected measurement category.
  void _updateCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _fromUnit = _conversionUnits[category]!.first;
      _toUnit = _conversionUnits[category]![1];
      _result = 'Result will appear here';
    });
  }

  // Converts the entered value using the selected units.
  void _convertValue() {
    final double? inputValue = double.tryParse(_valueController.text);

    if (inputValue == null) {
      setState(() {
        _result = 'Please enter a valid number.';
      });
      return;
    }

    final double convertedValue = _calculateConversion(
      inputValue,
      _fromUnit,
      _toUnit,
    );

    setState(() {
      _result =
          '${inputValue.toStringAsFixed(2)} $_fromUnit = ${convertedValue.toStringAsFixed(2)} $_toUnit';
    });
  }

  // Determines which conversion method should be used.
  double _calculateConversion(double value, String fromUnit, String toUnit) {
    if (fromUnit == toUnit) {
      return value;
    }

    if (_selectedCategory == 'Distance') {
      return _convertDistance(value, fromUnit, toUnit);
    } else if (_selectedCategory == 'Weight') {
      return _convertWeight(value, fromUnit, toUnit);
    } else if (_selectedCategory == 'Temperature') {
      return _convertTemperature(value, fromUnit, toUnit);
    }

    return value;
  }

  // Converts distance values by first converting everything to meters.
  double _convertDistance(double value, String fromUnit, String toUnit) {
    final Map<String, double> toMeters = {
      'Miles': 1609.34,
      'Kilometers': 1000.0,
      'Feet': 0.3048,
      'Meters': 1.0,
    };

    final double valueInMeters = value * toMeters[fromUnit]!;
    return valueInMeters / toMeters[toUnit]!;
  }

  // Converts weight values by first converting everything to grams.
  double _convertWeight(double value, String fromUnit, String toUnit) {
    final Map<String, double> toGrams = {
      'Pounds': 453.592,
      'Kilograms': 1000.0,
      'Ounces': 28.3495,
      'Grams': 1.0,
    };

    final double valueInGrams = value * toGrams[fromUnit]!;
    return valueInGrams / toGrams[toUnit]!;
  }

  // Converts temperature values between Fahrenheit and Celsius.
  double _convertTemperature(double value, String fromUnit, String toUnit) {
    if (fromUnit == 'Fahrenheit' && toUnit == 'Celsius') {
      return (value - 32) * 5 / 9;
    }

    if (fromUnit == 'Celsius' && toUnit == 'Fahrenheit') {
      return (value * 9 / 5) + 32;
    }

    return value;
  }

  @override
  Widget build(BuildContext context) {
    final List<String> currentUnits = _conversionUnits[_selectedCategory]!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Metric / Imperial Converter'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.swap_horiz,
                  size: 70,
                  color: Colors.blue,
                ),

                const SizedBox(height: 10),

                const Text(
                  'Unit Conversion App',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Convert between metric and imperial measurements.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: _valueController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Enter value',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.numbers),
                  ),
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Measurement Type',
                    border: OutlineInputBorder(),
                  ),
                  items: _conversionUnits.keys.map((String category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      _updateCategory(newValue);
                    }
                  },
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  value: _fromUnit,
                  decoration: const InputDecoration(
                    labelText: 'From',
                    border: OutlineInputBorder(),
                  ),
                  items: currentUnits.map((String unit) {
                    return DropdownMenuItem<String>(
                      value: unit,
                      child: Text(unit),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _fromUnit = newValue;
                      });
                    }
                  },
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  value: _toUnit,
                  decoration: const InputDecoration(
                    labelText: 'To',
                    border: OutlineInputBorder(),
                  ),
                  items: currentUnits.map((String unit) {
                    return DropdownMenuItem<String>(
                      value: unit,
                      child: Text(unit),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _toUnit = newValue;
                      });
                    }
                  },
                ),

                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: _convertValue,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Convert',
                    style: TextStyle(fontSize: 18),
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _result,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}