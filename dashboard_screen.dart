import 'package:flutter/material.dart';
import '../utils/app_strings.dart';
import 'milestone_screen.dart';
import 'vaccine_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String childName;
  final DateTime dob;
  final String lang;

  const DashboardScreen({
    super.key,
    required this.childName,
    required this.dob,
    required this.lang,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late String _lang;

  @override
  void initState() {
    super.initState();
    _lang = widget.lang;
  }

  void _toggleLanguage() => setState(() {
        _lang = _lang == 'en' ? 'mr' : 'en';
      });

  int get _ageMonths {
    final now = DateTime.now();
    return (now.year - widget.dob.year) * 12 + now.month - widget.dob.month;
  }

  @override
  Widget build(BuildContext context) {
    final ageMonths = _ageMonths;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.text('dashboard', _lang)),
        automaticallyImplyLeading: false,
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
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome card
            Card(
              color: Colors.green[50],
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.child_care, size: 60, color: Colors.green),
                    const SizedBox(height: 12),
                    Text(
                      widget.childName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${AppStrings.text('age_months', _lang)}: $ageMonths ${AppStrings.text('months', _lang)}',
                      style: const TextStyle(fontSize: 18, color: Colors.green),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Development Check Button
            _DashboardButton(
              icon: Icons.checklist_rtl,
              label: AppStrings.text('dev_check', _lang),
              color: Colors.orange,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MilestoneScreen(
                    ageMonths: ageMonths,
                    lang: _lang,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Vaccine Schedule Button
            _DashboardButton(
              icon: Icons.vaccines,
              label: AppStrings.text('vaccine_schedule', _lang),
              color: Colors.blue,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => VaccineScreen(
                    dob: widget.dob,
                    lang: _lang,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _DashboardButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32),
          const SizedBox(width: 16),
          Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
