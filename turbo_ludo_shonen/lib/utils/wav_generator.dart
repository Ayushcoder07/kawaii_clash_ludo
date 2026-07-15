import 'dart:math' as math;
import 'dart:typed_data';

class FreqStep {
  final double freq;
  final double duration;
  FreqStep(this.freq, this.duration);
}

Uint8List generateWav({
  required double duration,
  required String waveType,
  required double initialFreq,
  double? targetFreq,
  required double initialVolume,
  double? targetVolume,
  List<FreqStep>? steps,
}) {
  const int sampleRate = 22050;
  final int totalSamples = (sampleRate * duration).round();
  final dataBytes = Uint8List(totalSamples);

  double phase = 0.0;
  for (int i = 0; i < totalSamples; i++) {
    final double t = i / sampleRate;
    final double progress = t / duration;

    // Calculate frequency at this point
    double freq = initialFreq;
    if (steps != null && steps.isNotEmpty) {
      double accumulatedTime = 0.0;
      for (final step in steps) {
        if (t >= accumulatedTime && t <= accumulatedTime + step.duration) {
          freq = step.freq;
          break;
        }
        accumulatedTime += step.duration;
      }
    } else if (targetFreq != null) {
      // Linear frequency sweep
      freq = initialFreq + (targetFreq - initialFreq) * progress;
    }

    // Calculate volume envelope (exponential decay or linear)
    double volume = initialVolume;
    if (targetVolume != null) {
      volume = initialVolume + (targetVolume - initialVolume) * progress;
    } else {
      // Exponential decay
      volume = initialVolume * math.exp(-6.0 * progress);
    }

    // Calculate wave value between -1.0 and 1.0
    double value = 0.0;
    phase += 2.0 * math.pi * freq / sampleRate;
    if (phase > 2.0 * math.pi) {
      phase -= 2.0 * math.pi;
    }

    if (waveType == 'sine') {
      value = math.sin(phase);
    } else if (waveType == 'triangle') {
      value = (phase < math.pi)
          ? (-1.0 + 2.0 * (phase / math.pi))
          : (3.0 - 2.0 * (phase / math.pi));
    } else if (waveType == 'sawtooth') {
      value = -1.0 + 2.0 * (phase / (2.0 * math.pi));
    } else if (waveType == 'square') {
      value = (phase < math.pi) ? 1.0 : -1.0;
    }

    // Map to 8-bit unsigned PCM (0 to 255, 128 is center/silent)
    final int sample = (128 + value * volume * 127).round().clamp(0, 255);
    dataBytes[i] = sample;
  }

  // Create WAV file container (44-byte header + data)
  final int fileLength = 44 + totalSamples;
  final wavBytes = ByteData(fileLength);

  // RIFF header
  wavBytes.setUint8(0, 0x52); // R
  wavBytes.setUint8(1, 0x49); // I
  wavBytes.setUint8(2, 0x46); // F
  wavBytes.setUint8(3, 0x46); // F
  
  wavBytes.setUint32(4, fileLength - 8, Endian.little);

  wavBytes.setUint8(8, 0x57);  // W
  wavBytes.setUint8(9, 0x41);  // A
  wavBytes.setUint8(10, 0x56); // V
  wavBytes.setUint8(11, 0x45); // E

  // fmt chunk
  wavBytes.setUint8(12, 0x66); // f
  wavBytes.setUint8(13, 0x6D); // m
  wavBytes.setUint8(14, 0x74); // t
  wavBytes.setUint8(15, 0x20); // ' '
  
  wavBytes.setUint32(16, 16, Endian.little); // Chunk size
  wavBytes.setUint16(20, 1, Endian.little);  // Format = 1 (PCM)
  wavBytes.setUint16(22, 1, Endian.little);  // Channels = 1 (Mono)
  wavBytes.setUint32(24, sampleRate, Endian.little); // Sample rate
  wavBytes.setUint32(28, sampleRate, Endian.little); // Byte rate (SampleRate * 1 * 1)
  wavBytes.setUint16(32, 1, Endian.little);  // Block align
  wavBytes.setUint16(34, 8, Endian.little);  // Bits per sample = 8

  // data chunk
  wavBytes.setUint8(36, 0x64); // d
  wavBytes.setUint8(37, 0x61); // a
  wavBytes.setUint8(38, 0x74); // t
  wavBytes.setUint8(39, 0x61); // a
  
  wavBytes.setUint32(40, totalSamples, Endian.little);

  // Copy raw audio samples
  final Uint8List result = wavBytes.buffer.asUint8List();
  result.setRange(44, fileLength, dataBytes);

  return result;
}
