# Echolivity Dub Siren — v0.1.0 (Stage A prototype)

A Max for Live **instrument** for Ableton Live 12. It plays dub siren calls, sweeps, alarms, noise risers and drones. It is meant to be played live, not loaded as a preset sound effect.

> **Status: loads and plays in Ableton Live 12 (user report, 2026-11-14). Full QA not yet run.**
> The DSP algorithm has been verified offline (see *Validation status*). The full in-Live QA checklist (`QA_CHECKLIST.md`) has not been run yet.

---

## Installation

**Route 1 — load the device.** Drag `Echolivity Dub Siren.amxd` onto a MIDI track in Live 12. It is an instrument, so it replaces any instrument on the track.

**Route 2 — if Live refuses the .amxd.**
1. In Live, drag *Max Instrument* (Core Library) onto a MIDI track and click its **Edit** button.
2. In Max, open `Echolivity Dub Siren.maxpat` (File ▸ Open). Unlock it and press Cmd/Ctrl-A, then Cmd/Ctrl-C.
3. Switch to the empty device's editor window. Delete its default objects, paste, and press Cmd/Ctrl-S to save inside Live.
4. In the device's patcher, check that *Open in Presentation* is on.

**Return setup for the sends.** Create three return tracks:

| Return | Put on it |
|---|---|
| A | your dub delay (Echolivity delay) |
| B | Echolivity Fisher Spring Reverb |
| C | any other FX (phaser, filter, tape…) |

The **DLY>A / SPRG>B / FX>C** dials then drive *this track's own* Send A/B/C knobs.

---

## Panel

**Trigger block (left, red)**

| Control | Action |
|---|---|
| **FIRE** | Momentary. Sounds while held. If MIDI-mapped to a pad, it follows press/release. |
| **ON/OFF** | Latch. Sound stays on until pressed again. |
| **FLAM** | Two quick hits: on 0–55 ms, then on 85–260 ms. |
| **RETRIG** | Restarts the sweep or LFO without stopping the sound. |
| **UP / OFF / DN** | Slide direction. UP: pitch spins up into the note and falls on release. DN: the opposite. The amount is set by the **SLIDE** dial. |
| **MODE** | Manual · Auto Sweep · One-Shot · Random · Rhythmic · Drone |
| **PRESET** | 10 factory starting points. Selecting one never touches ON, KEY, VEL or the sends. |
| **OCT** | Octave −1 / 0 / +1 / +2 |

**Main performance row**

| Control | Range | Notes |
|---|---|---|
| PITCH | 30–4000 Hz | Base frequency |
| SWEEP | −100…+100 % | Direction and amount. Positive rises above PITCH, negative falls below. |
| RATE | 0.05–20 Hz | Modulation speed |
| DEPTH | 0–48 st | Sweep range in semitones, so it sounds the same width at any pitch |
| WOBBLE | 0–100 % | Analogue-style pitch drift and flutter |
| WAVE | 0–3 | Continuous morph: sine → triangle → saw → pulse (no switching clicks) |
| MIX | 0–100 % | Tone engines (A+C) ↔ noise engine (B), equal-power |
| FILTER / RESO | 40 Hz–18 kHz / 0–100 % | Main resonant filter: LP, BP or HP (set by the F MODE switch) |
| DRIVE | 0–100 % | Soft saturation. **HARD** switches to hard clipping. |
| FEEDBK | 0–100 % | Bounded regeneration loop around the filter. Delay time set by **FB TIME** (1–60 ms). |
| LEVEL | −70…+6 dB | Output level |

**Engine row**

- **A CLASSIC** — level, pulse width.
- **B NOISE** — level, white↔pink (PINK), Q and balance of a band-pass that **tracks the siren pitch**, so the noise sweeps with it.
- **C DUAL** — level, detune (cents), interval (±24 st), second oscillator's waveform, balance. Oscillator 1 uses WAVE.
- **D SUB** — level, saturation, octave −1/−2/−3. The sub joins after the drive so the low end stays clean.
- **MOD**
  - SHAPE: Sine, Triangle, Ramp Up, Ramp Down, Square, Spin-Up, Bounce, S&H
  - SYNC + DIV: 1/32 to 4 bars
  - RTRG: restart the LFO on each trigger in Auto mode
  - SLIDE amount, ATK (time to about 95 %), REL (time to −60 dB)
  - **RATE 1/2/3** memories, chosen with **KNOB | R1 | R2 | R3**, like the three rate pots on a hardware siren
- **FILT** — TRACK: how far the cutoff follows the siren's pitch movement.
- **MIDI** — KEY: MIDI note sets pitch, relative to C3 (MIDI note 60). VEL: velocity → level amount.

**Modes**

| Mode | Behaviour |
|---|---|
| Manual | No automatic movement. SWEEP × DEPTH acts as a manual pitch bend. Map SWEEP to a knob or wheel to play it. |
| Auto Sweep | LFO runs at RATE. Restarts on each trigger if RTRG is on, otherwise free-running. |
| One-Shot | Plays one LFO cycle per trigger, then holds. Ramp Up with +SWEEP rises; Ramp Up with −SWEEP falls. |
| Random | Glides to a new random pitch each cycle. |
| Rhythmic | Sound is chopped in time with the LFO, and each chop restarts the sweep. Use with SYNC. |
| Drone | Always sounding. Triggers are ignored; switch mode to stop. |

**MIDI**

- Monophonic, last note wins.
- A note-off releases only if it matches the sounding note.
- Every control is a Live parameter: automatable, MIDI/Key-mappable, saved with the set.

---

## Validation status

