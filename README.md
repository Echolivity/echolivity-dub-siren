<div align="center">

<img src="assets/dub-siren-banner.svg" alt="Echolivity Dub Siren — playable siren instrument for Ableton Live 12" width="100%">

# Dub Siren

**A playable siren instrument for Ableton Live 12.**

Trigger the call. Shape the pitch. Push it into the echo.

[**Get started**](#get-sounding) · [Performance panel](#performance-panel) · [Sound engines](#sound-engines) · [Hear the presets](#hear-it) · [Validation](#validation-status)

![Ableton Live 12](https://img.shields.io/badge/Ableton-Live%2012-1f1f1f?style=flat-square&logo=abletonlive&logoColor=white)
![Max for Live](https://img.shields.io/badge/MAX-FOR%20LIVE-202020?style=flat-square)
![Stage B development](https://img.shields.io/badge/DEVELOPMENT-STAGE%20B-c49b32?style=flat-square)

</div>

> **Development build · v0.2.0 (Stage B)**
>
> **Owner-tested in Ableton Live 12 on 28 Nov 2026:** v0.2.1 loading, notes and retrigger, FIRE, both panel pages and page recall, all six modes (including synced Rhythmic), timing against a drum clip, the three sends, all 10 presets, MIDI mapping and CPU behave as intended. The DSP reference model passes 108 offline checks and MIDI note-stack wiring passes 8 event-level checks. The full QA checklist, musical validation and independent verification remain pending. See [Validation](#validation-status) for the distinction between device testing and offline checks.

## What it does

Dub Siren is a **performance instrument, not a one-shot sample or preset player**. Play it from a MIDI keyboard or pad, ride its pitch and modulation, shape the tone, then send it to your delays, spring reverbs and other effects.

<table>
<tr>
<td width="25%" align="center">

**4 sound engines**

Classic oscillator, tracking noise, dual oscillator and sub

</td>
<td width="25%" align="center">

**6 playing modes**

Manual, Auto Sweep, One-Shot, Random, Rhythmic and Drone

</td>
<td width="25%" align="center">

**Hands-on control**

FIRE, FLAM, RETRIG, latch, slide, octave and two-page panel

</td>
<td width="25%" align="center">

**Dub-ready routing**

Three track sends, tempo sync, filter, drive and bounded feedback

</td>
</tr>
</table>

### The signal path

![Dub Siren signal flow](assets/dub-siren-signal-flow.svg)

One monophonic voice is duplicated to both channels. The sub joins after the drive to keep the low end solid, and output protection keeps peaks at or below −0.3 dBFS.

---

## THE INSTRUMENT

This is not a one-shot sound effect or a preset player. **Echolivity Dub Siren is a performance instrument**: trigger it from a MIDI keyboard or pad, ride the pitch and modulation, shape the tone, and route it into delays and spring reverbs.

- **Four sound engines** — classic oscillator, tracking noise, dual oscillator and sub
- **Six playing modes** — Manual, Auto Sweep, One-Shot, Random, Rhythmic and Drone
- **Performance controls** — FIRE, latch, FLAM, RETRIG, slide and octave
- **Tone shaping** — resonant filter, oversampled saturation, bounded feedback and wobble
- **Dub routing** — control this track's A/B/C sends from the device
- **Locks to the groove** — synced sweeps and rhythmic chops follow Live's bar line

### Signal flow

![Dub Siren signal flow](assets/dub-siren-signal-flow.svg)

One monophonic voice, duplicated to both channels. The sub joins after the drive so the low end stays solid, and the output protection keeps peaks at or below −0.3 dBFS.

## GET SOUNDING

### 1. Install

**Preferred:** drag `Echolivity Dub Siren.amxd` onto a MIDI track in Ableton Live 12. It is an instrument and replaces the instrument currently on that track.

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

The device's **DELAY / SPRING / FX** send knobs drive this track's own Send A/B/C knobs. The track needs all three return tracks for the complete routing setup.

## PERFORMANCE PANEL

The faceplate has three blocks. The **trigger station** on the left and the **sends and badge** on the right are always visible. The centre switches between two pages with the **PERFORM / ENGINE** selector at top right:

- **PERFORM:** the hands-on controls. Big PITCH, SWEEP, RATE and DEPTH knobs, tone and output knobs, and the modulation switches.
- **ENGINE:** the detail controls. Engines A–D, envelope, rate memories, filter tracking, feedback time and MIDI.

The device remembers which page was open when you save the set.

<p align="center">
  <img src="validation/panel_perform.png" alt="PERFORM page mock-up" width="100%"><br>
  <sub><b>PERFORM</b> page</sub>
</p>
<p align="center">
  <img src="validation/panel_engine.png" alt="ENGINE page mock-up" width="100%"><br>
  <sub><b>ENGINE</b> page · both images are rendered from the patch's layout by <code>source/render_panel_mockup.py</code>, not screenshots from Live</sub>
</p>

### Trigger station · 🟥

| Control | What it does |
|---|---|
| **FIRE** | Momentary trigger. Sound plays while held; MIDI-mapped pads follow press/release. |
| **ON** | Latching trigger. Press once to start, again to stop. |
| **FLAM** | Two quick hits: first at 0–55 ms, second at 85–260 ms. |
| **RETRIG** | Restarts the sweep or LFO without stopping the sound. |
| **UP / OFF / DN** | Sets slide direction. UP rises into the note and falls on release; DN does the opposite. Amount comes from SLIDE. |
| **MODE** | Manual · Auto Sweep · One-Shot · Random · Rhythmic · Drone |
| **PRESET** | 10 factory starting points. Preset changes leave ON, KEY, VEL and sends untouched. |
| **OCT** | −1 / 0 / +1 / +2 octaves. |

### PERFORM page · 🟨

| Control | Range | Character |
|---|---:|---|
| PITCH | 30–4000 Hz | Fundamental frequency |
| SWEEP | −100…+100% | Sweep direction and amount |
| RATE | 0.05–20 Hz | Modulation speed |
| DEPTH | 0–48 st | Pitch movement in semitones |
| WOBBLE | 0–100% | Analogue-style drift and flutter |
| WAVE | 0–3 | Continuous sine → triangle → saw → pulse morph |
| NOISE MIX | 0–100% | Equal-power blend: tone engines A+C ↔ noise engine B |
| FILTER | 40 Hz–18 kHz | Main resonant filter cutoff |
| RESO | 0–100% | Filter resonance |
| DRIVE | 0–100% | Saturation, 2× oversampled with anti-aliasing. HARD (ENGINE page) switches to hard clipping |
| FEEDBK | 0–100% | Bounded filter regeneration |
| LEVEL | −70…+6 dB | Output level |

Also on this page: **SHAPE**, **SYNC**, **DIV**, the **KNOB / R1 / R2 / R3** rate selector and **RETRIG LFO**.

### ENGINE page · 🟩

Filter mode is selected with **F MODE** (LP, BP or HP), next to FILTER **TRACK**. **TIME** sets the feedback delay (1–60 ms), with the **HARD** clipping switch beside it.

### Sound engines

| Engine | Controls and behaviour |
|---|---|
| **A · CLASSIC** | Main oscillator level and pulse width. |
| **B · NOISE** | Level, white/pink selection, Q and balance. Its band-pass tracks siren pitch, so the noise sweeps with the tone. |
| **C · DUAL** | Second oscillator with level, cents detune, ±24-semitone interval, waveform and balance. Oscillator 1 follows WAVE. |
| **D · SUB** | Sub level, saturation and octave −1/−2/−3. Added after the drive stage to keep the low end clean. |

### Modulation & control

- **SHAPE:** Sine, Triangle, Ramp Up, Ramp Down, Square, Spin-Up, Bounce and S&H.
- **SYNC + DIV:** host-tempo divisions from 1/32 to 4 bars. While Live's transport plays, Auto Sweep, Random and Rhythmic lock their phase to the song position, so sweeps and chops land on the beat. With the transport stopped they free-run at the tempo rate.
- **RETRIG LFO:** restart the LFO on each trigger in Auto mode (ignored while bar-locked).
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
| **Rhythmic** | LFO chops the sound and each chop restarts the sweep. With SYNC on and the transport playing, chops sit exactly on the grid. |
| **Drone** | Always sounding. Triggers are ignored; change mode to stop. |

### MIDI behaviour

- Monophonic; last note wins, and each new note retriggers.
- **Held-note fallback:** release the sounding note while older keys are still down, and the siren glides back to the most recent held note without retriggering. It stops only when every key is up.
- Every control is a Live parameter: automatable, MIDI/Key-mappable and saved with the Live set.

## HEAR IT

The 10 factory presets, rendered dry at 48 kHz by the reference model (no delay or spring on the returns). Click a name, then use GitHub's **View raw** link to download or play it. These are offline renders of the DSP algorithm, not recordings from Live.

| # | Preset |
|:--:|---|
| 01 | [Classic Tubby Siren](audio_previews/01_Classic_Tubby_Siren.wav) |
| 02 | [Scientist Rising Siren](audio_previews/02_Scientist_Rising_Siren.wav) |
| 03 | [Falling Warning](audio_previews/03_Falling_Warning.wav) |
| 04 | [Deep Sub Siren](audio_previews/04_Deep_Sub_Siren.wav) |
| 05 | [Square Wave Alarm](audio_previews/05_Square_Wave_Alarm.wav) |
| 06 | [Dub Noise Sweep](audio_previews/06_Dub_Noise_Sweep.wav) |
| 07 | [Twin Oscillator](audio_previews/07_Twin_Oscillator.wav) |
| 08 | [Unstable Analog](audio_previews/08_Unstable_Analog.wav) |
| 09 | [Rhythmic Siren](audio_previews/09_Rhythmic_Siren.wav) |
| 10 | [Atmospheric Dub Drone](audio_previews/10_Atmospheric_Dub_Drone.wav) |

<p align="center">
  <img src="validation/preset_spectrograms.png" alt="Spectrograms of the 10 factory presets" width="640"><br>
  <sub>Spectrograms of the same renders. All presets are loudness-matched to −16 LUFS ± 0.2.</sub>
</p>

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
| Bar-locked phase (v0.2.0) | ✅ | ✅ sample-accurate, 4 rates × 2 tempos | ⬜ | ⬜ |
| 2× oversampled drive + ADAA (v0.2.0) | ✅ | ✅ aliases −14 dB vs v0.1.0 (worst case) | ⬜ | ⬜ |
| Preset loudness matched (v0.2.0) | ✅ | ✅ −16 LUFS ± 0.2 | ⬜ | ⬜ |
| Held-note fallback (v0.2.0) | ✅ | ✅ event-level wiring sim, 8 cases | ⬜ | ⬜ |
| Two-page panel switching (v0.2.0) | ✅ | ⬜ | ⬜ | ⬜ |
| 44.1 / 48 / 88.2 / 96 kHz reference tests | ✅ | ✅ | ⬜ | ⬜ |
| Device loads and plays in Live 12 | ✅ | — | ✅* v0.1.0 only | ⬜ |
| MIDI, FIRE, FLAM, RETRIG and momentary button | ✅ | ⬜ | ⬜ | ⬜ |
| Track sends and tempo observation | ✅ | ⬜ | ⬜ | ⬜ |
| Presets rendered and spectrogram-checked | ✅ | ✅ | ⬜ | ⬜ |
| Preset/state persistence, multi-instance and CPU | — | ⬜ | ⬜ | ⬜ |

\\* Basic user-reported load-and-play check on 14 Nov 2026. Live version details, OS and sample rate were not recorded.

### What offline-verified means

`source/sim/genexpr_sim.js` translates the exact GenExpr source embedded in the device into JavaScript and runs it sample by sample. It tests the algorithm; it does **not** test the gen~ compiler, Max or Ableton Live.

`source/sim/maxgraph_midi_test.py` runs note sequences through the generated patch's MIDI wiring, using the documented behaviour of each Max object. It checks the wiring, not Max itself.

| Report | Result |
|---|---|
| `validation/reference_model_test_report.txt` | 108 checks passing |
| `validation/midi_note_stack_test_report.txt` | 8 checks passing |
| `validation/preset_loudness.txt` | all presets −16 LUFS ± 0.2 |

## KNOWN LIMITATIONS

1. **v0.2.0 has not been loaded in Live yet.** Individual controls, sends, presets, persistence and CPU have not been verified in Live either. The .amxd is generated by a script rather than saved by Live; use the fallback installation route if a Live version rejects it.
2. **Page switching is untested in Live.** It uses `thispatcher` scripting to show and hide controls. If the ENGINE page doesn't appear, open the device in Max and check the Max console.
3. **Bar-length divisions assume 4/4.** "1 bar", "2 bars" and "4 bars" are 4, 8 and 16 beats.
4. **Drive latency (v0.2.1).** The oversampled drive delays the voice by about 23 samples (0.5 ms at 48 kHz). The sub and envelope are delayed to match, and the device reports 23 samples to Live, so Live's delay compensation keeps it on the grid. Owner-tested in time against a drum clip, 28 Nov 2026.
5. **Sends take over Send A/B/C.** While loaded, the device controls those Live send knobs. Three return tracks are required for all sends.
6. **FIRE mouse/MIDI interaction.** If MIDI-mapped FIRE is held and the mouse clicks FIRE, the mouse release ends the sound.
7. **Rate memories are not smoothed.** Switching R1–R3 changes LFO speed instantly, but does not click.
8. **UI attributes need host confirmation.** Colours are fixed per object and don't follow Live's theme. Some Max attribute names (panel gradient, button rounding, some dial colours) are from memory; Max ignores and logs any it doesn't recognise. The panel mock-ups are generated artwork, not screenshots of the running device.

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
source/render_panel_mockup.py Panel mock-up renderer (both pages)
source/sim/                   Reference-model simulator, DSP tests, loudness meter, MIDI wiring test
validation/                   Test reports, preset loudness, spectrograms, panel mock-ups
audio_previews/               Dry 48 kHz reference-model preset renders
QA_CHECKLIST.md               In-Live QA plan for QA and the Dub Organiser
assets/                       README banner, signal-flow diagram and Echolivity mark
```

### Rebuild

```bash
python3 source/make_device.py source/dub_siren.genexpr source/presets.json .
node source/sim/run_tests.js source/dub_siren.genexpr source/presets.json validation
python3 source/sim/maxgraph_midi_test.py "Echolivity Dub Siren.maxpat"
python3 source/render_panel_mockup.py "Echolivity Dub Siren.maxpat" validation/panel_perform.png 1
```

---

<div align="center">

**ECHOLIVITY · DUB TOOLS FOR THE LIVE OPERATOR**

🟥 &nbsp; 🟨 &nbsp; 🟩

*Turn the siren into an instrument. Let the echo do the talking.*

</div>
