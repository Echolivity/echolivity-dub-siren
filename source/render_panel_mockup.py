#!/usr/bin/env python3
"""Approximate render of the device's presentation view (not a Live screenshot).
Usage: render_panel_mockup.py device.maxpat out.png [page 1|2]"""
import json, sys, numpy as np, matplotlib
matplotlib.use('Agg'); import matplotlib.pyplot as plt, matplotlib.patches as pa
src, out = sys.argv[1], sys.argv[2]; page = int(sys.argv[3]) if len(sys.argv) > 3 else 1
p = json.load(open(src))['patcher']; W = p['devicewidth']; H = 169
other = 'pg2_' if page == 1 else 'pg1_'
hide = set()
for b in p['boxes']:
    v = b['box'].get('varname', '')
    if v.startswith(other): hide.add(v)
# objects named by their parameter name belong to a page through the show/hide message
for b in p['boxes']:
    t = b['box'].get('text', '')
    if t.startswith('script ') and ((page == 1 and t.split(',')[0].strip().startswith('script show')) or (page == 2 and t.split(',')[0].strip().startswith('script hide'))):
        for part in t.split(','):
            w = part.split()
            if w[1] == 'hide': hide.add(' '.join(w[2:]).strip('"'))
fig = plt.figure(figsize=(W / 48, H / 48)); ax = fig.add_axes([0, 0, 1, 1])
ax.set_xlim(0, W); ax.set_ylim(H, 0); ax.axis('off')
def c(x): return tuple(x[:3])
for b in p['boxes']:
    b = b['box']; r = b.get('presentation_rect'); mc = b['maxclass']
    if not r or mc == 'ubutton' or b.get('varname', '') in hide: continue
    x, y, w, h = r
    if mc == 'panel':
        rad = min(b.get('rounded', 0), w / 2, h / 2)
        if b.get('mode') == 1:
            g = np.linspace(0, 1, 64)[:, None]; c1, c2 = np.array(b['grad1'][:3]), np.array(b['grad2'][:3])
            img = (c1 * (1 - g) + c2 * g)[:, None, :].repeat(2, 1)
            ax.imshow(img, extent=[x, x + w, y + h, y], aspect='auto', zorder=0)
        else:
            ax.add_patch(pa.FancyBboxPatch((x, y), w, h, boxstyle=f'round,pad=0,rounding_size={rad}', fc=c(b['bgcolor']),
                                           ec=c(b['bordercolor']) if b.get('border') else 'none', lw=0.8))
        continue
    if mc == 'comment':
        ha = ['left', 'center', 'right'][b.get('textjustification', 0)]
        tx = x + (w / 2 if ha == 'center' else 2)
        ax.text(tx, y + h * 0.78, b['text'], color=c(b['textcolor']), fontsize=b['fontsize'] * 0.82, ha=ha,
                weight='bold' if 'Bold' in b.get('fontname', '') else 'normal'); continue
    v = b.get('saved_attribute_attributes', {}).get('valueof', {})
    fs = b.get('fontsize', 8) * 0.8
    if mc == 'live.dial':
        lo, hi, ini = v['parameter_mmin'], v['parameter_mmax'], v['parameter_initial'][0]
        e = v.get('parameter_exponent', 1)
        frac = ((ini - lo) / (hi - lo)) ** (1 / e) if hi > lo else 0
        cx, cy = x + w / 2, y + h * 0.52; rad = min(w * 0.36, h * 0.30)
        lw = 2.2 if rad < 14 else 3.4
        ax.add_patch(pa.Arc((cx, cy), 2 * rad, 2 * rad, theta1=-45, theta2=225, color=c(b['dialcolor']), lw=lw))
        a1 = 225 - 270 * frac
        if lo < 0 < hi: a0 = 90
        else: a0 = 225
        ax.add_patch(pa.Arc((cx, cy), 2 * rad, 2 * rad, theta1=min(a0, a1), theta2=max(a0, a1), color=c(b['activedialcolor']), lw=lw))
        ang = np.radians(a1); ax.plot([cx, cx + 0.8 * rad * np.cos(ang)], [cy, cy - 0.8 * rad * np.sin(ang)], color=c(b['needlecolor']), lw=1.3)
        ax.text(cx, y + 8, v['parameter_shortname'], color=c(b['textcolor']), fontsize=fs, ha='center', weight='bold')
        u = v.get('parameter_unitstyle', 1); val = ini
        txt = {3: f"{val:g} Hz", 4: f"{val:g} dB", 5: f"{val:g} %", 7: f"{val:g} st", 2: f"{val:g} ms"}.get(u, f"{val:g}")
        ax.text(cx, y + h - 2, txt, color=c(b['textcolor']), fontsize=fs * 0.9, ha='center')
    elif mc == 'live.meter~':
        ax.add_patch(pa.Rectangle((x, y), w, h, color=c(b['offcolor'])))
        ax.add_patch(pa.Rectangle((x, y), w * 0.55, h, color=c(b['coldcolor']))); ax.add_patch(pa.Rectangle((x + w * 0.55, y), w * 0.15, h, color=c(b['warmcolor'])))
    elif mc == 'live.text':
        on = v['parameter_initial'][0] == 1
        rad = b.get('rounded', 2)
        ax.add_patch(pa.FancyBboxPatch((x, y), w, h, boxstyle=f'round,pad=0,rounding_size={min(rad, h/2)}', fc=c(b['bgoncolor'] if on else b['bgcolor']), ec=c(b['bordercolor']), lw=0.9))
        ax.text(x + w / 2, y + h / 2 + fs * 0.45, b['text'], color=c(b['textoncolor'] if on else b['textcolor']), fontsize=fs * (1.0 if h < 30 else 1.1), ha='center', weight='bold')
    else:
        items = v['parameter_enum']; ini = int(v['parameter_initial'][0])
        if mc == 'live.menu':
            ax.add_patch(pa.Rectangle((x, y), w, h, fc=c(b['bgcolor']), ec=c(b['bordercolor']), lw=0.7))
            ax.text(x + 4, y + h * 0.74, items[ini], color=c(b['textcolor']), fontsize=fs, weight='bold')
            ax.text(x + w - 4, y + h * 0.74, '▾', color=c(b.get('tricolor', b['textcolor'])), fontsize=fs, ha='right')
        else:
            n = len(items); vert = b.get('num_lines_presentation', 0) == n
            for k, t in enumerate(items):
                rr = (x, y + k * h / n, w, h / n) if vert else (x + k * w / n, y, w / n, h)
                sel = k == ini
                ax.add_patch(pa.Rectangle(rr[:2], rr[2], rr[3], fc=c(b['bgoncolor'] if sel else b['bgcolor']), ec=c(b['bordercolor']), lw=0.7))
                ax.text(rr[0] + rr[2] / 2, rr[1] + rr[3] * 0.72, t, color=c(b['textoncolor'] if sel else b['textcolor']), fontsize=fs * 0.95, ha='center', weight='bold')
plt.savefig(out, dpi=96 * 1.5)
