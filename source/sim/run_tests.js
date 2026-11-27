// Offline verification of the Echolivity Dub Siren DSP core (reference model).
// Usage: node run_tests.js <genexpr> <presets.json> <outdir>
'use strict';
const fs = require('fs');
const path = require('path');
const { makeVoice } = require('./genexpr_sim');

const [genPath, presetPath, outDir] = process.argv.slice(2);
const presets = JSON.parse(fs.readFileSync(presetPath, 'utf8')).presets;
fs.mkdirSync(outDir, { recursive: true });
const report = [];
const log = (s) => { console.log(s); report.push(s); };
let failures = 0;
const check = (ok, msg) => { if (!ok) failures++; log(`${ok ? 'PASS' : 'FAIL'}  ${msg}`); };
const RATES = [44100, 48000, 88200, 96000];

function voiceWith(sr, p) {
  const v = makeVoice(genPath, sr);
  for (const [k, val] of Object.entries(p || {})) v.set(k, val);
  return v;
}
// events: [{t, set:{name:val}}] sorted by t
function render(v, sr, secs, events) {
  const n = Math.round(secs * sr);
  const out = new Float64Array(n);
  let ei = 0;
  events = (events || []).slice().sort((a, b) => a.t - b.t);
  for (let i = 0; i < n; i++) {
    while (ei < events.length && events[ei].t * sr <= i) {
      for (const [k, val] of Object.entries(events[ei].set)) v.set(k, val);
      ei++;
    }
    out[i] = v.tick();
  }
  return out;
}
function stats(x, a = 0, b = x.length) {
  let pk = 0, ss = 0, sum = 0, nan = 0;
  for (let i = a; i < b; i++) {
    const s = x[i];
    if (!Number.isFinite(s)) { nan++; continue; }
    pk = Math.max(pk, Math.abs(s)); ss += s * s; sum += s;
  }
  const n = b - a;
  return { peak: pk, rms: Math.sqrt(ss / n), dc: sum / n, nan };
}
const db = (x) => (x > 0 ? 20 * Math.log10(x) : -Infinity).toFixed(1);
function writeWav(file, x, sr) {
  const n = x.length, buf = Buffer.alloc(44 + n * 4);
  buf.write('RIFF', 0); buf.writeUInt32LE(36 + n * 4, 4); buf.write('WAVE', 8);
  buf.write('fmt ', 12); buf.writeUInt32LE(16, 16); buf.writeUInt16LE(1, 20); buf.writeUInt16LE(2, 22);
  buf.writeUInt32LE(sr, 24); buf.writeUInt32LE(sr * 4, 28); buf.writeUInt16LE(4, 32); buf.writeUInt16LE(16, 34);
  buf.write('data', 36); buf.writeUInt32LE(n * 4, 40);
  for (let i = 0; i < n; i++) {
    const s = Math.round(Math.max(-1, Math.min(1, x[i])) * 32767);
    buf.writeInt16LE(s, 44 + i * 4); buf.writeInt16LE(s, 46 + i * 4);
  }
  fs.writeFileSync(file, buf);
}
// click metric: largest |second difference| within +-5 ms of an edge, relative to
// the 99.9th percentile |second difference| of the sustained part of the same render.
function d2(x, i) { return Math.abs(x[i + 1] - 2 * x[i] + x[i - 1]); }
function clickRatio(x, sr, edges, sustainA, sustainB) {
  const arr = [];
  for (let i = sustainA + 1; i < sustainB - 1; i++) arr.push(d2(x, i));
  arr.sort((a, b) => a - b);
  const ref = Math.max(arr[Math.floor(arr.length * 0.999)] || 0, 1e-9);
  let worst = 0;
  for (const t of edges) {
    const c = Math.round(t * sr), w = Math.round(0.005 * sr);
    for (let i = Math.max(1, c - w); i < Math.min(x.length - 1, c + w); i++) worst = Math.max(worst, d2(x, i));
  }
  return worst / ref;
}
function zeroCrossFreq(x, sr, a, b) {
  let first = -1, last = -1, count = 0;
  for (let i = a + 1; i < b; i++) if (x[i - 1] <= 0 && x[i] > 0) { if (first < 0) first = i; last = i; count++; }
  return (count - 1) * sr / (last - first);
}

