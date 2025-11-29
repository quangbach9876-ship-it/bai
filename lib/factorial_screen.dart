import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class FactorialIsolateScreen extends StatefulWidget {
  const FactorialIsolateScreen({super.key});

  @override
  State<FactorialIsolateScreen> createState() => _FactorialIsolateScreenState();
}

class _FactorialIsolateScreenState extends State<FactorialIsolateScreen> {
  bool _isCalculating = false;
  String _resultText = 'Press the button to calculate factorial.';
  final _controller = TextEditingController(text: '30000');

  Future<void> _startCalculation() async {
    final n = int.tryParse(_controller.text.trim());
    if (n == null || n <= 0) {
      setState(() {
        _resultText = 'Please enter a valid positive integer.';
      });
      return;
    }

    setState(() {
      _isCalculating = true;
      _resultText = 'Calculating factorial of $n...';
    });

    try {
      // Sử dụng compute (background isolate)
      final int digits = await compute(_factorialDigits, n);
      setState(() {
        _resultText =
        'Factorial of $n has approximately $digits digits.\n(Using log-based approximation for performance.)';
      });
    } catch (e) {
      setState(() {
        _resultText = 'Error: $e';
      });
    } finally {
      setState(() {
        _isCalculating = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Hàm chạy ở isolate: trả về số chữ số của n!
  // Dùng công thức: digits(n!) ≈ floor( sum(log10(i)) ) + 1
  static int _factorialDigits(int n) {
    if (n <= 1) return 1;
    double sum = 0;
    for (int i = 2; i <= n; i++) {
      sum += log(i) / ln10;
    }
    return sum.floor() + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Factorial Isolate'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter n (e.g. 30000)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isCalculating ? null : _startCalculation,
              child: const Text('Calculate Factorial'),
            ),
            const SizedBox(height: 16),
            if (_isCalculating) const LinearProgressIndicator(),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _resultText,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
