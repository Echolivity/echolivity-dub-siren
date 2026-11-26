# Echolivity Dub Siren v0.2.0 — in-Live QA checklist

For each item, record: **Pass / Fail / Note**, the Live version, OS, sample rate and buffer size. Attach a screen recording or a bounced audio file for anything marked Fail.
v0.1.0 loaded and played in Live 12 (user report, 2026-11-14). Nothing has been run on v0.2.0 yet.

## 0. Load
- [ ] 0.1 (v0.1.0 passed by user report, 2026-11-14; re-test for v0.2.0) The .amxd loads on a MIDI track in Live 12 with no Max console errors.
      If it fails, use install Route 2 from the README and note which route worked.
- [ ] 0.2 Open the device in Max. The gen~ codebox compiles, with no red error bar in gen~.
      If there are compile errors, copy them verbatim into the report.
- [ ] 0.3 The device opens in presentation view on the PERFORM page, and all controls are visible without scrolling inside the device.

- [ ] 0.4 PERFORM / ENGINE switches pages cleanly, with no controls left over from the other page. Save, close and reopen the set: the page you left open is restored.

## 1. Triggers and notes
- [ ] 1.1 Mouse FIRE: sound only while held. No click on press or release (listen on headphones at a high gain).
- [ ] 1.2 FIRE mapped to a MIDI pad (Cmd/Ctrl-M): follows press and release.
- [ ] 1.3 ON/OFF latches. FIRE while latched does not cut the sound.
- [ ] 1.4 FLAM gives a clear double hit.
- [ ] 1.5 RETRIG restarts the sweep in Auto mode without a gap.
- [ ] 1.6 MIDI notes: note-on sounds, note-off releases. Play a legato line A→B and release A first: B keeps sounding.
- [ ] 1.6b Held-note fallback: hold C, then E, then G; release G, then E. The pitch returns to E, then C, with no new attack. Release C: silence.
- [ ] 1.7 No stuck notes:
      - stop transport while a note is held
      - delete a clip while it plays
      - switch MODE while a note is held
      - remove and re-add the device
- [ ] 1.8 KEY on: C3 (60) gives PITCH unchanged, C4 gives one octave up.
- [ ] 1.9 VEL at 100 %: soft notes are quieter, and the release tail does not jump in level.

## 2. Modes and modulation
- [ ] 2.1 Each MODE behaves as described in the README (Manual, Auto, One-Shot, Random, Rhythmic, Drone).
- [ ] 2.2 Each SHAPE (8) in Auto mode.
- [ ] 2.3 SYNC on: Rhythmic at 1/8 lines up with Live's metronome at 90, 120 and 174 BPM, and follows a tempo change during playback.
- [ ] 2.3b Bar lock: SYNC on, Rhythmic at 1/8. Start playback mid-bar and loop a 1-bar region: the chops stay on the grid across the loop jump. Auto Sweep at 1 bar restarts on each downbeat.
- [ ] 2.4 Sweep across RATE memories R1/R2/R3 while playing.
- [ ] 2.5 UP/DN slide with the SLIDE dial at 12 st.

## 3. Engines (each solo, others at 0)
- [ ] 3.1 A: WAVE sweeps sine→triangle→saw→pulse smoothly. PW is audible on pulse.
- [ ] 3.2 B: MIX 100 %; PINK, B Q and B BAL all have audible effect. The noise band follows the pitch.
- [ ] 3.3 C: DETUNE beats; INTVL gives fifths and octaves; WAVE 2 and C BAL work.
- [ ] 3.4 D: SUB OCT −1/−2/−3 and SAT work. The sub stays clean with DRIVE high.

- [ ] 3.5 Drive: PITCH 3500 Hz, DRIVE 100, HARD on. Compare with v0.1.0: noticeably less harsh, inharmonic fizz.

## 4. Safety and stability
- [ ] 4.1 Worst case: FEEDBK, RESO, DRIVE and HARD at max, LEVEL +6, PITCH max. The output peak stays ≤ −0.3 dBFS on Live's meter and doesn't run away for 5 minutes.
- [ ] 4.2 No DC offset: Utility/Spectrum shows nothing at 0 Hz after a sustained note.
- [ ] 4.3 Automation storm: draw fast random automation on 6 parameters during a sustained note. No crackle beyond the intended sound, and no crash.
- [ ] 4.4 Repeat 4.1 and 4.3 at 44.1, 48, 88.2 and 96 kHz.

## 5. Live integration
- [ ] 5.1 With 3 return tracks, DLY>A / SPRG>B / FX>C move this track's Send A/B/C. With 1 return track, the device still works and the missing sends do nothing.
- [ ] 5.2 Automation record and playback of every main-row control.
- [ ] 5.3 Save the set, close it and reopen it: every parameter (including ON/OFF state) restores, and the sound is identical.
- [ ] 5.4 Save a Live device preset (.adv) and recall it.
- [ ] 5.5 Recall each factory PRESET. Levels sound roughly matched. ON, KEY, VEL and the sends are unchanged.
- [ ] 5.6 Four instances on four tracks: no cross-talk. Each controls its own sends, and presets don't leak between them.
- [ ] 5.7 Freeze and flatten a track with the device.

## 6. CPU
- [ ] 6.1 Live CPU meter with 1, 4 and 8 instances at 48 kHz and 128-sample buffer. Record the numbers.

## 7. Musical validation (Dub Organiser)
Play each test in roots reggae, steppers, deep dub techno, sparse dub, and a live sound-system arrangement. Route through the delay (A) and Fisher spring (B).
- [ ] 7.1 Convincing on its own?
- [ ] 7.2 Sits in a useful frequency space in the full mix?
- [ ] 7.3 Recognizable siren gestures: call, rising, falling, alarm, stutter?
- [ ] 7.4 Playable spontaneously without looking at the secondary row?
- [ ] 7.5 Plays musically with delay feedback?
- [ ] 7.6 Does the spring reverb enhance it rather than smear it?
- [ ] 7.7 Variations without gimmicks?
- [ ] 7.8 Still useful after the novelty wears off?
- [ ] 7.9 Controls the Dub Organiser rejects as musically pointless (list them):
