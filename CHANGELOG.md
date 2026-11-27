# Changelog

## 0.2.1 — 2026-11-27
- **Latency compensated:** the oversampled drive delays the main voice by 22.75 samples. The sub engine and the envelope/velocity gain are now delayed by 23 samples to match, so the whole voice stays aligned, and the device reports 23 samples (about 0.5 ms at 48 kHz) to Live for delay compensation.
- **Tests:** 108 DSP reference-model checks (new T-LAT: main path lag measured at every sample rate; sub and gain delays checked sample for sample). Audio previews re-rendered.

## 0.2.0 — 2026-11-27 (Stage B)
- **New panel:** sound-system hardware faceplate with a big FIRE button and large PITCH, SWEEP, RATE and DEPTH knobs. Rasta colours are now accents only (badge stripe, LEDs, sends).
- **Two pages:** PERFORM holds the hands-on controls, ENGINE holds the engine and modulation detail. The trigger station and sends are always visible.
- **Oversampled drive:** 2x oversampling (47-tap half-band FIR) plus first-order antiderivative anti-aliasing. Worst-case aliasing is 14 dB lower.
- **Bar-locked sync:** with SYNC on and Live's transport playing, Auto Sweep, Random and Rhythmic follow the song position (plugphasor~ + plugsync~), sample-accurate.
- **Loudness-matched presets:** all 10 sit at -16 LUFS (K-weighted). Scientist Rising Siren gets its grittier drive back.
- **Held-note fallback:** releasing the sounding note glides back to the most recent held key without retriggering.
- **Output:** DC blocker after the output limiter.
- **Tests:** 104 DSP reference-model checks, 8 MIDI wiring checks, a loudness report and a mock-up renderer for both pages.

## 0.1.0 — 2026-11-14 (Stage A prototype)
- gen~ DSP core with four engines:
  - A: classic morphing oscillator
  - B: noise with a pitch-tracking band-pass
  - C: dual detuned oscillator
  - D: saturated sub
- Bounded feedback loop, resonant filter (LP, BP or HP), soft and hard drive, output protection.
- Modulation:
  - 6 modes (Manual, Auto Sweep, One-Shot, Random, Rhythmic, Drone)
  - 8 LFO shapes, 3 rate memories
  - host-tempo sync, wobble, UP/DOWN slide
- Hardware-style triggering: FIRE (momentary), ON/OFF latch, FLAM, RETRIG. MIDI mono last-note, KEY tracking and velocity.
- Track send control for Send A, B and C (dub delay, Fisher spring reverb, external FX) via live.remote~.
- 10 factory presets. Rasta red, gold and green panel.
- Offline reference-model test suite: 93 checks at 44.1, 48, 88.2 and 96 kHz.
- Loads and plays in Live 12 (user report).