log('ECHOLIVITY DUB SIREN - offline reference-model test report');
log(`Model: ${path.basename(genPath)} transpiled to JavaScript (NOT gen~/Max).`);
log(`Date: ${new Date().toISOString()}`);
log('');

// ---- T1 pitch accuracy ----------------------------------------------
log('## T1 Pitch accuracy (manual mode, sine, no wobble/sweep/drive)');
for (const sr of RATES) {
  const base = { p_mode: 0, p_sweep: 0, p_wobble: 0, p_wave: 0, p_drive: 0, p_cutoff: 18000, p_res: 0, p_latch: 1 };
  let v = voiceWith(sr, { ...base, p_pitch: 440 });
  let x = render(v, sr, 1.0);
  const f1 = zeroCrossFreq(x, sr, Math.round(0.3 * sr), x.length);
  v = voiceWith(sr, { ...base, p_pitch: 440, p_key: 1, p_note: 72 });
  x = render(v, sr, 1.0);
  const f2 = zeroCrossFreq(x, sr, Math.round(0.3 * sr), x.length);
  v = voiceWith(sr, { ...base, p_pitch: 440, p_oct: 3 });
  x = render(v, sr, 1.0);
  const f3 = zeroCrossFreq(x, sr, Math.round(0.3 * sr), x.length);
  check(Math.abs(f1 - 440) < 0.5 && Math.abs(f2 - 880) < 1 && Math.abs(f3 - 1760) < 2,
    `${sr} Hz: PITCH 440 -> ${f1.toFixed(2)} Hz; KEY note 72 -> ${f2.toFixed(2)} Hz (expect 880); OCT +2 -> ${f3.toFixed(2)} Hz (expect 1760)`);
}
log('');

// ---- T2 presets at all sample rates -----------------------------------
log('## T2 Factory presets x sample rates (gate 0.05-3.0 s, release, 6 s total)');
for (const pr of presets) {
  for (const sr of RATES) {
    const v = voiceWith(sr, pr.p);
    const x = render(v, sr, 6, [{ t: 0.05, set: { p_bgate: 1, p_trig: 1 } }, { t: 3.0, set: { p_bgate: 0 } }]);
    const on = stats(x, Math.round(0.3 * sr), Math.round(2.9 * sr));
    const all = stats(x);
    const tail = stats(x, Math.round(5.8 * sr), x.length);
    const drone = pr.p.p_mode === 5;
    const okTail = drone || tail.peak < 1e-3 || (pr.p.p_rel || 250) > 2000;
    const cr = clickRatio(x, sr, [0.05, 3.0], Math.round(0.5 * sr), Math.round(2.9 * sr));
    const ok = all.nan === 0 && all.peak <= 0.967 && Math.abs(all.dc) < 1e-3 && on.rms > 0.01 && okTail;
    check(ok, `${pr.name.padEnd(24)} ${String(sr).padStart(5)}  peak ${db(all.peak)} dBFS  rms(on) ${db(on.rms)} dBFS  DC ${all.dc.toExponential(1)}  NaN ${all.nan}  tail ${db(tail.peak)} dBFS  edge/sustain d2 ratio ${cr.toFixed(2)}`);
    if (sr === 48000) writeWav(path.join(outDir, `${String(presets.indexOf(pr) + 1).padStart(2, '0')}_${pr.name.replace(/[^A-Za-z0-9]+/g, '_')}.wav`), x, sr);
  }
}
log('');

