"""Render the hardware-replica panel images (siren_*.png, 1x and @2x) into the repository
root, next to the device. Deterministic; needs numpy, scipy, Pillow. Re-run after layout
changes, then rebuild the device.   python3 source/render_panel.py"""
import os, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import hwpanel
ns = {"__name__": "panelspec", "__file__": os.path.join(HERE, "make_device.py")}
sys.argv = ["make_device.py", os.path.join(HERE, "dub_siren.genexpr"), os.path.join(HERE, "presets.json"),
            tempfile.mkdtemp()]
exec(compile(open(os.path.join(HERE, "make_device.py")).read(), "make_device.py", "exec"), ns)
print("\n".join(hwpanel.render(ns["SPEC"], ROOT)))
