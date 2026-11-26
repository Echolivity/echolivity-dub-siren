// K-weighted (ITU BS.1770, 48 kHz coefficients) loudness of each preset while sounding.
'use strict';
const fs = require('fs');
const { makeVoice } = require('./genexpr_sim');
const [genPath, presetPath] = process.argv.slice(2);
const presets = JSON.parse(fs.readFileSync(presetPath, 'utf8')).presets;
function biquad(b, a) { let x1 = 0, x2 = 0, y1 = 0, y2 = 0; return (x) => { const y = b[0] * x + b[1] * x1 + b[2] * x2 - a[1] * y1 - a[2] * y2; x2 = x1; x1 = x; y2 = y1; y1 = y; return y; }; }
const out = [];
for (const pr of presets) {
  const sr = 48000; const v = makeVoice(genPath, sr);
  for (const [k, x] of Object.entries(pr.p)) v.set(k, x);
  const s1 = biquad([1.53512485958697, -2.69169618940638, 1.19839281085285], [1, -1.69065929318241, 0.73248077421585]);
  const s2 = biquad([1, -2, 1], [1, -1.99004745483398, 0.99007225036621]);
  let ms = 0, n = 0, pk = 0;
  for (let i = 0; i < sr * 4; i++) {
    if (i === 2400) v.set('p_bgate', 1);
    const x = v.tick(); const y = s2(s1(x));
    if (i > sr * 0.8) { ms += y * y; n++; pk = Math.max(pk, Math.abs(x)); }
  }
  out.push({ name: pr.name, lufs: -0.691 + 10 * Math.log10(ms / n), peak: 20 * Math.log10(pk) });
}
console.log(JSON.stringify(out));
