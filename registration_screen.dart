import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../utils/app_strings.dart';
import '../services/vaccine_scheduler.dart';
import 'dashboard_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _nameController = TextEditingController();
  DateTime? _selectedDate;
  String _lang = 'en';
  String? _nameError;
  String? _dateError;

  void _toggleLanguage() {
    setState(() {
      _lang = _lang == 'en' ? 'mr' : 'en';
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2018),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateError = null;
      });
    }
  }

  Future<void> _goNext() async {
    setState(() {
      _nameError = _nameController.text.trim().isEmpty
          ? AppStrings.text('name_required', _lang)
          : null;
      _dateError = _selectedDate == null
          ? AppStrings.text('date_required', _lang)
          : null;
    });

    if (_nameError != null || _dateError != null) return;

    // Schedule vaccine notifications in background
    scheduleVaccineNotifications(dob: _selectedDate!, lang: _lang);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardScreen(
          childName: _nameController.text.trim(),
          dob: _selectedDate!,
          lang: _lang,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.text('registration', _lang)),
        actions: [
          TextButton.icon(
            onPressed: _toggleLanguage,
            icon: const Icon(Icons.language, color: Colors.white),
            label: Text(
              _lang == 'en' ? 'मराठी' : 'English',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            // Child illustration icon
            const Icon(Icons.child_care, size: 80, color: Colors.green),
            const SizedBox(height: 32),
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: AppStrings.text('child_name', _lang),
                hintText: AppStrings.text('child_name_hint', _lang),
                prefixIcon: const Icon(Icons.person),
                errorText: _nameError,
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) {
                if (_nameError != null) setState(() => _nameError = null);
              },
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today),
              label: Text(AppStrings.text('select_birthdate', _lang)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            if (_dateError != null)
              Padding(
                padding: const EdgeInsets.only(top: 8, left: 12),
                child: Text(
                  _dateError!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                _selectedDate == null
                    ? AppStrings.text('no_date', _lang)
                    : DateFormat('dd MMM yyyy').format(_selectedDate!),
                style: TextStyle(
                  fontSize: 16,
                  color: _selectedDate == null ? Colors.grey : Colors.green[800],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _goNext,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: Text(AppStrings.text('continue_btn', _lang)),
            ),
          ],
        ),
      ),
    );
  }
}
