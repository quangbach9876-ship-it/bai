import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsScreen extends StatefulWidget {
  const SharedPrefsScreen({super.key});

  @override
  State<SharedPrefsScreen> createState() => _SharedPrefsScreenState();
}

class _SharedPrefsScreenState extends State<SharedPrefsScreen> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();

  String _displayText = 'No data';

  static const _keyName = 'username';
  static const _keyAge = 'age';
  static const _keyEmail = 'email';
  static const _keyTimestamp = 'last_saved';

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final name = _nameController.text.trim();
    final age = _ageController.text.trim();
    final email = _emailController.text.trim();

    if (name.isEmpty) {
      setState(() {
        _displayText = 'Please enter a name before saving.';
      });
      return;
    }

    await prefs.setString(_keyName, name);
    if (age.isNotEmpty) {
      await prefs.setInt(_keyAge, int.tryParse(age) ?? 0);
    }
    if (email.isNotEmpty) {
      await prefs.setString(_keyEmail, email);
    }
    await prefs.setString(_keyTimestamp, DateTime.now().toIso8601String());

    setState(() {
      _displayText = 'Data saved successfully.';
    });
  }

  Future<void> _showData() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_keyName);
    if (name == null) {
      setState(() {
        _displayText = 'No data saved yet.';
      });
      return;
    }

    final age = prefs.getInt(_keyAge);
    final email = prefs.getString(_keyEmail);
    final timestamp = prefs.getString(_keyTimestamp);

    setState(() {
      _displayText = '''
Name: $name
Age: ${age ?? 'N/A'}
Email: ${email ?? 'N/A'}
Last saved: ${timestamp ?? 'Unknown'}
''';
    });
  }

  Future<void> _clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyName);
    await prefs.remove(_keyAge);
    await prefs.remove(_keyEmail);
    await prefs.remove(_keyTimestamp);

    setState(() {
      _displayText = 'Data cleared.';
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Preferences'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _ageController,
              decoration: const InputDecoration(
                labelText: 'Age (optional)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email (optional)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveData,
                    child: const Text('Save Name'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _showData,
                    child: const Text('Show Name'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _clearData,
                child: const Text('Clear'),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _displayText,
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