// ---- T3 worst-case stress ---------------------------------------------
log('## T3 Worst-case stress: feedback 100, resonance 100, drive 100, hard dist, all engines 100, depth 48, wobble 100, +6 dB level (10 s)');
for (const sr of RATES) {
  for (const fmode of [0, 1, 2]) {
    for (const fbt of [1, 12, 60]) {
      const p = { p_fb: 100, p_res: 100, p_drive: 100, p_dist: 1, p_alvl: 100, p_blvl: 100, p_clvl: 100, p_dlvl: 100, p_mix: 50,
        p_depth: 48, p_sweep: 100, p_wobble: 100, p_pitch: 4000, p_oct: 3, p_cutoff: 18000, p_fmode: fmode, p_fbt: fbt, p_level: 6,
        p_mode: 3, p_rate: 20, p_latch: 1, p_bq: 100, p_dsat: 100 };
      const v = voiceWith(sr, p);
      const x = render(v, sr, 10);
      const s = stats(x);
      check(s.nan === 0 && s.peak <= 0.967 && Math.abs(s.dc) < 5e-3, `${sr} Hz filter mode ${fmode} fb-time ${fbt} ms: peak ${db(s.peak)} dBFS, DC ${s.dc.toExponential(1)}, NaN ${s.nan}`);
    }
  }
}
log('');

// ---- T4 bounded feedback injection ------------------------------------
log('## T4 Feedback injection bound: max(|xin - pre|) must be <= 0.97 for any setting');
{
  const sr = 48000;
  const v = voiceWith(sr, { p_fb: 100, p_res: 100, p_fbt: 3, p_latch: 1, p_drive: 100, p_mix: 50 });
  let worst = 0;
  for (let i = 0; i < sr * 5; i++) { v.tick(); worst = Math.max(worst, Math.abs(v.get('xin') - v.get('pre'))); }
  check(worst <= 0.97 + 1e-9, `max injected feedback = ${worst.toFixed(4)} (bound 0.97)`);
}
log('');

// ---- T5 automation storm (parameter jumps during a sustained note) -----
log('## T5 Automation storm: every parameter jumps to a random value every 10 ms for 20 s while sustained');
for (const sr of [44100, 96000]) {
  const v = voiceWith(sr, { p_latch: 1 });
  const names = Object.keys(v.params).filter((n) => !['p_latch', 'p_mgate', 'p_bgate', 'p_fgate', 'p_trig', 'p_bpm', 'p_note', 'p_vel'].includes(n));
  const ev = [];
  for (let t = 0; t < 20; t += 0.01) {
    const set = {};
    for (const n of names) if (Math.random() < 0.3) { const p = v.params[n]; set[n] = p.min + Math.random() * (p.max - p.min); }
    ev.push({ t, set });
  }
  const x = render(v, sr, 20, ev);
  const s = stats(x);
  check(s.nan === 0 && s.peak <= 0.967 && Math.abs(s.dc) < 5e-3, `${sr} Hz: peak ${db(s.peak)} dBFS, DC ${s.dc.toExponential(1)}, NaN ${s.nan}`);
}
log('');

// ---- T6 zipper / smoothing: slow pitch knob sweep vs instant jump ------
log('## T6 Large instantaneous control jumps are slewed (no step discontinuity in pitch)');
{
  const sr = 48000;
  const v = voiceWith(sr, { p_mode: 0, p_sweep: 0, p_wobble: 0, p_pitch: 200, p_latch: 1 });
  let maxStep = 0, prev = null;
  for (let i = 0; i < sr; i++) {
    if (i === sr / 2) v.set('p_pitch', 3000);
    v.tick();
    const f = v.get('fq');
    if (prev !== null) maxStep = Math.max(maxStep, Math.abs(12 * Math.log2(f / prev)));
    prev = f;
  }
  check(maxStep < 0.6, `PITCH 200 -> 3000 Hz jump: largest per-sample pitch step ${maxStep.toFixed(3)} semitones (8 ms glide)`);
}
log('');

