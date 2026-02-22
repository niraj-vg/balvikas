import 'package:flutter/material.dart';
import '../models/milestone.dart';
import '../services/voice_service.dart';
import '../utils/app_strings.dart';

enum _Answer { none, yes, no }

class MilestoneScreen extends StatefulWidget {
  final int ageMonths;
  final String lang;

  const MilestoneScreen({
    super.key,
    required this.ageMonths,
    required this.lang,
  });

  @override
  State<MilestoneScreen> createState() => _MilestoneScreenState();
}

class _MilestoneScreenState extends State<MilestoneScreen> {
  late Milestone? _milestone;
  late List<_Answer> _answers;
  String _spokenText = '';
  bool _isListening = false;
  int _activeListeningIndex = -1;

  @override
  void initState() {
    super.initState();
    _milestone = getMilestoneForAge(widget.ageMonths);
    _answers = List.filled(_milestone?.questions.length ?? 0, _Answer.none);
    VoiceService.initTTS(widget.lang);
  }

  @override
  void dispose() {
    VoiceService.stopSpeaking();
    VoiceService.stopListening();
    super.dispose();
  }

  void _speak(String text) {
    VoiceService.speak(text);
  }

  Future<void> _startListening(int index) async {
    final available = await VoiceService.initSpeech();
    if (!available) return;

    setState(() {
      _isListening = true;
      _activeListeningIndex = index;
      _spokenText = '';
    });

    VoiceService.listen(
      lang: widget.lang,
      onResult: (text) {
        setState(() {
          _spokenText = text;
          _isListening = false;
          _activeListeningIndex = -1;
        });

        final lower = text.toLowerCase();
        if (lower.contains('हो') ||
            lower.contains('yes') ||
            lower.contains('ha')) {
          setState(() => _answers[index] = _Answer.yes);
        } else if (lower.contains('नाही') ||
            lower.contains('no') ||
            lower.contains('nahi')) {
          setState(() => _answers[index] = _Answer.no);
        }

        VoiceService.stopListening();
      },
    );
  }

  void _stopListening() {
    VoiceService.stopListening();
    setState(() {
      _isListening = false;
      _activeListeningIndex = -1;
    });
  }

  void _submitResult() {
    final noCount = _answers.where((a) => a == _Answer.no).length;
    final unanswered = _answers.where((a) => a == _Answer.none).length;

    // Warn if unanswered questions exist
    if (unanswered > 0) {
      _showUnansweredWarning(unanswered);
      return;
    }

    String status;
    Color color;
    if (noCount >= 2) {
      status = AppStrings.text('consult_pediatrician', widget.lang);
      color = Colors.red[100]!;
    } else if (noCount == 1) {
      status = AppStrings.text('consult_anganwadi', widget.lang);
      color = Colors.yellow[100]!;
    } else {
      status = AppStrings.text('normal', widget.lang);
      color = Colors.green[100]!;
    }

    VoiceService.speak(status);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: color,
        title: Text(AppStrings.text('result', widget.lang)),
        content: Text(status, style: const TextStyle(fontSize: 18)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppStrings.text('ok', widget.lang)),
          ),
        ],
      ),
    );
  }

  void _showUnansweredWarning(int count) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Incomplete'),
        content: Text('$count question(s) not answered. Please answer all questions.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_milestone == null) {
      return Scaffold(
        appBar: AppBar(title: Text(AppStrings.text('dev_check', widget.lang))),
        body: const Center(child: Text('No milestone data available.')),
      );
    }

    final questions = _milestone!.questions;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.text('dev_check', widget.lang)),
      ),
      body: Column(
        children: [
          // Age group banner
          Container(
            width: double.infinity,
            color: Colors.orange[50],
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Text(
              '${AppStrings.text('age_range', widget.lang)}: ${_milestone!.minMonth}–${_milestone!.maxMonth} ${AppStrings.text('months', widget.lang)}',
              style: const TextStyle(fontSize: 14, color: Colors.deepOrange),
              textAlign: TextAlign.center,
            ),
          ),
          // Voice spoken text feedback
          if (_spokenText.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                '${AppStrings.text('you_said', widget.lang)}$_spokenText',
                style: const TextStyle(color: Colors.blueGrey, fontStyle: FontStyle.italic),
              ),
            ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: questions.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final q = questions[index];
                final answer = _answers[index];
                final isActive = _activeListeningIndex == index;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.lang == 'mr' ? q.mr : q.en,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                          ),
                        ),
                        // Speak button
                        IconButton(
                          icon: const Icon(Icons.volume_up, color: Colors.green),
                          tooltip: 'Read aloud',
                          onPressed: () => _speak(widget.lang == 'mr' ? q.mr : q.en),
                        ),
                        // Mic button
                        IconButton(
                          icon: Icon(
                            isActive ? Icons.mic : Icons.mic_none,
                            color: isActive ? Colors.red : Colors.grey,
                          ),
                          tooltip: 'Answer by voice',
                          onPressed: () {
                            if (isActive) {
                              _stopListening();
                            } else {
                              _startListening(index);
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _AnswerButton(
                          label: AppStrings.text('yes', widget.lang),
                          selected: answer == _Answer.yes,
                          color: Colors.green,
                          onTap: () => setState(() => _answers[index] = _Answer.yes),
                        ),
                        const SizedBox(width: 12),
                        _AnswerButton(
                          label: AppStrings.text('no', widget.lang),
                          selected: answer == _Answer.no,
                          color: Colors.red,
                          onTap: () => setState(() => _answers[index] = _Answer.no),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitResult,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: Text(AppStrings.text('submit', widget.lang)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerButton extends StatelessWidget {
  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _AnswerButton({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: selected ? color : Colors.transparent,
        foregroundColor: selected ? Colors.white : color,
        side: BorderSide(color: color, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      ),
      child: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
    );
  }
}
