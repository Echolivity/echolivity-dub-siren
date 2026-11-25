#!/usr/bin/env python3
"""Generate the Echolivity Dub Siren Max for Live instrument (.maxpat + .amxd).

Usage: python3 make_device.py dub_siren.genexpr presets.json outdir
"""
import json, struct, sys, os

GEN, PRESETS, OUT = sys.argv[1:4]
VERSION = "0.1.0"
code = open(GEN).read()
presets = json.load(open(PRESETS))["presets"]

boxes, lines = [], []
_id = [0]


def nid():
    _id[0] += 1
    return f"obj-{_id[0]}"


def box(maxclass, rect, pres=None, **kw):
    b = {"id": nid(), "maxclass": maxclass, "patching_rect": rect}
    if pres is not None:
        b["presentation"] = 1
        b["presentation_rect"] = pres
    b.update(kw)
    boxes.append({"box": b})
    return b["id"]


def obj(text, x, y, ins=1, outs=1, otype=None, w=None):
    return box("newobj", [x, y, w or max(40, 7 * len(text) + 10), 22], text=text,
               numinlets=ins, numoutlets=outs, outlettype=otype if otype is not None else [""] * outs)


def msg(text, x, y):
    return box("message", [x, y, max(40, 7 * len(text) + 10), 22], text=text, numinlets=2, numoutlets=1, outlettype=[""])


def comment(text, pres, size=8.0, color=(0.82, 0.76, 0.58, 1.0), bold=False):
    return box("comment", [1400, 900 + len(boxes) * 4, 200, 18], pres, text=text, fontsize=size,
               textcolor=list(color), fontface=1 if bold else 0, numinlets=1, numoutlets=0)


def wire(a, ao, b, bi):
    lines.append({"patchline": {"source": [a, ao], "destination": [b, bi]}})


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


