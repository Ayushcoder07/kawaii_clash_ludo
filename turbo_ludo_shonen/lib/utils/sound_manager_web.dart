import 'dart:js' as js;

void playSound(String type) {
  try {
    final ctxConstructor = js.context['AudioContext'] ?? js.context['webkitAudioContext'];
    if (ctxConstructor == null) return;

    final ctx = js.JsObject(ctxConstructor);
    final osc = ctx.callMethod('createOscillator');
    final gain = ctx.callMethod('createGain');

    osc.callMethod('connect', [gain]);
    gain.callMethod('connect', [ctx['destination']]);

    final now = ctx['currentTime'];

    if (type == 'click') {
      osc['type'] = 'sine';
      osc['frequency'].callMethod('setValueAtTime', [600, now]);
      gain['gain'].callMethod('setValueAtTime', [0.1, now]);
      gain['gain'].callMethod('exponentialRampToValueAtTime', [0.01, now + 0.05]);
      osc.callMethod('start', [now]);
      osc.callMethod('stop', [now + 0.05]);
    } else if (type == 'roll') {
      osc['type'] = 'triangle';
      osc['frequency'].callMethod('setValueAtTime', [150, now]);
      osc['frequency'].callMethod('linearRampToValueAtTime', [300, now + 0.2]);
      gain['gain'].callMethod('setValueAtTime', [0.15, now]);
      gain['gain'].callMethod('exponentialRampToValueAtTime', [0.01, now + 0.2]);
      osc.callMethod('start', [now]);
      osc.callMethod('stop', [now + 0.2]);
    } else if (type == 'move') {
      osc['type'] = 'sine';
      osc['frequency'].callMethod('setValueAtTime', [440, now]);
      osc['frequency'].callMethod('setValueAtTime', [554.37, now + 0.05]);
      gain['gain'].callMethod('setValueAtTime', [0.1, now]);
      gain['gain'].callMethod('exponentialRampToValueAtTime', [0.01, now + 0.1]);
      osc.callMethod('start', [now]);
      osc.callMethod('stop', [now + 0.15]);
    } else if (type == 'capture') {
      osc['type'] = 'sawtooth';
      osc['frequency'].callMethod('setValueAtTime', [300, now]);
      osc['frequency'].callMethod('linearRampToValueAtTime', [80, now + 0.3]);
      gain['gain'].callMethod('setValueAtTime', [0.2, now]);
      gain['gain'].callMethod('exponentialRampToValueAtTime', [0.01, now + 0.3]);
      osc.callMethod('start', [now]);
      osc.callMethod('stop', [now + 0.35]);
    } else if (type == 'home') {
      osc['type'] = 'sine';
      osc['frequency'].callMethod('setValueAtTime', [523.25, now]); // C5
      osc['frequency'].callMethod('setValueAtTime', [659.25, now + 0.1]); // E5
      osc['frequency'].callMethod('setValueAtTime', [783.99, now + 0.2]); // G5
      osc['frequency'].callMethod('setValueAtTime', [1046.50, now + 0.3]); // C6
      gain['gain'].callMethod('setValueAtTime', [0.15, now]);
      gain['gain'].callMethod('exponentialRampToValueAtTime', [0.01, now + 0.4]);
      osc.callMethod('start', [now]);
      osc.callMethod('stop', [now + 0.45]);
    } else if (type == 'victory') {
      osc['type'] = 'sine';
      osc['frequency'].callMethod('setValueAtTime', [523.25, now]);
      osc['frequency'].callMethod('setValueAtTime', [659.25, now + 0.1]);
      osc['frequency'].callMethod('setValueAtTime', [783.99, now + 0.2]);
      osc['frequency'].callMethod('setValueAtTime', [1046.50, now + 0.3]);
      gain['gain'].callMethod('setValueAtTime', [0.2, now]);
      gain['gain'].callMethod('exponentialRampToValueAtTime', [0.01, now + 0.6]);
      osc.callMethod('start', [now]);
      osc.callMethod('stop', [now + 0.6]);
    }
  } catch (e) {
    // Audio Context failed to initialize (e.g. user gesture requirement)
  }
}
