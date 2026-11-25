<div align="center">

# 🟥🟨🟩 ECHOLIVITY

# DUB SIREN

### A playable siren instrument for Ableton Live 12

**CALL IT. BEND IT. SEND IT INTO THE ECHO.**

![Ableton Live 12](https://img.shields.io/badge/Ableton-Live%2012-1f1f1f?style=for-the-badge&logo=abletonlive&logoColor=white)
![Max for Live](https://img.shields.io/badge/MAX-FOR%20LIVE-202020?style=for-the-badge)
![Stage A prototype](https://img.shields.io/badge/STAGE-A%20PROTOTYPE-c49b32?style=for-the-badge)

| 🟥 RED — TRIGGER | 🟨 GOLD — MODULATION | 🟩 GREEN — OUTPUT & SENDS |
|:---:|:---:|:---:|

*A roots-minded performance instrument for siren calls, pitch dives, noise alarms, rhythmic chops and deep drones.*

</div>

---

> **DEVELOPMENT BUILD · v0.1.0**
>
> The device has been reported to load and play in Ableton Live 12 (14 Nov 2026). The DSP reference model passes 93 offline checks. Full in-Live QA, musical validation and independent verification are still pending. See [Validation](#validation-status).

## THE INSTRUMENT

This is not a one-shot sound effect or a preset player. **Echolivity Dub Siren is a performance instrument**: trigger it from a MIDI keyboard or pad, ride the pitch and modulation, shape the tone, and route it into delays and spring reverbs.

- **Four sound engines** — classic oscillator, tracking noise, dual oscillator and sub
- **Six playing modes** — Manual, Auto Sweep, One-Shot, Random, Rhythmic and Drone
- **Performance controls** — FIRE, latch, FLAM, RETRIG, slide and octave
- **Tone shaping** — resonant filter, saturation, bounded feedback and wobble
- **Dub routing** — control this track's A/B/C sends from the device

## GET SOUNDING

### 1. Install

**Preferred:** drag `Echolivity Dub Siren.amxd` onto a MIDI track in Ableton Live 12. It is an instrument and replaces the instrument currently on that track. Keep the `siren_*.png` panel images in the same folder as the .amxd (Freeze in Max stores them inside the device).

**Fallback, if Live refuses the .amxd:**

1. Add **Max Instrument** (Core Library) to a MIDI track and click **Edit**.
2. In Max, open `Echolivity Dub Siren.maxpat` (File → Open).
3. Unlock the patcher, select all and copy.
4. Switch to the empty device's editor, delete its default objects, paste and save.
5. Confirm **Open in Presentation** is enabled in the device patcher.

### 2. Set up the echo chamber

Create three return tracks in Live:

| Return | Suggested effect |
|:--:|---|
| **A** | Echolivity dub delay |
| **B** | Echolivity Fisher Spring Reverb |
| **C** | Phaser, filter, tape or other FX |

The device's **DLY>A / SPRG>B / FX>C** controls drive this track's own Send A/B/C knobs. The track needs all three return tracks for the complete routing setup.

## PERFORMANCE PANEL

### Trigger station · 🟥

| Control | What it does |
|---|---|
| **FIRE** | Momentary trigger. Sound plays while held; MIDI-mapped pads follow press/release. |
| **ON/OFF** | Latching trigger. Press once to start, again to stop. |
| **FLAM** | Two quick hits: first at 0–55 ms, second at 85–260 ms. |
| **RETRIG** | Restarts the sweep or LFO without stopping the sound. |
| **UP / OFF / DN** | Sets slide direction. UP rises into the note and falls on release; DN does the opposite. Amount comes from SLIDE. |
| **MODE** | Manual · Auto Sweep · One-Shot · Random · Rhythmic · Drone |
| **PRESET** | 10 factory starting points. Preset changes leave ON, KEY, VEL and sends untouched. |
| **OCT** | −1 / 0 / +1 / +2 octaves. |

### Main controls · 🟨

| Control | Range | Character |
|---|---:|---|
| PITCH | 30–4000 Hz | Fundamental frequency |
| SWEEP | −100…+100% | Sweep direction and amount |
| RATE | 0.05–20 Hz | Modulation speed |
| DEPTH | 0–48 st | Pitch movement in semitones |
| WOBBLE | 0–100% | Analogue-style drift and flutter |
| WAVE | 0–3 | Continuous sine → triangle → saw → pulse morph |
| MIX | 0–100% | Equal-power blend: tone engines A+C ↔ noise engine B |
| FILTER | 40 Hz–18 kHz | Main resonant filter cutoff |
| RESO | 0–100% | Filter resonance |
| DRIVE | 0–100% | Soft saturation; HARD switches to hard clipping |
| FEEDBK | 0–100% | Bounded filter regeneration |
| FB TIME | 1–60 ms | Feedback delay time |
| LEVEL | −70…+6 dB | Output level |

Filter mode is selected with **F MODE**: low-pass, band-pass or high-pass.

### Sound engines · 🟩

| Engine | Controls and behaviour |
|---|---|
| **A · CLASSIC** | Main oscillator level and pulse width. |
| **B · NOISE** | Level, white/pink selection, Q and balance. Its band-pass tracks siren pitch, so the noise sweeps with the tone. |
| **C · DUAL** | Second oscillator with level, cents detune, ±24-semitone interval, waveform and balance. Oscillator 1 follows WAVE. |
| **D · SUB** | Sub level, saturation and octave −1/−2/−3. Added after the drive stage to keep the low end clean. |

### Modulation & control

- **SHAPE:** Sine, Triangle, Ramp Up, Ramp Down, Square, Spin-Up, Bounce and S&H.
- **SYNC + DIV:** host-tempo divisions from 1/32 to 4 bars.
- **RTRG:** restart the LFO on each trigger in Auto mode.
- **SLIDE:** pitch-slide amount.
- **ATK / REL:** attack to approximately 95%; release to −60 dB.
- **RATE 1 / 2 / 3:** three speed memories, selected with KNOB / R1 / R2 / R3, like the rate pots on a hardware siren.
- **FILT TRACK:** how far filter cutoff follows siren pitch.
- **MIDI KEY:** incoming MIDI note controls pitch relative to C3 (MIDI note 60).
- **MIDI VEL:** velocity controls level amount.

## SIX WAYS TO PLAY

| Mode | Behaviour |
|---|---|
| **Manual** | No automatic movement. SWEEP × DEPTH becomes a manual pitch bend; map SWEEP to a knob or wheel. |
| **Auto Sweep** | LFO runs at RATE. It restarts on each trigger when RTRG is enabled; otherwise it free-runs. |
| **One-Shot** | One LFO cycle per trigger, then holds. Ramp Up with positive SWEEP rises; negative SWEEP falls. |
| **Random** | Glides to a new random pitch each cycle. |
| **Rhythmic** | LFO chops the sound and each chop restarts the sweep. Use SYNC for tempo-related patterns. |
| **Drone** | Always sounding. Triggers are ignored; change mode to stop. |

### MIDI behaviour

- Monophonic; last note wins.
- A note-off releases the voice only when it matches the currently sounding note.
- Every control is a Live parameter: automatable, MIDI/Key-mappable and saved with the Live set.

---

## VALIDATION STATUS

**Important distinction:** offline verification tests the DSP algorithm, not the complete Max for Live device inside Ableton.

| Area | Implemented | Offline reference model | Tested in Live | Musical / independent QA |
|---|:---:|:---:|:---:|:---:|
| Engines A/B/C/D | ✅ | ✅ | ⬜ | ⬜ |
| Pitch, sweep, LFO, wobble and modes | ✅ | ✅ | ⬜ | ⬜ |
| Envelope and release to silence | ✅ | ✅ | ⬜ | ⬜ |
| Bounded feedback | ✅ | ✅ | ⬜ | ⬜ |
| Output protection (≤ −0.3 dBFS) | ✅ | ✅ | ⬜ | ⬜ |
| Parameter smoothing / automation stress | ✅ | ✅ | ⬜ | ⬜ |
| Tempo-sync arithmetic | ✅ | ✅ | ⬜ | ⬜ |
| 44.1 / 48 / 88.2 / 96 kHz reference tests | ✅ | ✅ | ⬜ | ⬜ |
| Device loads and plays in Live 12 | ✅ | — | ✅* | ⬜ |
| MIDI, FIRE, FLAM, RETRIG and momentary button | ✅ | ⬜ | ⬜ | ⬜ |
| Track sends and tempo observation | ✅ | ⬜ | ⬜ | ⬜ |
| Presets rendered and spectrogram-checked | ✅ | ✅ | ⬜ | ⬜ |
| Preset/state persistence, multi-instance and CPU | — | ⬜ | ⬜ | ⬜ |

\\* Basic user-reported load-and-play check on 14 Nov 2026. Live version details, OS and sample rate were not recorded.

### What offline-verified means

`sim/genexpr_sim.js` translates the exact GenExpr source embedded in the device into JavaScript and runs it sample by sample. It tests the algorithm; it does **not** test the gen~ compiler, Max or Ableton Live.

The reference-model report records **93 passing checks**:

`validation/reference_model_test_report.txt`

## KNOWN LIMITATIONS

1. **Live QA is incomplete.** Individual controls, sends, presets, persistence and CPU have not yet been verified in Live. The .amxd is generated by a script rather than saved by Live; use the fallback installation route if a Live version rejects it.
2. **No oversampling.** Heavy DRIVE/HARD at high pitch aliases. A 2× oversampled drive stage is planned for Stage C.
3. **Tempo sync sets rate, not phase.** Sweeps follow the host-tempo division but are not aligned to the bar line. Retrigger on the beat for locked phrasing.
4. **Monophonic last-note priority.** Releasing the sounding note while an older note remains held does not return to that older note.
5. **Sends take over Send A/B/C.** While loaded, the device controls those Live send knobs. Three return tracks are required for all sends.
6. **FIRE mouse/MIDI interaction.** If MIDI-mapped FIRE is held and the mouse clicks FIRE, the mouse release ends the sound.
7. **Preset loudness is not matched.** Current RMS ranges from approximately −9 dBFS (sub) to −21 dBFS (Scientist/drone).
8. **Rate memories are not smoothed.** Switching R1–R3 changes LFO speed instantly, but does not click.
9. **UI colour attributes need host confirmation.** The red/gold/green palette is fixed per Live object and does not follow Live's theme. Some Max colour attribute names were selected from memory; unsupported names may be ignored and logged by Max. The panel mock-up is generated artwork, not a screenshot of the running device.

## DESIGN REFERENCES

The Kontakt Si-007 panel and egnouf's M4L Dub Siren 2.2 (CC BY-NC-SA) informed behaviour only. No artwork or patch content from either is included.

Hardware-inspired behaviours include ON/OFF, UP/DOWN slide, three rate memories, Manual/Auto, octave switching, FIRE/FLAM, rhythmic pulse gating and MIDI note follow.

Differences from the egnouf 2.2 behaviour reference:

- Pitch modulation is in semitones, so depth remains musically consistent across pitches.
- Parameters are smoothed.
- Waveform morphs continuously instead of hard-switching.
- Note-off releases only the matching note.
- Rhythmic gating is calculated per sample.
- Adds filter, noise, dual oscillator, sub, bounded feedback and track sends.

## REPOSITORY MAP

```text
Echolivity Dub Siren.amxd     Max for Live instrument
Echolivity Dub Siren.maxpat   Plain Max JSON fallback
source/dub_siren.genexpr      DSP core embedded in gen~
source/make_device.py         Device generator: UI, routing and presets
source/presets.json           Factory presets
source/sim/                   Reference-model simulator and tests
validation/                   Test report, preset spectrograms, panel mock-up
audio_previews/               Dry 48 kHz reference-model preset renders
QA_CHECKLIST.md               In-Live QA plan for QA and the Dub Organiser
```

### Rebuild

```bash
python3 source/make_device.py source/dub_siren.genexpr source/presets.json .
node source/sim/run_tests.js source/dub_siren.genexpr source/presets.json validation
```

---

<div align="center">

**ECHOLIVITY · DUB TOOLS FOR THE LIVE OPERATOR**

🟥 &nbsp; 🟨 &nbsp; 🟩

*Turn the siren into an instrument. Let the echo do the talking.*

</div>
