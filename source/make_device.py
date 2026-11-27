#!/usr/bin/env python3
"""Generate the Echolivity Dub Siren Max for Live instrument (.maxpat + .amxd).

Usage: python3 make_device.py dub_siren.genexpr presets.json outdir
"""
import json, re, struct, sys, os

GEN, PRESETS, OUT = sys.argv[1:4]
VERSION = "0.2.0"
code = open(GEN).read()
presets = json.load(open(PRESETS))["presets"]

boxes, lines = [], []
_id = [0]
pages = {1: [], 2: []}     # varnames shown only on page 1 (PERFORM) / page 2 (ENGINE)
_page = [0]                # page that newly created presentation objects belong to (0 = always)


def nid():
    _id[0] += 1
    return f"obj-{_id[0]}"


def box(maxclass, rect, pres=None, **kw):
    b = {"id": nid(), "maxclass": maxclass, "patching_rect": rect}
    b.update(kw)
    if pres is not None:
        b["presentation"] = 1
        b["presentation_rect"] = pres
        if _page[0]:
            b.setdefault("varname", f"pg{_page[0]}_{b['id']}")
            pages[_page[0]].append(b["varname"])
            if _page[0] == 2:
                b["hidden"] = 1
    boxes.append({"box": b})
    return b["id"]


def obj(text, x, y, ins=1, outs=1, otype=None, w=None, **kw):
    return box("newobj", [x, y, w or max(40, 7 * len(text) + 10), 22], text=text,
               numinlets=ins, numoutlets=outs, outlettype=otype if otype is not None else [""] * outs, **kw)


def msg(text, x, y, w=None):
    return box("message", [x, y, w or min(600, max(40, 7 * len(text) + 10)), 22], text=text, numinlets=2,
               numoutlets=1, outlettype=[""])


def wire(a, ao, b, bi):
    lines.append({"patchline": {"source": [a, ao], "destination": [b, bi]}})


# ------------------------------------------------------------------ palette (sound-system hardware)
FACE = [0.165, 0.165, 0.16, 1.0]       # gunmetal faceplate
FACE_HI = [0.215, 0.215, 0.205, 1.0]
RECESS = [0.105, 0.105, 0.10, 1.0]     # recessed control wells
EDGE = [0.30, 0.30, 0.285, 1.0]
SCREW = [0.52, 0.52, 0.50, 1.0]
ENGRAVE = [0.86, 0.84, 0.78, 1.0]      # engraved white labels
DIM = [0.55, 0.54, 0.50, 1.0]
CREAM = [0.95, 0.89, 0.72, 1.0]        # knob value arc / needle
TRACK = [0.26, 0.26, 0.25, 1.0]
RED = [0.86, 0.11, 0.13, 1.0]
RED_DARK = [0.36, 0.05, 0.06, 1.0]
GOLD = [0.99, 0.78, 0.10, 1.0]
GREEN = [0.00, 0.66, 0.27, 1.0]
BLACK = [0.04, 0.04, 0.04, 1.0]


def comment(text, pres, size=8.0, color=ENGRAVE, bold=True, just=0):
    return box("comment", [1500, 900 + len(boxes) * 3, 200, 18], pres, text=text, fontsize=size,
               fontname="Arial Bold" if bold else "Arial", textcolor=list(color), textjustification=just,
               numinlets=1, numoutlets=0)


def panel(pres, color, rounded=0, border=0, bordercolor=None, **kw):
    a = dict(bgcolor=color, mode=0, background=1, numinlets=1, numoutlets=0, border=border, rounded=rounded)
    if bordercolor:
        a["bordercolor"] = bordercolor
    a.update(kw)
    return box("panel", [1500, 40 + 3 * len(boxes), 60, 30], pres, **a)


def gradient_panel(pres, c1, c2, rounded=0):
    # mode 1 = gradient (grad1 -> grad2); bgcolor is the flat fallback
    return panel(pres, c1, rounded, mode=1, grad1=c1, grad2=c2, angle=270.0)


def valueof(long, short, ptype, mn, mx, init, unit=None, exp=None, enum=None, visibility=0):
    v = {"parameter_longname": long, "parameter_shortname": short, "parameter_type": ptype,
         "parameter_initial_enable": 1, "parameter_initial": [init]}
    if mn is not None:
        v["parameter_mmin"] = mn
    if mx is not None:
        v["parameter_mmax"] = mx
    if unit is not None:
        v["parameter_unitstyle"] = unit
    if exp is not None:
        v["parameter_exponent"] = exp
    if enum is not None:
        v["parameter_enum"] = enum
    if visibility:
        v["parameter_visibility"] = visibility
    return {"valueof": v}