| Area | Implemented | Offline-verified (reference model) | Tested in Live | Musically validated | Independently verified |
|---|---|---|---|---|---|
| Engines A, B, C, D | ✅ | ✅ pitch accuracy, levels, no NaN/DC | ⬜ | ⬜ | ⬜ |
| Pitch / sweep / LFO shapes / wobble / modes | ✅ | ✅ | ⬜ | ⬜ | ⬜ |
| Envelope, release to silence (no stuck voice) | ✅ | ✅ all modes | ⬜ | ⬜ | ⬜ |
| Bounded feedback | ✅ | ✅ injection ≤ 0.97 proven and measured | ⬜ | ⬜ | ⬜ |
| Output protection (≤ −0.3 dBFS) | ✅ | ✅ worst case, 36 combinations | ⬜ | ⬜ | ⬜ |
| Parameter smoothing / automation storm | ✅ | ✅ 20 s of random jumps | ⬜ | ⬜ | ⬜ |
| Tempo sync arithmetic | ✅ | ✅ 3 tempos | ⬜ | ⬜ | ⬜ |
| 44.1 / 48 / 88.2 / 96 kHz | ✅ | ✅ | ⬜ | — | ⬜ |
| Device loads and plays in Live 12 | ✅ | — | ✅ user report, 2026-11-14 (version, OS and sample rate not recorded) | ⬜ | ⬜ |
| MIDI note logic, FIRE/FLAM/RETRIG, ubutton momentary | ✅ | ⬜ (Max-side) | ⬜ | ⬜ | ⬜ |
| Track sends via live.remote~ | ✅ | ⬜ | ⬜ | ⬜ | ⬜ |
| Tempo via live.observer | ✅ | ⬜ | ⬜ | — | ⬜ |
| Factory presets | ✅ | ✅ rendered, spectrogram-checked | ⬜ | ⬜ | ⬜ |
| Preset/state persistence, multi-instance | ✅ by design | ⬜ | ⬜ | — | ⬜ |
| CPU | — | ⬜ (JS model only) | ⬜ | — | ⬜ |

**What "offline-verified" means.** `sim/genexpr_sim.js` translates the exact GenExpr source inside the device into JavaScript and runs it sample by sample. It tests the **algorithm**. It does not test the gen~ compiler, Max or Live. Full results: `validation/reference_model_test_report.txt` (93 checks, all passing).

---

## Known limitations (v0.1.0)

1. **Only a basic load-and-play check in Live so far** (user report). Behaviour of individual controls, sends, presets, persistence and CPU in Live is still unverified. The .amxd is generated by a script rather than saved by Live; Route 2 above is the fallback if a Live version rejects it.
2. **No oversampling.** Heavy DRIVE/HARD at high pitch aliases. You can see it in the spectrogram of an early Scientist preset, which is why its drive was lowered. 2× oversampling of the drive stage is the planned Stage C fix.
3. **Tempo sync sets the rate, not the phase.** Sweeps run at the host-tempo division but aren't aligned to the bar line. Retrigger on the beat (MIDI notes) for locked phrasing.
4. **Mono, last-note priority.** Releasing the sounding note while an older note is still held does not fall back to the older note.
5. **The sends take over the track's Send A/B/C.** While the device is loaded, those Live knobs are locked to the device dials, and the track needs at least 3 return tracks for all three to work.
6. **Momentary FIRE with the mouse uses `ubutton` press/release.** If a MIDI-mapped FIRE is held and the mouse clicks FIRE, the mouse release ends it.
7. Preset loudness is not yet matched: RMS ranges from about −9 dBFS (sub) to about −21 dBFS (Scientist/drone).
8. Rate memories R1–R3 are not smoothed. Switching between them changes the LFO speed instantly, which changes speed but doesn't click.
9. **Rasta colour scheme:** red, gold and green on black. Main-row dials cycle red/gold/green, each engine section has its own colour, and the sends are red/gold/green for A/B/C. The colours are set as fixed values on each Live object, so they don't follow Live's theme. A few colour attribute names (for example `activefgdialcolor`) are from memory. If Max doesn't recognise one it ignores it and logs a console message; the device still works. The mock-up in `validation/panel_layout_mockup.png` is drawn by a script, not a screenshot from Live.

## Benchmark notes

The Kontakt *Si-007* panel and egnouf's *M4L Dub Siren 2.2* (CC BY-NC-SA) were used only as **behaviour references**. No artwork or patch content from either is included. Hardware-style behaviours covered:
- ON/OFF
- UP/DOWN slide
- three rate memories
- Manual/Auto with sine or square
- octave switch
- FIRE / FLAM
- pulse gate (Rhythmic mode)
- MIDI note follow (KEY)

Differences from egnouf 2.2:
- Pitch modulation is in semitones, not Hz, so depth sounds the same at any pitch.
- All parameters are smoothed.
- Waveform morphs instead of hard-switching.
- Note-off releases only the matching note.
- Rhythmic gating is calculated per sample.
- Adds a filter, noise engine, dual oscillator, sub, bounded feedback and the track sends.

## Files

```
Echolivity Dub Siren.amxd     device (instrument)
Echolivity Dub Siren.maxpat   same patch as plain Max JSON (fallback install)
source/dub_siren.genexpr      the DSP core, as embedded in the device's gen~ codebox
source/make_device.py         generator for the .amxd/.maxpat (UI, routing, presets)
source/presets.json           factory presets
source/sim/                   reference-model simulator + test suite (node run_tests.js ...)
validation/                   test report, preset spectrograms, panel mock-up
audio_previews/               48 kHz renders of each preset from the reference model (dry)
QA_CHECKLIST.md               the in-Live test plan for QA and the Dub Organiser
```

Rebuild:
```
python3 source/make_device.py source/dub_siren.genexpr source/presets.json .
node source/sim/run_tests.js source/dub_siren.genexpr source/presets.json validation
```
