#!/usr/bin/env python3
"""Event-level simulation of the MIDI note-stack section of the generated patch.

It interprets the objects used there (notein, pack, if, route, t, unpack, /,
prepend, message, sel, zl.reg, zl.filter, zl.join, zl.ecils, gate, counter)
with Max's usual rules: left inlet hot, others cold; trigger/unpack/zl outlets
fire right to left. Messages reaching gen~ are recorded.
This checks the WIRING the generator produces, using the object behaviour as
documented by Cycling '74. It is not Max.
Usage: maxgraph_midi_test.py device.maxpat
"""
import json, re, sys

pat = json.load(open(sys.argv[1]))["patcher"]
B = {b["box"]["id"]: b["box"] for b in pat["boxes"]}
OUT = {}
for l in pat["lines"]:
    s, d = l["patchline"]["source"], l["patchline"]["destination"]
    OUT.setdefault((s[0], s[1]), []).append((d[0], d[1]))
gen_id = next(i for i, b in B.items() if b.get("text", "").startswith("gen~"))
notein = next(i for i, b in B.items() if b.get("text") == "notein")
state, log = {}, []


def text(i):
    return B[i].get("text", "")


def emit(i, outlet, val):
    for d, inl in OUT.get((i, outlet), []):
        recv(d, inl, val)


def as_list(v):
    return list(v) if isinstance(v, list) else [v]


def recv(i, inl, val):
    b = B[i]
    if i == gen_id:
        if inl == 0:
            log.append(tuple(as_list(val)))
        return
    t = text(i)
    w = t.split()
    st = state.setdefault(i, {})
    mc = b["maxclass"]
    if mc == "message":
        if inl == 0:
            for part in t.split(","):
                part = part.strip().split()
                emit(i, 0, [int(x) if re.fullmatch(r"-?\d+", x) else x for x in part] if len(part) > 1 else
                     (int(part[0]) if re.fullmatch(r"-?\d+", part[0]) else part[0]))
        return
    if mc in ("live.dial", "live.text", "live.tab", "live.menu", "live.meter~", "ubutton", "live.remote~"):
        return  # not part of the MIDI path
    op = w[0]
    if op == "pack":
        st.setdefault("v", [0, 0])
        st["v"][inl] = val
        if inl == 0:
            emit(i, 0, list(st["v"]))
    elif op == "if":  # "if $i2 > 0 then on $i1 $i2 else off $i1"
        a, v = val
        emit(i, 0, ["on", a, v] if v > 0 else ["off", a])
    elif op == "route":
        sel = w[1:]
        v = as_list(val)
        if v[0] in sel:
            rest = v[1:]
            emit(i, sel.index(v[0]), rest if len(rest) > 1 else rest[0])
        else:
            emit(i, len(sel), val)
    elif op == "t":
        kinds = w[1:]
        for k in range(len(kinds) - 1, -1, -1):
            emit(i, k, "bang" if kinds[k] == "b" else val)
    elif op == "unpack":
        v = as_list(val)
        for k in range(len(w) - 2, -1, -1):
            emit(i, k, v[k])
    elif op == "/":
        if inl == 0:
            emit(i, 0, val / float(w[1]))
    elif op == "prepend":
        emit(i, 0, [w[1]] + as_list(val))
    elif op == "sel":
        if inl == 0:
            m = [int(x) for x in w[1:]]
            if val in m:
                emit(i, m.index(val), "bang")
            else:
                emit(i, len(m), val)
    elif op == "zl.reg":
        st.setdefault("v", [int(x) for x in w[1:]])
        if inl == 1:
            st["v"] = as_list(val)
        elif val == "bang":
            emit(i, 0, list(st["v"]))
        else:
            st["v"] = as_list(val)
            emit(i, 0, list(st["v"]))
    elif op == "zl.filter":
        if inl == 1:
            st["f"] = as_list(val)
        else:
            out = [x for x in as_list(val) if x not in st.get("f", [])]
            emit(i, 0, out if len(out) != 1 else out[0])
    elif op == "zl.join":
        if inl == 1:
            st["r"] = as_list(val)
        else:
            emit(i, 0, as_list(val) + st.get("r", []))
    elif op == "zl.ecils":
        n = int(w[1])
        v = as_list(val)
        right, left = v[-n:], v[:-n]
        emit(i, 1, right if len(right) != 1 else right[0])
        if left:
            emit(i, 0, left if len(left) != 1 else left[0])
    elif op == "gate":
        if inl == 0:
            st["c"] = val
        elif st.get("c", 0) >= 1:
            emit(i, st["c"] - 1, val)
    elif op == "counter":
        st["n"] = st.get("n", -1) + 1
        emit(i, 0, st["n"])
    elif op in ("plugout~", "thispatcher", "live.thisdevice", "live.path", "live.observer", "del", "plugsync~",
                "plugphasor~"):
        return
    else:
        raise RuntimeError(f"unmodelled object: {t}")


def note(n, v):
    # notein outputs right to left: channel, velocity, pitch
    emit(notein, 1, v)
    emit(notein, 0, n)


def run(events):
    log.clear()
    gate, cur, trig = 0, None, 0
    for e in events:
        note(*e)
    for m in log:
        if m[0] == "p_mgate":
            gate = m[1]
        elif m[0] == "p_note":
            cur = m[1]
        elif m[0] == "p_trig":
            trig += 1
    return gate, cur, trig


fails = 0


def case(name, events, exp_gate, exp_note, exp_trig=None):
    global fails
    state.clear()
    g, n, t = run(events)
    ok = g == exp_gate and (exp_note is None or n == exp_note) and (exp_trig is None or t == exp_trig)
    fails += not ok
    print(f"{'PASS' if ok else 'FAIL'}  {name}: gate {g}, note {n}, retriggers {t}")


print("## T14 MIDI note stack (event-level simulation of the generated patch wiring)")
case("single note on/off", [(60, 100), (60, 0)], 0, 60, 1)
case("legato A->B, release A first: B keeps sounding", [(60, 100), (64, 100), (60, 0)], 1, 64, 2)
case("legato A->B, release B: falls back to A, no retrigger", [(60, 100), (64, 100), (64, 0)], 1, 60, 2)
case("three held, release top two in turn: back to first", [(60, 90), (64, 90), (67, 90), (67, 0), (64, 0)], 1, 60, 3)
case("release all in any order: silence", [(60, 90), (64, 90), (67, 90), (64, 0), (60, 0), (67, 0)], 0, None, 3)
case("same key twice then one release", [(60, 90), (60, 90), (60, 0)], 0, 60, 2)
case("note-off for a key never pressed is ignored", [(60, 90), (62, 0)], 1, 60, 1)
case("trill 100 times then release both: silence", [(60, 90)] + [(62 if k % 2 else 64, 90) for k in range(100)]
     + [(64, 0), (62, 0), (60, 0)], 0, None, 101)
st = None
for k, b in B.items():
    if b.get("text", "").startswith("zl.reg"):
        st = state.get(k, {}).get("v")
print(f"INFO  held-note list after last case: {st} (expected [-1])")
fails += st != [-1]
print("SUMMARY:", "all checks passed" if not fails else f"{fails} check(s) failed")
sys.exit(1 if fails else 0)
