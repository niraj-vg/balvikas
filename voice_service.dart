import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceService {
  static final FlutterTts _tts = FlutterTts();
  static final SpeechToText _speech = SpeechToText();

  static Future<void> initTTS(String languageCode) async {
    await _tts.setLanguage(languageCode == 'mr' ? 'mr-IN' : 'en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setVolume(1.0);
  }

  static Future<void> speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  static Future<void> stopSpeaking() async {
    await _tts.stop();
  }

  static Future<bool> initSpeech() async {
    return await _speech.initialize();
  }

  static void listen({
    required String lang,
    required Function(String) onResult,
  }) async {
    final localeId = lang == 'mr' ? 'mr_IN' : 'en_US';
    await _speech.listen(
      onResult: (result) {
        if (result.finalResult) {
          onResult(result.recognizedWords);
        }
      },
      localeId: localeId,
    );
  }

  static void stopListening() {
    _speech.stop();
  }

  static bool get isListening => _speech.isListening;
}
