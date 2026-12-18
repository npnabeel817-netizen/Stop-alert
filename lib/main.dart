import 'package:flutter/material.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(const StopAlertApp());

class StopAlertApp extends StatelessWidget {
  const StopAlertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stop Alert',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stop Alert')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CallPage()),
          ),
          child: const Text('Test call'),
        ),
      ),
    );
  }
}

class CallPage extends StatefulWidget {
  const CallPage({super.key});

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  final FlutterTts _tts = FlutterTts();
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    FlutterRingtonePlayer().play(
      android: AndroidSounds.ringtone,
      ios: IosSounds.glass,
      looping: true,
      volume: 1.0,
    );
  }

  Future<void> _answer() async {
    await FlutterRingtonePlayer().stop();
    setState(() => _answered = true);
    await _tts.setLanguage('ml-IN');
    await _tts.speak('അടുത്തത് നിങ്ങളുടെ സ്റ്റോപ്പാണ്. ഇറങ്ങാൻ തയ്യാറാകൂ.');
  }

  Future<void> _end() async {
    await FlutterRingtonePlayer().stop();
    await _tts.stop();
    if (mounted) Navigator.pop(context);
  }

  @override
  void dispose() {
    FlutterRingtonePlayer().stop();
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                const Icon(Icons.directions_bus, color: Colors.white, size: 80),
                const SizedBox(height: 16),
                const Text('Stop Alert',
                    style: TextStyle(color: Colors.white, fontSize: 32)),
                const SizedBox(height: 8),
                Text(_answered ? 'Connected' : 'Incoming call...',
                    style: const TextStyle(color: Colors.white70, fontSize: 18)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton.large(
                  heroTag: 'end',
                  backgroundColor: Colors.red,
                  onPressed: _end,
                  child: const Icon(Icons.call_end, color: Colors.white),
                ),
                if (!_answered)
                  FloatingActionButton.large(
                    heroTag: 'answer',
                    backgroundColor: Colors.green,
                    onPressed: _answer,
                    child: const Icon(Icons.call, color: Colors.white),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