# unitstyle: 0 int, 1 float, 2 ms, 3 Hz, 4 dB, 5 %, 7 semitones
U_INT, U_FLOAT, U_MS, U_HZ, U_DB, U_PCT, U_ST = 0, 1, 2, 3, 4, 5, 7
params = {}      # gen name -> object id
param_meta = {}  # gen name -> (kind, default)
long_names = set()
DIAL_STYLE = dict(dialcolor=TRACK, activedialcolor=CREAM, needlecolor=CREAM, activeneedlecolor=CREAM,
                  textcolor=ENGRAVE, fontname="Arial Bold", fontsize=8.0)


def pslot():
    n = len(long_names)
    return [40 + 70 * (n % 18), 420 + 70 * (n // 18)]


def dial(gen, long, short, mn, mx, init, unit, pres, exp=None, ptype=0, accent=None, big=False):
    assert long not in long_names, long
    xy = pslot()
    long_names.add(long)
    style = dict(DIAL_STYLE)
    if accent:
        style["activedialcolor"] = accent
    if big:
        style["fontsize"] = 9.0
    i = box("live.dial", xy + [44, 48], pres, parameter_enable=1, numinlets=1, numoutlets=2,
            outlettype=["", "float"], varname=long, showname=1, shownumber=1,
            saved_attribute_attributes=valueof(long, short, ptype, mn, mx, init, unit, exp), **style)
    if gen:
        params[gen] = i
        param_meta[gen] = ("i" if ptype == 1 else "f", init)
    return i


SWITCH_STYLE = dict(bgcolor=RECESS, activebgcolor=RECESS, bgoncolor=CREAM, activebgoncolor=CREAM,
                    textcolor=ENGRAVE, textoncolor=BLACK, bordercolor=EDGE, focusbordercolor=CREAM,
                    fontname="Arial Bold", fontsize=8.0)


def enum_obj(cls, gen, long, short, items, init, pres, visibility=0, style=None, **extra):
    assert long not in long_names, long
    xy = pslot()
    long_names.add(long)
    attrs = dict(parameter_enable=1, numinlets=1, varname=long,
                 saved_attribute_attributes=valueof(long, short, 2, 0, len(items) - 1, init, enum=items,
                                                    visibility=visibility))
    attrs.update(style if style is not None else SWITCH_STYLE)
    if cls == "live.menu":
        attrs.update(numoutlets=3, outlettype=["", "", "float"], tricolor=CREAM)
    elif cls == "live.tab":
        attrs.update(numoutlets=3, outlettype=["", "", "float"], num_lines_presentation=0, num_lines_patching=1)
    elif cls == "live.text":
        attrs.update(numoutlets=2, outlettype=["", ""])
    attrs.update(extra)
    i = box(cls, xy + [60, 20], pres, **attrs)
    if gen:
        params[gen] = i
        param_meta[gen] = ("i", init)
    return i


def led_button(gen, long, label, init, pres, on_color, mode=1, off_color=RECESS, text_on=BLACK):
    style = dict(SWITCH_STYLE, bgcolor=off_color, activebgcolor=off_color, bgoncolor=on_color,
                 activebgoncolor=on_color, textoncolor=text_on, bordercolor=on_color)
    return enum_obj("live.text", gen, long, label, ["off", "on"], init, pres, style=style, mode=mode,
                    text=label, texton=label)


# ================================================================== PANEL
W, H = 862, 169
LX, CX, RX = 0, 156, 712          # left block, centre (paged), right block
CW = RX - CX - 6                  # centre width

# ---- faceplate
gradient_panel([0, 0, W, H], FACE_HI, FACE)
panel([0, 0, W, 1], EDGE)
panel([0, H - 1, W, 1], BLACK)
for sx, sy in [(4, 4), (W - 12, 4), (4, H - 12), (W - 12, H - 12)]:
    panel([sx, sy, 8, 8], SCREW, rounded=8)
    panel([sx + 1, sy + 3.5, 6, 1], RECESS)

# ---- left: trigger block -----------------------------------------------
panel([14, 8, 136, 153], RECESS, rounded=4, border=1, bordercolor=EDGE)
panel([18, 12, 70, 70], RED_DARK, rounded=6)                       # FIRE bezel
fire_style = dict(SWITCH_STYLE, bgcolor=[0.55, 0.07, 0.08, 1.0], activebgcolor=[0.55, 0.07, 0.08, 1.0],
                  bgoncolor=[1.0, 0.25, 0.20, 1.0], activebgoncolor=[1.0, 0.25, 0.20, 1.0],
                  textcolor=[1, 0.93, 0.85, 1], textoncolor=[1, 1, 1, 1], bordercolor=RED, fontsize=13.0,
                  rounded=6.0)
fire = enum_obj("live.text", None, "Fire", "FIRE", ["off", "on"], 0, [21, 15, 64, 64], style=fire_style,
                mode=1, text="FIRE", texton="FIRE")
ub = box("ubutton", [40, 300, 56, 46], [21, 15, 64, 64], numinlets=1, numoutlets=4,
         outlettype=["bang", "bang", "", "int"], handoff="", hltcolor=[1, 1, 1, 0.0])
led_button("p_latch", "On Latch", "ON", 0, [92, 12, 54, 21], GREEN)
flam = led_button(None, "Flam", "FLAM", 0, [92, 37, 54, 21], GOLD, mode=0)
retrig = led_button(None, "Retrigger", "RETRIG", 0, [92, 62, 54, 20], CREAM, mode=0)
mode_menu = enum_obj("live.menu", "p_mode", "Mode", "MODE",
                     ["Manual", "Auto Sweep", "One-Shot", "Random", "Rhythmic", "Drone"], 1, [18, 90, 128, 17])
preset = enum_obj("live.menu", None, "Factory Preset", "PRESET", ["- preset -"] + [p["name"] for p in presets], 0,
                  [18, 111, 128, 17], visibility=2)
enum_obj("live.tab", "p_oct", "Octave", "OCT", ["-1", "0", "+1", "+2"], 1, [18, 132, 72, 15])
enum_obj("live.tab", "p_slide", "Slide Direction", "SLIDE", ["UP", "-", "DN"], 1, [94, 132, 52, 15])
meter = box("live.meter~", [300, 760, 112, 10], [18, 151, 128, 6], numinlets=1, numoutlets=1, outlettype=["list"],
            orientation=1, coldcolor=GREEN, warmcolor=GOLD, hotcolor=RED, overloadcolor=RED, offcolor=BLACK)

# ---- right: page selector, sends, badge --------------------------------
panel([RX, 8, 136, 153], RECESS, rounded=4, border=1, bordercolor=EDGE)
page_style = dict(SWITCH_STYLE, bgoncolor=GOLD, activebgoncolor=GOLD)
page_tab = enum_obj("live.tab", None, "Page", "PAGE", ["PERFORM", "ENGINE"], 0, [RX + 4, 12, 128, 16],
                    visibility=1, style=page_style)
comment("SENDS", [RX + 4, 31, 128, 12], 7.5, DIM, just=1)
send_ids = []
for n, (lo, sh, acc) in enumerate([("Send Dub Delay", "DELAY", RED), ("Send Spring", "SPRING", GOLD),
                                   ("Send FX", "FX", GREEN)]):
    send_ids.append(dial(None, lo, sh, 0, 100, 0, U_PCT, [RX + 4 + 43 * n, 42, 42, 50], accent=acc))
# badge
panel([RX + 4, 98, 128, 59], BLACK, rounded=3)
for k, c in enumerate([RED, GOLD, GREEN]):
    panel([RX + 4, 98 + 2 * k, 128, 2], c)
comment("ECHOLIVITY", [RX + 4, 108, 128, 14], 10.0, CREAM, just=1)
comment("DUB SIREN", [RX + 4, 122, 128, 18], 14.0, GOLD, just=1)
comment(f"v{VERSION}  ·  SOUND SYSTEM", [RX + 4, 142, 128, 12], 6.5, DIM, just=1)

# ---- centre well
panel([CX, 8, CW, 153], RECESS, rounded=4, border=1, bordercolor=EDGE)

# ================== PAGE 1: PERFORM
_page[0] = 1
# row A: the four hands-on controls, large
big = [("p_pitch", "Pitch", "PITCH", 30, 4000, 700, U_HZ, 3.0),
       ("p_sweep", "Sweep", "SWEEP", -100, 100, 60, U_PCT, None),
       ("p_rate", "Rate", "RATE", 0.05, 20, 1.2, U_HZ, 2.5),
       ("p_depth", "Depth", "DEPTH", 0, 48, 12, U_ST, None)]
for n, (g, lo, sh, mn, mx, ini, u, e) in enumerate(big):
    dial(g, lo, sh, mn, mx, ini, u, [CX + 8 + 78 * n, 12, 74, 84], exp=e, big=True,
         accent=GOLD if g == "p_pitch" else None)
# row A right: tone shaping
xa = CX + 8 + 78 * 4 + 6
panel([xa - 3, 14, 1, 80], EDGE)
mid = [("p_wobble", "Wobble", "WOBBLE", 0, 100, 5, U_PCT, None),
       ("p_wave", "Wave", "WAVE", 0, 3, 0, U_FLOAT, None),
       ("p_mix", "Mix", "NOISE MIX", 0, 100, 0, U_PCT, None)]
for n, (g, lo, sh, mn, mx, ini, u, e) in enumerate(mid):
    dial(g, lo, sh, mn, mx, ini, u, [xa + 2 + 72 * n, 22, 68, 64], exp=e)
# row B: filter / drive / output
panel([CX + 6, 100, CW - 12, 1], EDGE)
small = [("p_cutoff", "Filter", "FILTER", 40, 18000, 6000, U_HZ, 3.0),
         ("p_res", "Resonance", "RESO", 0, 100, 20, U_PCT, None),
         ("p_drive", "Drive", "DRIVE", 0, 100, 15, U_PCT, None),
         ("p_fb", "Feedback", "FEEDBK", 0, 100, 0, U_PCT, None),
         ("p_level", "Level", "LEVEL", -70, 6, -6, U_DB, None)]
for n, (g, lo, sh, mn, mx, ini, u, e) in enumerate(small):
    dial(g, lo, sh, mn, mx, ini, u, [CX + 8 + 54 * n, 104, 52, 54], exp=e)
xb = CX + 8 + 54 * 5 + 8
panel([xb - 5, 106, 1, 50], EDGE)
comment("MODULATION", [xb, 104, 260, 12], 7.5, DIM)
enum_obj("live.menu", "p_shape", "LFO Shape", "SHAPE",
         ["Sine", "Triangle", "Ramp Up", "Ramp Down", "Square", "Spin-Up", "Bounce", "S&H"], 0, [xb, 118, 92, 17])
led_button("p_sync", "Tempo Sync", "SYNC", 0, [xb + 96, 118, 44, 17], GOLD)
enum_obj("live.menu", "p_div", "Sync Division", "DIV",
         ["1/32", "1/16T", "1/16", "1/8T", "1/8", "1/4T", "1/4", "1/2", "1 bar", "2 bars", "4 bars"], 6,
         [xb + 144, 118, 66, 17])
enum_obj("live.tab", "p_rsel", "Rate Select", "RATE SEL", ["KNOB", "R1", "R2", "R3"], 0, [xb, 140, 150, 16])
led_button("p_rtrg", "LFO Retrigger", "RETRIG LFO", 1, [xb + 154, 140, 56, 16], CREAM)

# ================== PAGE 2: ENGINE
_page[0] = 2
sections = [
    ("A  CLASSIC", [("p_alvl", "A Level", "LEVEL", 0, 100, 100, U_PCT, None, 0),
                    ("p_pw", "Pulse Width", "PW", 5, 95, 50, U_PCT, None, 0)]),
    ("B  NOISE", [("p_blvl", "B Level", "LEVEL", 0, 100, 100, U_PCT, None, 0),
                  ("p_color", "Noise Color", "PINK", 0, 100, 50, U_PCT, None, 0),
                  ("p_bq", "Noise Q", "Q", 0, 100, 60, U_PCT, None, 0),
                  ("p_bbal", "Noise Filter Bal", "FILT", 0, 100, 70, U_PCT, None, 0)]),
    ("C  DUAL", [("p_clvl", "C Level", "LEVEL", 0, 100, 0, U_PCT, None, 0),
                 ("p_cdet", "C Detune", "DETUNE", 0, 100, 7, U_FLOAT, None, 0),
                 ("p_cint", "C Interval", "INTVL", -24, 24, 0, U_ST, None, 1),
                 ("p_cw2", "C Wave 2", "WAVE 2", 0, 3, 2, U_FLOAT, None, 0),
                 ("p_cbal", "C Balance", "BAL", 0, 100, 50, U_PCT, None, 0)]),
    ("D  SUB", [("p_dlvl", "D Level", "LEVEL", 0, 100, 0, U_PCT, None, 0),
                ("p_dsat", "Sub Saturation", "SAT", 0, 100, 20, U_PCT, None, 0)]),
]
x = CX + 8
sec_x = {}
for title, ds in sections:
    sec_x[title] = x
    comment(title, [x, 11, 40 * len(ds), 12], 7.5, CREAM)
    for g, lo, sh, mn, mx, ini, u, e, it in ds:
        dial(g, lo, sh, mn, mx, ini, u, [x, 23, 39, 48], exp=e, ptype=it)
        x += 40
    panel([x + 1, 14, 1, 70], EDGE)
    x += 3
enum_obj("live.tab", "p_doct", "Sub Octave", "SUB OCT", ["-1", "-2", "-3"], 0, [sec_x["D  SUB"], 74, 80, 14])
assert x <= CX + CW, x
panel([CX + 6, 92, CW - 12, 1], EDGE)
rowb = [
    ("ENVELOPE", [("p_atk", "Attack", "ATK", 1, 3000, 5, U_MS, 3.0, 0),
                  ("p_rel", "Release", "REL", 1, 5000, 250, U_MS, 3.0, 0),
                  ("p_glide", "Slide Amount", "SLIDE", 0, 24, 0, U_ST, None, 0)]),
    ("RATE MEMORY", [("p_rate1", "Rate Memory 1", "R1", 0.05, 20, 0.5, U_HZ, 2.5, 0),
                     ("p_rate2", "Rate Memory 2", "R2", 0.05, 20, 2, U_HZ, 2.5, 0),
                     ("p_rate3", "Rate Memory 3", "R3", 0.05, 20, 6, U_HZ, 2.5, 0)]),
    ("FILTER", [("p_ftrk", "Filter Track", "TRACK", 0, 100, 0, U_PCT, None, 0)]),
    ("FEEDBACK", [("p_fbt", "Feedback Time", "TIME", 1, 60, 12, U_MS, None, 0)]),
    ("MIDI", [("p_velamt", "Velocity Amount", "VEL", 0, 100, 50, U_PCT, None, 0)]),
]
x = CX + 8
for title, ds in rowb:
    sec_x[title] = x
    comment(title, [x, 95, 41 * len(ds) + 20, 12], 7.5, CREAM)
    for g, lo, sh, mn, mx, ini, u, e, it in ds:
        dial(g, lo, sh, mn, mx, ini, u, [x, 107, 40, 48], exp=e, ptype=it)
        x += 41
    if title in ("FILTER", "FEEDBACK", "MIDI"):
        x += 44                    # room for the switch beside the dial
    panel([x + 1, 98, 1, 58], EDGE)
    x += 4
fx = sec_x["FILTER"] + 42
enum_obj("live.tab", "p_fmode", "Filter Mode", "F MODE", ["LP", "BP", "HP"], 0, [fx, 110, 40, 44],
         num_lines_presentation=3)
led_button("p_dist", "Hard Distortion", "HARD", 0, [sec_x["FEEDBACK"] + 42, 122, 40, 18], RED, text_on=[1, 1, 1, 1])
led_button("p_key", "Key Tracking", "KEY", 0, [sec_x["MIDI"] + 42, 122, 40, 18], GREEN)
assert x <= CX + CW + 2, x
_page[0] = 0

# ================================================================== DSP
gen_inner = {
    "fileversion": 1,
    "appversion": {"major": 8, "minor": 6, "revision": 0, "architecture": "x64", "modernui": 1},
    "classnamespace": "dsp.gen",
    "rect": [100, 100, 900, 700],
    "boxes": [
        {"box": {"id": "obj-1", "maxclass": "codebox", "code": code, "fontface": 0, "fontname": "<Monospaced>",
                 "fontsize": 12.0, "numinlets": 2, "numoutlets": 2, "outlettype": ["", ""],
                 "patching_rect": [20, 60, 800, 520]}},
        {"box": {"id": "obj-2", "maxclass": "newobj", "text": "out 1", "numinlets": 1, "numoutlets": 0,
                 "patching_rect": [20, 600, 40, 22]}},
        {"box": {"id": "obj-3", "maxclass": "newobj", "text": "out 2", "numinlets": 1, "numoutlets": 0,
                 "patching_rect": [400, 600, 40, 22]}},
        {"box": {"id": "obj-4", "maxclass": "newobj", "text": "in 1", "numinlets": 0, "numoutlets": 1,
                 "outlettype": [""], "patching_rect": [20, 20, 40, 22]}},
        {"box": {"id": "obj-5", "maxclass": "newobj", "text": "in 2", "numinlets": 0, "numoutlets": 1,
                 "outlettype": [""], "patching_rect": [400, 20, 40, 22]}},
    ],
    "lines": [
        {"patchline": {"source": ["obj-1", 0], "destination": ["obj-2", 0]}},
        {"patchline": {"source": ["obj-1", 1], "destination": ["obj-3", 0]}},
        {"patchline": {"source": ["obj-4", 0], "destination": ["obj-1", 0]}},
        {"patchline": {"source": ["obj-5", 0], "destination": ["obj-1", 1]}},
    ],
}
gen = box("newobj", [600, 1000, 300, 22], text="gen~ @title echolivity_dub_siren", numinlets=2, numoutlets=2,
          outlettype=["signal", "signal"], patcher=gen_inner)
plugout = obj("plugout~", 600, 1060, 2, 0, [])
wire(gen, 0, plugout, 0)
wire(gen, 1, plugout, 1)
wire(gen, 0, meter, 0)

px = 40
for k, (g, oid) in enumerate(params.items()):
    p = obj(f"prepend {g}", 40 + 130 * (k % 10), 560 + 26 * (k // 10))
    wire(oid, 0, p, 0)
    wire(p, 0, gen, 0)

# ---- host transport for bar-locked sync
pph = obj("plugphasor~", 900, 940, 1, 1, ["signal"])
wire(pph, 0, gen, 1)
psy = obj("plugsync~", 1000, 900, 1, 9, ["int", "int", "int", "float", "list", "float", "float", "int", "int"])
pplay = obj("prepend p_play", 1000, 940)
pbeat = obj("prepend p_beats", 1120, 940)
wire(psy, 0, pplay, 0)
wire(psy, 6, pbeat, 0)
wire(pplay, 0, gen, 0)
wire(pbeat, 0, gen, 0)

# ================================================================== triggers
trig_counter = obj("counter", 900, 300, 5, 4, ["int", "", "", "int"])
pt = obj("prepend p_trig", 900, 330)
wire(trig_counter, 0, pt, 0)
wire(pt, 0, gen, 0)

m1, m0 = msg("1", 40, 360), msg("0", 90, 360)
wire(ub, 1, m1, 0)   # ubutton outlet 1: mouse down
wire(ub, 0, m0, 0)   # ubutton outlet 0: mouse up
wire(m1, 0, fire, 0)
wire(m0, 0, fire, 0)
ft = obj("t i i", 40, 420, 1, 2, ["int", "int"])
wire(fire, 0, ft, 0)
fs1 = obj("sel 1", 120, 450, 2, 2, ["bang", ""])
wire(ft, 1, fs1, 0)
wire(fs1, 0, trig_counter, 0)
fpg = obj("prepend p_bgate", 40, 480)
wire(ft, 0, fpg, 0)
wire(fpg, 0, gen, 0)

fl_t = obj("t b b b b", 200, 360, 1, 4, ["bang"] * 4)
wire(flam, 0, fl_t, 0)
fg1, fg0 = msg("p_fgate 1", 200, 450), msg("p_fgate 0", 300, 450)
wire(fg1, 0, gen, 0)
wire(fg0, 0, gen, 0)
wire(fl_t, 3, fg1, 0)
wire(fl_t, 3, trig_counter, 0)
d55, d85, d260 = obj("del 55", 260, 390, 2, 1, ["bang"]), obj("del 85", 320, 390, 2, 1, ["bang"]), \
    obj("del 260", 380, 390, 2, 1, ["bang"])
wire(fl_t, 2, d55, 0)
wire(fl_t, 1, d85, 0)
wire(fl_t, 0, d260, 0)
wire(d55, 0, fg0, 0)
d85t = obj("t b b", 320, 420, 1, 2, ["bang", "bang"])
wire(d85, 0, d85t, 0)
wire(d85t, 1, trig_counter, 0)
wire(d85t, 0, fg1, 0)
wire(d260, 0, fg0, 0)
wire(retrig, 0, trig_counter, 0)

# ================================================================== MIDI: mono note stack, last-note priority
# The held-note list lives in [zl.reg] with a -1 sentinel at the front, so it is never empty.
#   note-on  n v : list = filter(list, n) + n ; send velocity, note, retrigger, gate on
#   note-off n   : list = filter(list, n) ; last = last item of list
#                  last == -1 -> gate off ; otherwise glide back to `last` (no retrigger)
X0 = 1100
nin = obj("notein", X0, 300, 1, 3, ["int", "int", "int"])
npk = obj("pack 0 0", X0, 330, 2, 1)
wire(nin, 0, npk, 0)
wire(nin, 1, npk, 1)
nif = obj("if $i2 > 0 then on $i1 $i2 else off $i1", X0, 360, 2, 1)
wire(npk, 0, nif, 0)
nrt = obj("route on off", X0, 390, 1, 3)
wire(nif, 0, nrt, 0)
reg = obj("zl.reg -1", X0 + 300, 520, 2, 2, ["", ""])
filt = obj("zl.filter", X0 + 300, 550, 2, 2, ["", ""])
gt = obj("gate 2", X0 + 300, 580, 2, 2)
wire(reg, 0, filt, 0)
wire(filt, 0, gt, 1)
# note-on
on_t = obj("t b b b l", X0, 420, 1, 4, ["bang", "bang", "bang", ""])
wire(nrt, 0, on_t, 0)
on_up = obj("unpack 0 0", X0 + 120, 450, 1, 2, ["int", "int"])
wire(on_t, 3, on_up, 0)
nv = obj("/ 127.", X0 + 200, 480, 2, 1, ["float"])
wire(on_up, 1, nv, 0)
npv = obj("prepend p_vel", X0 + 200, 510)
wire(nv, 0, npv, 0)
wire(npv, 0, gen, 0)
on_n = obj("t i i i", X0 + 120, 480, 1, 3, ["int", "int", "int"])
wire(on_up, 0, on_n, 0)
join = obj("zl.join", X0 + 300, 620, 2, 2, ["", ""])
wire(on_n, 2, filt, 1)
wire(on_n, 1, join, 1)
npn = obj("prepend p_note", X0 + 120, 540)
wire(on_n, 0, npn, 0)
wire(npn, 0, gen, 0)
g1 = msg("1", X0 + 60, 470)
wire(on_t, 2, g1, 0)
wire(g1, 0, gt, 0)
wire(on_t, 1, reg, 0)
wire(gt, 0, join, 0)
wire(join, 0, reg, 1)
wire(on_t, 0, trig_counter, 0)
mg1 = msg("p_mgate 1", X0, 600)
wire(on_t, 0, mg1, 0)
wire(mg1, 0, gen, 0)
# note-off
off_t = obj("t b b i", X0 + 500, 420, 1, 3, ["bang", "bang", "int"])
wire(nrt, 1, off_t, 0)
wire(off_t, 2, filt, 1)
g2 = msg("2", X0 + 560, 450)
wire(off_t, 1, g2, 0)
wire(g2, 0, gt, 0)
wire(off_t, 0, reg, 0)
off_l = obj("t l l", X0 + 500, 640, 1, 2, ["", ""])
wire(gt, 1, off_l, 0)
wire(off_l, 1, reg, 1)
ec = obj("zl.ecils 1", X0 + 500, 670, 2, 2, ["", ""])
wire(off_l, 0, ec, 0)
osel = obj("sel -1", X0 + 500, 700, 2, 2, ["bang", ""])
wire(ec, 1, osel, 0)
mg0 = msg("p_mgate 0", X0 + 500, 730)
wire(osel, 0, mg0, 0)
wire(mg0, 0, gen, 0)
fbn = obj("prepend p_note", X0 + 600, 730)
wire(osel, 1, fbn, 0)
wire(fbn, 0, gen, 0)

# ================================================================== pages
tp = obj("thispatcher", 40, 1300, 1, 2, ["", ""])
psel = obj("sel 0 1", 40, 1240, 2, 3, ["bang", "bang", ""])
wire(page_tab, 0, psel, 0)
def q(v):
    return f'"{v}"' if " " in v else v


show1 = ", ".join([f"script show {q(v)}" for v in pages[1]] + [f"script hide {q(v)}" for v in pages[2]])
show2 = ", ".join([f"script hide {q(v)}" for v in pages[1]] + [f"script show {q(v)}" for v in pages[2]])
pm1, pm2 = msg(show1, 40, 1270, 300), msg(show2, 360, 1270, 300)
wire(psel, 0, pm1, 0)
wire(psel, 1, pm2, 0)
wire(pm1, 0, tp, 0)
wire(pm2, 0, tp, 0)

# ================================================================== Live integration
ltd = obj("live.thisdevice", 40, 1000, 1, 3, ["bang", "int", "int"])
ldt = obj("t b b b b b", 40, 1030, 1, 5, ["bang"] * 5)
wire(ltd, 0, ldt, 0)
clr = msg("p_mgate 0, p_bgate 0, p_fgate 0", 40, 1060)
wire(ldt, 4, clr, 0)
wire(clr, 0, gen, 0)
f0 = msg("0", 300, 1060)
wire(ldt, 4, f0, 0)
wire(f0, 0, fire, 0)
rreg = msg("-1", 360, 1060)
wire(ldt, 4, rreg, 0)
wire(rreg, 0, reg, 1)
pth = msg("path live_set", 40, 1100)
wire(ldt, 3, pth, 0)
lp = obj("live.path", 40, 1130, 1, 3, ["", "", ""])
wire(pth, 0, lp, 0)
lo = obj("live.observer @property tempo", 40, 1160, 2, 2, ["", ""])
wire(lp, 0, lo, 1)
rtp = obj("route tempo", 40, 1190, 1, 2)
wire(lo, 0, rtp, 0)
pbpm = obj("prepend p_bpm", 40, 1220)
wire(rtp, 0, pbpm, 0)
wire(rtp, 1, pbpm, 0)
wire(pbpm, 0, gen, 0)
for n, sid in enumerate(send_ids):
    pm = msg(f"path this_device canonical_parent mixer_device sends {n}", 300 + 330 * n, 1100)
    wire(ldt, 2, pm, 0)
    lpp = obj("live.path", 300 + 330 * n, 1130, 1, 3, ["", "", ""])
    wire(pm, 0, lpp, 0)
    sc = obj("/ 100.", 300 + 330 * n, 1160, 2, 1, ["float"])
    wire(sid, 0, sc, 0)
    rem = obj("live.remote~", 300 + 330 * n, 1190, 2, 0, [])
    wire(sc, 0, rem, 0)
    wire(lpp, 0, rem, 1)
    wire(ldt, 1, sid, 0)
for g, oid in params.items():
    wire(ldt, 0, oid, 0)
wire(ldt, 0, page_tab, 0)

# ================================================================== factory presets
order = [g for g in params if g not in ("p_latch", "p_key", "p_velamt")]
pre_sel = obj("sel " + " ".join(str(i + 1) for i in range(len(presets))), 1600, 300, 2, len(presets) + 1,
              ["bang"] * len(presets) + [""])
wire(preset, 0, pre_sel, 0)
unp = obj("unpack " + " ".join(param_meta[g][0] for g in order), 1600, 420, 1, len(order),
          ["float" if param_meta[g][0] == "f" else "int" for g in order], w=900)
for n, pr in enumerate(presets):
    vals = []
    for g in order:
        kind, default = param_meta[g]
        v = pr["p"].get(g, default)
        vals.append(str(int(round(v))) if kind == "i" else repr(float(v)))
    for g in pr["p"]:
        assert g in order, (pr["name"], g)
    m = msg(" ".join(vals), 1600 + 20 * n, 340 + 6 * n)
    wire(pre_sel, n, m, 0)
    wire(m, 0, unp, 0)
for k, g in enumerate(order):
    wire(unp, k, params[g], 0)

# ================================================================== assemble
patcher = {
    "patcher": {
        "fileversion": 1,
        "appversion": {"major": 8, "minor": 6, "revision": 0, "architecture": "x64", "modernui": 1},
        "classnamespace": "box",
        "rect": [60, 80, 1900, 1400],
        "openrect": [0, 0, W, H],
        "bglocked": 0,
        "openinpresentation": 1,
        "default_fontsize": 10.0,
        "default_fontface": 0,
        "default_fontname": "Arial Bold",
        "gridonopen": 1,
        "gridsize": [8.0, 8.0],
        "gridsnaponopen": 1,
        "objectsnaponopen": 1,
        "statusbarvisible": 2,
        "toolbarvisible": 1,
        "devicewidth": float(W),
        "description": "Echolivity Dub Siren - performance dub siren instrument",
        "digest": f"Echolivity Dub Siren {VERSION}",
        "tags": "dub siren reggae sound-system echolivity",
        "boxes": boxes,
        "lines": lines,
        "dependency_cache": [],
        "latency": 23,  # drive oversampling; sub and envelope are delayed to match (v0.2.1)
        "is_mpe": 0,
        "minimum_live_version": "12.0",
        "minimum_max_version": "",
        "platform_compatibility": 0,
        "autosave": 0,
    }
}

# ================================================================== self-checks
ids = {b["box"]["id"]: b["box"] for b in boxes}
for l in lines:
    s, d = l["patchline"]["source"], l["patchline"]["destination"]
    assert s[0] in ids and d[0] in ids, l
    assert s[1] < ids[s[0]].get("numoutlets", 1), ("outlet", ids[s[0]].get("text", ids[s[0]]["maxclass"]), s[1])
    assert d[1] < max(ids[d[0]].get("numinlets", 1), 1), ("inlet", ids[d[0]].get("text", ids[d[0]]["maxclass"]), d[1])
gen_params = set(re.findall(r"^Param (\w+)\(", code, re.M))
sent = set(params) | {"p_trig", "p_bgate", "p_fgate", "p_mgate", "p_note", "p_vel", "p_bpm", "p_beats", "p_play"}
assert sent == gen_params, (sent ^ gen_params)
allvn = {b["box"].get("varname") for b in boxes}
assert all(v in allvn for v in pages[1] + pages[2]), "page list names an object that does not exist"
vn = [b["box"].get("varname") for b in boxes if b["box"].get("varname")]
assert len(vn) == len(set(vn)), "duplicate varnames"
for b in boxes:
    bb = b["box"]
    pr = bb.get("presentation_rect")
    if pr:
        assert pr[0] >= 0 and pr[1] >= 0 and pr[0] + pr[2] <= W + 0.5 and pr[1] + pr[3] <= H + 0.5, \
            (bb.get("varname") or bb.get("text"), pr)

os.makedirs(OUT, exist_ok=True)
js = json.dumps(patcher, indent="\t")
open(os.path.join(OUT, "Echolivity Dub Siren.maxpat"), "w").write(js)
payload = js.encode("utf-8") + b"\n\x00"
amxd = (b"ampf" + struct.pack("<I", 4) + b"iiii" + b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0)
        + b"ptch" + struct.pack("<I", len(payload)) + payload)
open(os.path.join(OUT, "Echolivity Dub Siren.amxd"), "wb").write(amxd)
print(f"boxes {len(boxes)}, lines {len(lines)}, Live parameters {len(long_names)}, presets {len(presets)}, "
      f"page1 {len(pages[1])} / page2 {len(pages[2])} objects, amxd {len(amxd)} bytes")