def dial(gen, long, short, mn, mx, init, unit, pres, exp=None, ptype=0):
    assert long not in long_names, long
    long_names.add(long)
    i = box("live.dial", [40 + 60 * (len(params) % 20), 400 + 80 * (len(params) // 20), 44, 48], pres,
            parameter_enable=1, numinlets=1, numoutlets=2, outlettype=["", "float"], varname=long,
            saved_attribute_attributes=valueof(long, short, ptype, mn, mx, init, unit, exp))
    params[gen] = i
    param_meta[gen] = ("i" if ptype == 1 else "f", init)
    return i


def enum_obj(cls, gen, long, short, items, init, pres, **extra):
    assert long not in long_names, long
    long_names.add(long)
    attrs = dict(parameter_enable=1, numinlets=1, varname=long,
                 saved_attribute_attributes=valueof(long, short, 2, 0, len(items) - 1, init, enum=items,
                                                    visibility=extra.pop("visibility", 0)))
    if cls == "live.menu":
        attrs.update(numoutlets=3, outlettype=["", "", "float"])
    elif cls == "live.tab":
        attrs.update(numoutlets=3, outlettype=["", "", "float"], num_lines_presentation=0, num_lines_patching=1)
    elif cls == "live.text":
        attrs.update(numoutlets=2, outlettype=["", ""])
    attrs.update(extra)
    i = box(cls, [40 + 60 * (len(params) % 20), 400 + 80 * (len(params) // 20), 60, 20], pres, **attrs)
    if gen:
        params[gen] = i
        param_meta[gen] = ("i", init)
    return i


def toggle(gen, long, label, init, pres):
    return enum_obj("live.text", gen, long, label, ["off", "on"], init, pres, mode=1, text=label, texton=label)


# ------------------------------------------------------------------ layout
W = 1064
H = 169
# ---- Rasta palette (Ethiopian / Jamaican sound-system red, gold, green on black)
RED = [0.86, 0.11, 0.13, 1.0]
GOLD = [0.99, 0.80, 0.10, 1.0]
GREEN = [0.00, 0.62, 0.25, 1.0]
BLACK = [0.06, 0.06, 0.05, 1.0]
PLATE = [0.12, 0.11, 0.09, 1.0]
INK = [0.95, 0.92, 0.82, 1.0]
RASTA = [RED, GOLD, GREEN]


# Hardware-replica panel (Echolivity family look): black painted faceplate with the rasta
# stripe, plates and trigger bands painted in, image knobs under the transparent live.dial
# graphics (names and values keep their rasta colours). Images: siren_*.png (1x, @2x) next to
# the device, rendered by source/render_panel.py with the shared source/hwpanel.py.
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import hwpanel  # noqa: E402
SPEC = {"prefix": "siren_", "W": 1064, "H": 169, "screws": False, "texture": "painted", "knobs": {},
        "knob_boxes": {}, "paint": [],
        "finish": {"base": (16, 16, 13), "texture": "painted", "legend": (242, 235, 209)}}


def panel(pres, color, rounded=0):
    if any(b["box"]["maxclass"] in ("panel", "fpic") for b in boxes):
        # everything after the full-size backing is painted into the faceplate image
        SPEC["paint"].append((*pres, [round(c * 255) for c in color[:3]], rounded))
        return None
    return box("panel", [1400, 40 + 4 * len(boxes), 100, 50], pres, bgcolor=color, mode=0, background=1,
               numinlets=1, numoutlets=0, border=0, rounded=rounded)


panel([0, 0, W, H], BLACK)      # fallback backing (covered by the faceplate image)
comment("Panel images not found: keep the siren_*.png files next to the .amxd, or Freeze the device in Max.",
        [300, 140, 600, 14], 8.0)
boxes[-1]["box"]["background"] = 1
box("fpic", [1400, 10, 120, 30], [0, 0, W, H], pic=hwpanel.image_name(SPEC, "faceplate"), autofit=0,
    numinlets=1, numoutlets=0, background=1)
# tricolour bands across the top of the panel
for k, c in enumerate(RASTA):
    panel([124, 2 * k, W - 124, 2], c)
panel([124, 7, 628, 55], PLATE, 3)        # main performance row plate
panel([756, 7, 160, 55], PLATE, 3)        # sends plate
panel([920, 7, 142, 55], PLATE, 3)        # sends legend plate
# trigger block: red / gold / green vertical bands behind the controls
for k, c in enumerate(RASTA):
    panel([2 + 40 * k, 2, 40, 165], [c[0] * 0.38, c[1] * 0.38, c[2] * 0.38, 1.0], 0)

# --- main performance row (y 6)
main = [
    ("p_pitch", "Pitch", "PITCH", 30, 4000, 700, U_HZ, 3.0),
    ("p_sweep", "Sweep", "SWEEP", -100, 100, 60, U_PCT, None),
    ("p_rate", "Rate", "RATE", 0.05, 20, 1.2, U_HZ, 2.5),
    ("p_depth", "Depth", "DEPTH", 0, 48, 12, U_ST, None),
    ("p_wobble", "Wobble", "WOBBLE", 0, 100, 5, U_PCT, None),
    ("p_wave", "Wave", "WAVE", 0, 3, 0, U_FLOAT, None),
    ("p_mix", "Mix", "MIX", 0, 100, 0, U_PCT, None),
    ("p_cutoff", "Filter", "FILTER", 40, 18000, 6000, U_HZ, 3.0),
    ("p_res", "Resonance", "RESO", 0, 100, 20, U_PCT, None),
    ("p_drive", "Drive", "DRIVE", 0, 100, 15, U_PCT, None),
    ("p_fb", "Feedback", "FEEDBK", 0, 100, 0, U_PCT, None),
    ("p_level", "Level", "LEVEL", -70, 6, -6, U_DB, None),
]
for n, (g, lo, sh, mn, mx, ini, u, e) in enumerate(main):
    dial(g, lo, sh, mn, mx, ini, u, [128 + 52 * n, 8, 50, 52], exp=e)

# --- sends (to the track's own Live sends)
send_ids = []
for n, (lo, sh) in enumerate([("Send Dub Delay", "DLY>A"), ("Send Spring", "SPRG>B"), ("Send FX", "FX>C")]):
    long_names.add(lo)
    i = box("live.dial", [700 + 60 * n, 640, 44, 48], [760 + 52 * n, 8, 50, 52], parameter_enable=1,
            numinlets=1, numoutlets=2, outlettype=["", "float"], varname=lo,
            saved_attribute_attributes=valueof(lo, sh, 0, 0, 100, 0, U_PCT))
    send_ids.append(i)
comment("TRACK SENDS", [924, 9, 132, 14], 8.0, color=GOLD, bold=True)
comment("A: dub delay return", [924, 23, 132, 12], 7.5, color=RED)
comment("B: Fisher spring return", [924, 35, 132, 12], 7.5, color=GOLD)
comment("C: external FX return", [924, 47, 132, 12], 7.5, color=GREEN)

# --- row 2: engine and modulation detail (y 78)
sections = [
    ("A CLASSIC", [("p_alvl", "A Level", "A LVL", 0, 100, 100, U_PCT, None, 0),
                   ("p_pw", "Pulse Width", "PW", 5, 95, 50, U_PCT, None, 0)]),
    ("B NOISE", [("p_blvl", "B Level", "B LVL", 0, 100, 100, U_PCT, None, 0),
                 ("p_color", "Noise Color", "PINK", 0, 100, 50, U_PCT, None, 0),
                 ("p_bq", "Noise Q", "B Q", 0, 100, 60, U_PCT, None, 0),
                 ("p_bbal", "Noise Filter Bal", "B BAL", 0, 100, 70, U_PCT, None, 0)]),
    ("C DUAL", [("p_clvl", "C Level", "C LVL", 0, 100, 0, U_PCT, None, 0),
                ("p_cdet", "C Detune", "DETUNE", 0, 100, 7, U_FLOAT, None, 0),
                ("p_cint", "C Interval", "INTVL", -24, 24, 0, U_ST, None, 1),
                ("p_cw2", "C Wave 2", "WAVE 2", 0, 3, 2, U_FLOAT, None, 0),
                ("p_cbal", "C Balance", "C BAL", 0, 100, 50, U_PCT, None, 0)]),
    ("D SUB", [("p_dlvl", "D Level", "D LVL", 0, 100, 0, U_PCT, None, 0),
               ("p_dsat", "Sub Saturation", "SAT", 0, 100, 20, U_PCT, None, 0)]),
    ("MOD", [("p_glide", "Slide Amount", "SLIDE", 0, 24, 0, U_ST, None, 0),
             ("p_atk", "Attack", "ATK", 1, 3000, 5, U_MS, 3.0, 0),
             ("p_rel", "Release", "REL", 1, 5000, 250, U_MS, 3.0, 0),
             ("p_rate1", "Rate Memory 1", "RATE 1", 0.05, 20, 0.5, U_HZ, 2.5, 0),
             ("p_rate2", "Rate Memory 2", "RATE 2", 0.05, 20, 2, U_HZ, 2.5, 0),
             ("p_rate3", "Rate Memory 3", "RATE 3", 0.05, 20, 6, U_HZ, 2.5, 0)]),
    ("FILT", [("p_ftrk", "Filter Track", "TRACK", 0, 100, 0, U_PCT, None, 0)]),
    ("FBK", [("p_fbt", "Feedback Time", "FB TIME", 1, 60, 12, U_MS, None, 0)]),
    ("MIDI", [("p_velamt", "Velocity Amount", "VEL", 0, 100, 50, U_PCT, None, 0)]),
]
x = 128
sec_x = {}
sec_color = {}
for si, (title, ds) in enumerate(sections):
    sec_x[title] = x
    sec_color[title] = RASTA[si % 3]
    comment(title, [x, 64, 40 * len(ds), 13], 8.0, color=RASTA[si % 3], bold=True)
    for g, lo, sh, mn, mx, ini, u, e, it in ds:
        dial(g, lo, sh, mn, mx, ini, u, [x, 78, 40, 48], exp=e, ptype=it)
        x += 40
    x += 6
assert x <= W, x

# --- row 3/4 switches (y 130 / 148)
enum_obj("live.tab", "p_doct", "Sub Octave", "SUB OCT", ["-1", "-2", "-3"], 0, [sec_x["D SUB"], 130, 78, 16])
mx0 = sec_x["MOD"]
enum_obj("live.menu", "p_shape", "LFO Shape", "SHAPE",
         ["Sine", "Triangle", "Ramp Up", "Ramp Down", "Square", "Spin-Up", "Bounce", "S&H"], 0, [mx0, 130, 66, 16])
toggle("p_sync", "Tempo Sync", "SYNC", 0, [mx0 + 68, 130, 36, 16])
enum_obj("live.menu", "p_div", "Sync Division", "DIV",
         ["1/32", "1/16T", "1/16", "1/8T", "1/8", "1/4T", "1/4", "1/2", "1 bar", "2 bars", "4 bars"], 6, [mx0 + 106, 130, 56, 16])
toggle("p_rtrg", "LFO Retrigger", "RTRG", 1, [mx0 + 164, 130, 74, 16])
enum_obj("live.tab", "p_rsel", "Rate Select", "RATE SEL", ["KNOB", "R1", "R2", "R3"], 0, [mx0, 148, 238, 16])
enum_obj("live.tab", "p_fmode", "Filter Mode", "F MODE", ["LP", "BP", "HP"], 0, [sec_x["FILT"], 130, 40, 34],
         num_lines_presentation=3)
toggle("p_dist", "Hard Distortion", "HARD", 0, [sec_x["FBK"], 130, 40, 16])
toggle("p_key", "Key Tracking", "KEY", 0, [sec_x["MIDI"], 130, 40, 16])
comment(f"ECHOLIVITY DUB SIREN  v{VERSION}  -  Stage A prototype", [sec_x["A CLASSIC"], 134, 300, 14], 8.5,
        color=GOLD, bold=True)
comment("Less interface. More attitude. More dub.", [sec_x["A CLASSIC"], 149, 300, 13], 7.5, color=GREEN)

# --- trigger block (left)
fire = enum_obj("live.text", None, "Fire", "FIRE", ["off", "on"], 0, [6, 6, 56, 46], mode=1, text="FIRE", texton="FIRE")
ub = box("ubutton", [40, 300, 56, 46], [6, 6, 56, 46], numinlets=1, numoutlets=4,
         outlettype=["bang", "bang", "", "int"], handoff="", hltcolor=[1, 1, 1, 0.0])
toggle("p_latch", "On Latch", "ON/OFF", 0, [66, 6, 52, 21])
flam = enum_obj("live.text", None, "Flam", "FLAM", ["off", "on"], 0, [66, 31, 52, 21], mode=0, text="FLAM", texton="FLAM")
retrig = enum_obj("live.text", None, "Retrigger", "RETRIG", ["off", "on"], 0, [6, 56, 56, 18], mode=0, text="RETRIG", texton="RETRIG")
enum_obj("live.tab", "p_slide", "Slide Direction", "SLIDE DIR", ["UP", "OFF", "DN"], 1, [66, 56, 52, 18])
enum_obj("live.menu", "p_mode", "Mode", "MODE", ["Manual", "Auto Sweep", "One-Shot", "Random", "Rhythmic", "Drone"], 1,
         [6, 78, 112, 17])
preset = enum_obj("live.menu", None, "Factory Preset", "PRESET", ["- preset -"] + [p["name"] for p in presets], 0,
                  [6, 99, 112, 17], visibility=2)
enum_obj("live.tab", "p_oct", "Octave", "OCT", ["-1", "0", "+1", "+2"], 1, [6, 120, 112, 17])
meter = box("live.meter~", [300, 760, 112, 10], [6, 142, 112, 8], numinlets=1, numoutlets=1, outlettype=["list"])

# ------------------------------------------------------------------ DSP
gen_inner = {
    "fileversion": 1,
    "appversion": {"major": 8, "minor": 6, "revision": 0, "architecture": "x64", "modernui": 1},
    "classnamespace": "dsp.gen",
    "rect": [100, 100, 900, 700],
    "boxes": [
        {"box": {"id": "obj-1", "maxclass": "codebox", "code": code, "fontface": 0, "fontname": "<Monospaced>",
                 "fontsize": 12.0, "numinlets": 0, "numoutlets": 2, "outlettype": ["", ""],
                 "patching_rect": [20, 20, 800, 560]}},
        {"box": {"id": "obj-2", "maxclass": "newobj", "text": "out 1", "numinlets": 1, "numoutlets": 0,
                 "patching_rect": [20, 600, 40, 22]}},
        {"box": {"id": "obj-3", "maxclass": "newobj", "text": "out 2", "numinlets": 1, "numoutlets": 0,
                 "patching_rect": [400, 600, 40, 22]}},
    ],
    "lines": [
        {"patchline": {"source": ["obj-1", 0], "destination": ["obj-2", 0]}},
        {"patchline": {"source": ["obj-1", 1], "destination": ["obj-3", 0]}},
    ],
}
gen = box("newobj", [600, 1000, 300, 22], text="gen~ @title echolivity_dub_siren", numinlets=1, numoutlets=2,
          outlettype=["signal", "signal"], patcher=gen_inner)
plugout = obj("plugout~", 600, 1060, 2, 0, [])
wire(gen, 0, plugout, 0)
wire(gen, 1, plugout, 1)
wire(gen, 0, meter, 0)

# every sound parameter -> [prepend p_x] -> gen~
px = 40
for g, oid in params.items():
    p = obj(f"prepend {g}", px, 520 + (len(lines) % 6) * 26, 1, 1)
    wire(oid, 0, p, 0)
    wire(p, 0, gen, 0)
    px = 40 + (px + 130) % 1500

# ------------------------------------------------------------------ triggers
trig_counter = obj("counter", 900, 300, 5, 4, ["int", "", "", "int"])
pt = obj("prepend p_trig", 900, 330)
wire(trig_counter, 0, pt, 0)
wire(pt, 0, gen, 0)

# FIRE: parameter toggle (momentary when MIDI-mapped) + ubutton overlay for mouse momentary
m1, m0 = msg("1", 40, 360), msg("0", 90, 360)
wire(ub, 1, m1, 0)   # ubutton outlet 1: mouse down
wire(ub, 0, m0, 0)   # ubutton outlet 0: mouse up
wire(m1, 0, fire, 0)
wire(m0, 0, fire, 0)
ft = obj("t i i", 40, 420, 1, 2)
wire(fire, 0, ft, 0)
fs1 = obj("sel 1", 120, 450, 2, 2, ["bang", ""])
wire(ft, 1, fs1, 0)
wire(fs1, 0, trig_counter, 0)
fpg = obj("prepend p_bgate", 40, 480)
wire(ft, 0, fpg, 0)
wire(fpg, 0, gen, 0)

# FLAM: two quick hits (on 0-55 ms, on 85-260 ms)
fl_t = obj("t b b b b", 200, 360, 1, 4, ["bang"] * 4)
wire(flam, 0, fl_t, 0)
fg1, fg0 = msg("p_fgate 1", 200, 450), msg("p_fgate 0", 300, 450)
wire(fg1, 0, gen, 0)
wire(fg0, 0, gen, 0)
wire(fl_t, 3, fg1, 0)
wire(fl_t, 3, trig_counter, 0)
d55 = obj("del 55", 260, 390, 2, 1, ["bang"])
d85 = obj("del 85", 320, 390, 2, 1, ["bang"])
d260 = obj("del 260", 380, 390, 2, 1, ["bang"])
wire(fl_t, 2, d55, 0)
wire(fl_t, 1, d85, 0)
wire(fl_t, 0, d260, 0)
wire(d55, 0, fg0, 0)
d85t = obj("t b b", 320, 420, 1, 2, ["bang", "bang"])
wire(d85, 0, d85t, 0)
wire(d85t, 1, trig_counter, 0)
wire(d85t, 0, fg1, 0)
wire(d260, 0, fg0, 0)

# RETRIG: restart modulation without touching the gate
wire(retrig, 0, trig_counter, 0)

# ------------------------------------------------------------------ MIDI (mono, last-note)
nin = obj("notein", 1100, 300, 1, 3, ["int", "int", "int"])
npk = obj("pack 0 0", 1100, 330, 2, 1)
wire(nin, 0, npk, 0)
wire(nin, 1, npk, 1)
nif = obj("if $i2 > 0 then on $i1 $i2 else off $i1", 1100, 360, 2, 1)
wire(npk, 0, nif, 0)
nrt = obj("route on off", 1100, 390, 1, 3)
wire(nif, 0, nrt, 0)
non = obj("t b b l", 1100, 420, 1, 3, ["bang", "bang", ""])
wire(nrt, 0, non, 0)
nup = obj("unpack 0 0", 1180, 450, 1, 2, ["int", "int"])
wire(non, 2, nup, 0)
nv = obj("/ 127.", 1240, 480, 2, 1, ["float"])
wire(nup, 1, nv, 0)
npv = obj("prepend p_vel", 1240, 510)
wire(nv, 0, npv, 0)
wire(npv, 0, gen, 0)
nti = obj("t i i", 1180, 480, 1, 2, ["int", "int"])
wire(nup, 0, nti, 0)
neq = obj("== -1", 1100, 540, 2, 1, ["int"])
wire(nti, 1, neq, 1)      # remember the sounding note
npn = obj("prepend p_note", 1180, 510)
wire(nti, 0, npn, 0)
wire(npn, 0, gen, 0)
wire(non, 1, trig_counter, 0)
mg1 = msg("p_mgate 1", 1100, 600)
wire(non, 0, mg1, 0)
wire(mg1, 0, gen, 0)
wire(nrt, 1, neq, 0)      # note-off pitch compared with the sounding note
nsel = obj("sel 1", 1100, 570, 2, 2, ["bang", ""])
wire(neq, 0, nsel, 0)
mg0 = msg("p_mgate 0", 1200, 600)
wire(nsel, 0, mg0, 0)
wire(mg0, 0, gen, 0)

# ------------------------------------------------------------------ Live integration
ltd = obj("live.thisdevice", 40, 1000, 1, 3, ["bang", "int", "int"])
ldt = obj("t b b b b b", 40, 1030, 1, 5, ["bang"] * 5)
wire(ltd, 0, ldt, 0)
# (a) clear gates, release FIRE
clr = msg("p_mgate 0, p_bgate 0, p_fgate 0", 40, 1060)
wire(ldt, 4, clr, 0)
wire(clr, 0, gen, 0)
f0 = msg("0", 300, 1060)
wire(ldt, 4, f0, 0)
wire(f0, 0, fire, 0)
# (b) host tempo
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
# (c) sends: control this track's Send A/B/C via live.remote~ (no undo spam, sample-accurate)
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
    wire(ldt, 1, sid, 0)   # re-send stored value once the path exists
# (d) push every stored parameter value into gen~ once Live has restored them
for g, oid in params.items():
    wire(ldt, 0, oid, 0)

# ------------------------------------------------------------------ factory presets
order = [g for g in params if g not in ("p_latch", "p_key", "p_velamt")]
pre_sel = obj("sel " + " ".join(str(i + 1) for i in range(len(presets))), 1400, 300, 2, len(presets) + 1,
              ["bang"] * len(presets) + [""])
wire(preset, 0, pre_sel, 0)
unp = obj("unpack " + " ".join(param_meta[g][0] for g in order), 1400, 420, 1, len(order),
          ["float" if param_meta[g][0] == "f" else "int" for g in order], w=900)
for n, pr in enumerate(presets):
    vals = []
    for g in order:
        kind, default = param_meta[g]
        v = pr["p"].get(g, default)
        vals.append(str(int(round(v))) if kind == "i" else repr(float(v)))
    for g in pr["p"]:
        assert g in order, (pr["name"], g)
    m = msg(" ".join(vals), 1400 + 20 * n, 340 + 6 * n)
    wire(pre_sel, n, m, 0)
    wire(m, 0, unp, 0)
for k, g in enumerate(order):
    wire(unp, k, params[g], 0)

# ------------------------------------------------------------------ Rasta styling pass
def dial_colors(c):
    return dict(activedialcolor=c, activeneedlecolor=INK, needlecolor=INK, dialcolor=[0.25, 0.24, 0.21, 1.0],
                textcolor=INK, activefgdialcolor=c)


row2_owner = {}
for title, ds in sections:
    for d in ds:
        row2_owner[d[0]] = title
main_order = [m[0] for m in main]
for b in boxes:
    bb = b["box"]
    mc = bb["maxclass"]
    gname = next((g for g, oid in params.items() if oid == bb["id"]), None)
    if mc == "live.dial":
        if gname in main_order:
            c = RASTA[main_order.index(gname) % 3]
        elif gname in row2_owner:
            c = sec_color[row2_owner[gname]]
        else:
            c = RASTA[send_ids.index(bb["id"])]
        bb.update(dial_colors(c))
    elif mc in ("live.tab", "live.menu"):
        bb.update(bgcolor=PLATE, activebgcolor=PLATE, bgoncolor=GOLD, activebgoncolor=GOLD,
                  textcolor=INK, textoncolor=BLACK, bordercolor=[0.35, 0.33, 0.28, 1.0], focusbordercolor=GOLD,
                  tricolor=GOLD)
    elif mc == "live.text":
        on = {"Fire": RED, "On Latch": GREEN, "Flam": GOLD, "Retrigger": GREEN}.get(bb.get("varname"), GOLD)
        off = PLATE if bb.get("varname") not in ("Fire",) else [0.45, 0.06, 0.07, 1.0]
        bb.update(bgcolor=off, activebgcolor=off, bgoncolor=on, activebgoncolor=on, textcolor=INK,
                  textoncolor=BLACK if on is GOLD else INK, bordercolor=on, focusbordercolor=GOLD)
    elif mc == "live.meter~":
        bb.update(coldcolor=GREEN, warmcolor=GOLD, hotcolor=RED, overloadcolor=RED, offcolor=PLATE)

# ------------------------------------------------------------------ hardware panel: image knobs
def _knob_pass():
    for b in list(boxes):
        bb = b["box"]
        if bb["maxclass"] != "live.dial":
            continue
        x, y, w, h = bb["presentation_rect"]
        va = bb["saved_attribute_attributes"]["valueof"]
        kb = int(max(22, min(w - 4, h - 24))) // 2 * 2
        kind = f"k{kb}"
        SPEC["knob_boxes"][kind] = kb
        key = bb["varname"]
        SPEC["knobs"][key] = {"cx": x + w / 2, "cy": y + h / 2 + 2, "kind": kind, "scale": "none"}
        # dial name/value keep the dial's colour; knob graphics become transparent
        col = bb.get("activedialcolor", INK)
        for c in ("activedialcolor", "dialcolor", "needlecolor", "activeneedlecolor", "activefgdialcolor"):
            bb[c] = hwpanel.CLEAR
        bb["textcolor"] = col
        bb["triangle"] = 0
        pid = nid()
        pic = {"box": {**hwpanel.fpic_box(pid, hwpanel.image_name(SPEC, "knob", key), hwpanel.rect(SPEC, "knob", key),
                                          (1500, 40 + 26 * len(SPEC["knobs"])))}}
        boxes.insert(boxes.index(b), pic)
        fr = obj("expr " + hwpanel.knob_frame_expr(kb, va["parameter_mmin"], va["parameter_mmax"],
                                                   va.get("parameter_exponent", 1.0)), 1560, 40 + 26 * len(SPEC["knobs"]), w=300)
        of = obj("prepend offset 0", 1880, 40 + 26 * len(SPEC["knobs"]), w=110)
        wire(bb["id"], 0, fr, 0); wire(fr, 0, of, 0); wire(of, 0, pid, 0)


_knob_pass()

# ------------------------------------------------------------------ assemble
patcher = {
    "patcher": {
        "fileversion": 1,
        "appversion": {"major": 8, "minor": 6, "revision": 0, "architecture": "x64", "modernui": 1},
        "classnamespace": "box",
        "rect": [60, 80, 1700, 1300],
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
        "dependency_cache": [{"name": n, "type": "PNG", "implicit": 1} for n in
                             sorted({b["box"]["pic"] for b in boxes if b["box"]["maxclass"] == "fpic"})] +
                            [{"name": n.replace(".png", "@2x.png"), "type": "PNG", "implicit": 1} for n in
                             sorted({b["box"]["pic"] for b in boxes if b["box"]["maxclass"] == "fpic"})],
        "latency": 0,
        "is_mpe": 0,
        "minimum_live_version": "12.0",
        "minimum_max_version": "",
        "platform_compatibility": 0,
        "autosave": 0,
    }
}

# ------------------------------------------------------------------ self-checks
ids = {b["box"]["id"]: b["box"] for b in boxes}
for l in lines:
    s, d = l["patchline"]["source"], l["patchline"]["destination"]
    assert s[0] in ids and d[0] in ids, l
    assert s[1] < ids[s[0]].get("numoutlets", 1), ("outlet", ids[s[0]].get("text", ids[s[0]]["maxclass"]), s[1])
    assert d[1] < max(ids[d[0]].get("numinlets", 1), 1), ("inlet", ids[d[0]].get("text", ids[d[0]]["maxclass"]), d[1])
import re
gen_params = set(re.findall(r"^Param (\w+)\(", code, re.M))
sent = set(params) | {"p_trig", "p_bgate", "p_fgate", "p_mgate", "p_note", "p_vel", "p_bpm"}
assert sent == gen_params, (sent ^ gen_params)
for b in boxes:
    bb = b["box"]
    pr = bb.get("presentation_rect")
    if pr:
        assert pr[0] + pr[2] <= W + 0.5 and pr[1] + pr[3] <= H + 0.5, (bb.get("varname") or bb.get("text"), pr)

os.makedirs(OUT, exist_ok=True)
js = json.dumps(patcher, indent="\t")
open(os.path.join(OUT, "Echolivity Dub Siren.maxpat"), "w").write(js)
payload = js.encode("utf-8") + b"\n\x00"
amxd = (b"ampf" + struct.pack("<I", 4) + b"iiii" + b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0)
        + b"ptch" + struct.pack("<I", len(payload)) + payload)
open(os.path.join(OUT, "Echolivity Dub Siren.amxd"), "wb").write(amxd)
print(f"boxes {len(boxes)}, lines {len(lines)}, Live parameters {len(long_names)}, presets {len(presets)}, "
      f"preset fields {len(order)}, amxd {len(amxd)} bytes")
