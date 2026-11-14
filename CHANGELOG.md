# Changelog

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
