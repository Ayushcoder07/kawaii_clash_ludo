import 'dart:typed_data';
import 'package:audioplayers/audioplayers.dart';
import 'wav_generator.dart';

final AudioPlayer _player = AudioPlayer();

// Cache synthesized sounds to avoid generating them on every play
final Map<String, Uint8List> _soundCache = {};

Uint8List _getSoundBytes(String type) {
  if (_soundCache.containsKey(type)) {
    return _soundCache[type]!;
  }

  Uint8List bytes;
  if (type == 'click') {
    bytes = generateWav(
      duration: 0.05,
      waveType: 'sine',
      initialFreq: 600.0,
      initialVolume: 0.1,
    );
  } else if (type == 'roll') {
    bytes = generateWav(
      duration: 0.2,
      waveType: 'triangle',
      initialFreq: 150.0,
      targetFreq: 300.0,
      initialVolume: 0.15,
    );
  } else if (type == 'move') {
    bytes = generateWav(
      duration: 0.15,
      waveType: 'sine',
      initialFreq: 440.0,
      initialVolume: 0.1,
      steps: [
        FreqStep(440.0, 0.05),
        FreqStep(554.37, 0.1),
      ],
    );
  } else if (type == 'capture') {
    bytes = generateWav(
      duration: 0.3,
      waveType: 'sawtooth',
      initialFreq: 300.0,
      targetFreq: 80.0,
      initialVolume: 0.2,
    );
  } else if (type == 'home') {
    bytes = generateWav(
      duration: 0.45,
      waveType: 'sine',
      initialFreq: 523.25,
      initialVolume: 0.15,
      steps: [
        FreqStep(523.25, 0.1),
        FreqStep(659.25, 0.1),
        FreqStep(783.99, 0.1),
        FreqStep(1046.50, 0.15),
      ],
    );
  } else if (type == 'victory') {
    bytes = generateWav(
      duration: 0.6,
      waveType: 'sine',
      initialFreq: 523.25,
      initialVolume: 0.2,
      steps: [
        FreqStep(523.25, 0.1),
        FreqStep(659.25, 0.1),
        FreqStep(783.99, 0.1),
        FreqStep(1046.50, 0.3),
      ],
    );
  } else {
    bytes = Uint8List(0);
  }

  _soundCache[type] = bytes;
  return bytes;
}

void playSound(String type) {
  try {
    final bytes = _getSoundBytes(type);
    if (bytes.isNotEmpty) {
      _player.play(BytesSource(bytes));
    }
  } catch (e) {
    // Avoid crashing on sound errors
  }
}