// ---- T7 note logic / stuck notes ---------------------------------------
log('## T7 Gate release: output decays to silence after release (no stuck voice)');
for (const [mode, label] of [[0, 'manual'], [1, 'auto'], [2, 'one-shot'], [3, 'random'], [4, 'rhythmic']]) {
  const sr = 48000;
  const v = voiceWith(sr, { p_mode: mode, p_rel: 250 });
  const x = render(v, sr, 4, [{ t: 0.1, set: { p_mgate: 1, p_trig: 1, p_vel: 0.8 } }, { t: 1.0, set: { p_mgate: 0 } }]);
  const tail = stats(x, Math.round(3.0 * sr), x.length);
  check(tail.peak < 1e-4, `mode ${label}: peak 2 s after note-off ${db(tail.peak)} dBFS`);
}
log('');

// ---- T8 tempo sync -----------------------------------------------------
log('## T8 Host-tempo sync: rhythmic mode chop period');
for (const [bpm, div, expect] of [[120, 4, 0.25], [90, 6, 60 / 90], [174, 2, 0.25 * 60 / 174]]) {
  const sr = 48000;
  const v = voiceWith(sr, { p_mode: 4, p_sync: 1, p_bpm: bpm, p_div: div, p_latch: 1 });
  const on = [];
  let prev = 0;
  for (let i = 0; i < sr * 4; i++) { v.tick(); const g = v.get('geff'); if (g > 0.5 && prev < 0.5) on.push(i); prev = g; }
  const per = (on[on.length - 1] - on[1]) / (on.length - 2) / sr;
  check(Math.abs(per - expect) < 1e-3, `${bpm} BPM div index ${div}: measured period ${per.toFixed(5)} s, expected ${expect.toFixed(5)} s`);
}
log('');

// ---- T9 wobble drift normalisation -------------------------------------
log('## T9 Wobble random-drift sources are approximately unit RMS');
{
  const sr = 48000; const v = voiceWith(sr, {});
  const acc = [0, 0, 0]; const N = sr * 60;
  for (let i = 0; i < N; i++) { v.tick(); acc[0] += v.get('dr1') ** 2; acc[1] += v.get('dr2') ** 2; acc[2] += v.get('dr3') ** 2; }
  const r = acc.map((a) => Math.sqrt(a / N));
  check(r.every((x) => x > 0.6 && x < 1.6), `RMS dr1 ${r[0].toFixed(2)}, dr2 ${r[1].toFixed(2)}, dr3 ${r[2].toFixed(2)} (target ~1; 60 s sample)`);
}
log('');

// ---- T10 relative cost --------------------------------------------------
log('## T10 Relative cost of the reference model (JavaScript, not gen~)');
{
  const sr = 48000; const v = voiceWith(sr, { p_latch: 1, p_clvl: 100, p_dlvl: 100, p_mix: 50 });
  const t0 = process.hrtime.bigint();
  for (let i = 0; i < sr * 10; i++) v.tick();
  const ms = Number(process.hrtime.bigint() - t0) / 1e6;
  log(`INFO  10 s of audio rendered in ${ms.toFixed(0)} ms (${(ms / 100).toFixed(2)} % of real time, single JS thread). gen~ compiles to native code; real CPU must be measured in Live.`);
}
log('');
// ---- T11 aliasing of the drive stage (v0.1.0 vs current) ---------------
log('## T11 Drive aliasing: 3520 Hz sine, DRIVE 100, HARD on, 48 kHz. Energy off the harmonic series (aliases) relative to total');
function aliasDb(gpath) {
  const sr = 48000, f0 = 3520;
  const v = makeVoice(gpath, sr);
  const p = { p_mode: 0, p_sweep: 0, p_wobble: 0, p_wave: 0, p_pitch: f0, p_drive: 100, p_dist: 1, p_cutoff: 18000, p_res: 0, p_latch: 1, p_level: -6 };
  for (const [k, x] of Object.entries(p)) v.set(k, x);
  const N = 65536; const skip = sr; const x = new Float64Array(N);
  for (let i = 0; i < skip; i++) v.tick();
  for (let i = 0; i < N; i++) x[i] = v.tick();
  // Blackman-Harris window + naive DFT power via real FFT (radix-2)
  const re = new Float64Array(N), im = new Float64Array(N);
  for (let i = 0; i < N; i++) { const t = 2 * Math.PI * i / (N - 1); re[i] = x[i] * (0.35875 - 0.48829 * Math.cos(t) + 0.14128 * Math.cos(2 * t) - 0.01168 * Math.cos(3 * t)); }
  for (let i = 1, j = 0; i < N; i++) { let b = N >> 1; for (; j & b; b >>= 1) j ^= b; j ^= b; if (i < j) { [re[i], re[j]] = [re[j], re[i]]; [im[i], im[j]] = [im[j], im[i]]; } }
  for (let len = 2; len <= N; len <<= 1) { const a = -2 * Math.PI / len; for (let i = 0; i < N; i += len) for (let k = 0; k < len / 2; k++) { const c = Math.cos(a * k), s = Math.sin(a * k); const ur = re[i + k], ui = im[i + k]; const vr = re[i + k + len / 2] * c - im[i + k + len / 2] * s, vi = re[i + k + len / 2] * s + im[i + k + len / 2] * c; re[i + k] = ur + vr; im[i + k] = ui + vi; re[i + k + len / 2] = ur - vr; im[i + k + len / 2] = ui - vi; } }
  let harm = 0, alias = 0; const bin = sr / N;
  for (let k = Math.ceil(30 / bin); k < N / 2; k++) {
    const f = k * bin, pw = re[k] * re[k] + im[k] * im[k];
    const h = Math.round(f / f0); const near = h >= 1 && Math.abs(f - h * f0) < 6 * bin;
    if (near) harm += pw; else alias += pw;
  }
  return 10 * Math.log10(alias / (harm + alias));
}
{
  const old = process.env.OLD_GEN;
  const now = aliasDb(genPath);
  if (old) {
    const before = aliasDb(old);
    check(now < before - 10, `alias energy: v0.1.0 ${before.toFixed(1)} dB, current ${now.toFixed(1)} dB (improvement ${(before - now).toFixed(1)} dB; pass if > 10 dB)`);
  } else log(`INFO  alias energy current ${now.toFixed(1)} dB (set OLD_GEN to compare)`);
}
log('');

// ---- T12 drive stage gain / transparency at low drive -------------------
log('## T12 Oversampled drive is transparent at DRIVE 0 (1 kHz sine level vs DRIVE path bypass expectation)');
{
  const sr = 48000; const v = voiceWith(sr, { p_mode: 0, p_sweep: 0, p_wobble: 0, p_wave: 0, p_pitch: 1000, p_drive: 0, p_cutoff: 18000, p_res: 0, p_latch: 1, p_level: 0 });
  const x = render(v, sr, 1.5);
  const s1 = stats(x, sr, Math.round(1.5 * sr));
  // expected: pre = 0.6 * tone (A level 100); filter LP open ~ unity; tanh(x)~x for |x|<=0.6 -> rms ~ tanh-shaped 0.6 peak
  check(Math.abs(s1.peak - Math.tanh(0.6)) < 0.03, `1 kHz peak ${s1.peak.toFixed(4)} (expected ~${Math.tanh(0.6).toFixed(4)} = tanh(0.6))`);
}
log('');

// ---- T13 bar-locked sync -------------------------------------------------
log('## T13 Bar lock: Rhythmic mode, SYNC 1/8, transport playing from beat 7.3, plugsync~ position updated every 64 samples and one block stale');
for (const sr of RATES) {
  for (const bpm of [90, 174]) {
    const v = voiceWith(sr, { p_mode: 4, p_sync: 1, p_div: 4, p_bpm: bpm, p_latch: 1, p_play: 1 });
    const bps = bpm / 60; let beat = 7.3; let maxErr = 0; let prevG = 0; const edges = [];
    let staleBeats = beat;
    for (let i = 0; i < sr * 4; i++) {
      if (i % 64 === 0) { v.set('p_beats', staleBeats); staleBeats = beat; }
      v.setIn(0, beat - Math.floor(beat));
      v.tick();
      const expect = (beat / 0.5) - Math.floor(beat / 0.5);
      let d = Math.abs(v.get('nph') - expect); d = Math.min(d, 1 - d); maxErr = Math.max(maxErr, d);
      const g = v.get('geff'); if (g > 0.5 && prevG < 0.5) edges.push(beat); prevG = g;
      beat += bps / sr;
    }
    const offGrid = Math.max(...edges.map((b) => Math.abs(b * 2 - Math.round(b * 2)) / 2));
    check(maxErr < 1e-6 && offGrid < 2 * bps / sr, `${sr} Hz ${bpm} BPM: max phase error ${maxErr.toExponential(1)} cycles; ${edges.length} chops, worst onset ${(offGrid / bps * 1000).toFixed(3)} ms from the 1/8 grid`);
  }
}
{
  const sr = 48000; const v = voiceWith(sr, { p_mode: 4, p_sync: 1, p_div: 4, p_bpm: 120, p_latch: 1, p_play: 0, p_beats: 13.7 });
  const on = []; let prev = 0;
  for (let i = 0; i < sr * 2; i++) { v.setIn(0, 0); v.tick(); const g = v.get('geff'); if (g > 0.5 && prev < 0.5) on.push(i); prev = g; }
  const per = (on[on.length - 1] - on[1]) / (on.length - 2) / sr;
  check(Math.abs(per - 0.25) < 1e-3, `transport stopped: free-runs at tempo rate, period ${per.toFixed(5)} s (expected 0.25000)`);
}
log('');

// ---- T-LAT drive latency compensation (v0.2.1) -------------------------
log('## T-LAT Drive latency compensation: sub and gain delayed to match the oversampled drive (23 samples reported to Live)');
// fractional lag of y behind x, by cross-correlation peak + parabolic interpolation
function lagOf(x, y, maxLag) {
  let best = -1, bi = 0; const c = [];
  for (let L = 0; L <= maxLag; L++) {
    let acc = 0; for (let i = maxLag; i < x.length; i++) acc += x[i - L] * y[i];
    c.push(acc); if (acc > best) { best = acc; bi = L; }
  }
  if (bi === 0 || bi === maxLag) return bi;
  const d = (c[bi - 1] - c[bi + 1]) / (2 * (c[bi - 1] - 2 * c[bi] + c[bi + 1]));
  return bi + d;
}
for (const sr of RATES) {
  const v = voiceWith(sr, { p_mode: 0, p_depth: 0, p_wobble: 0, p_drive: 0, p_alvl: 100, p_blvl: 0, p_clvl: 0, p_dlvl: 100, p_mix: 0, p_vel: 1 });
  const n = Math.round(0.4 * sr), a0 = Math.round(0.1 * sr);
  const yf = [], ds = [], sw = [], sd = [], gn = [], gd = [];
  v.set('p_mgate', 1); v.set('p_trig', 1);
  for (let i = 0; i < n; i++) {
    v.tick();
    if (i >= a0) { yf.push(v.get('yf')); ds.push(v.get('dsig')); sw.push(v.get('subw')); sd.push(v.get('subd')); }
    if (i < 400) { gn.push(v.get('gnow')); gd.push(v.get('gdel')); }
  }
  const dMain = lagOf(yf, ds, 60);
  let sErr = 0; for (let i = 23; i < sw.length; i++) sErr = Math.max(sErr, Math.abs(sd[i] - sw[i - 23]));
  let gErr = 0; for (let i = 23; i < gn.length; i++) gErr = Math.max(gErr, Math.abs(gd[i] - gn[i - 23]));
  check(Math.abs(dMain - 23) < 0.5 && sErr < 1e-12 && gErr < 1e-12,
    `${sr} Hz: main path lag ${dMain.toFixed(2)} samples; sub and envelope gain delayed exactly 23 (max errors ${sErr.toExponential(1)}, ${gErr.toExponential(1)})`);
}
log('');

log(`SUMMARY: ${failures === 0 ? 'all checks passed' : failures + ' check(s) failed'}`);
fs.writeFileSync(path.join(outDir, 'reference_model_test_report.txt'), report.join('\n') + '\n');
process.exit(failures ? 1 : 0);
