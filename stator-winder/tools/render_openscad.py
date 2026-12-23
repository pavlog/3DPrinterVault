"""Render the OpenSCAD split: one STL per part and preview pictures.

Usage: python tools/render_openscad.py [stl] [png] [assembly] [matched]
With no arguments it does the first three. Needs OpenSCAD (2021.01 or newer) on
PATH or in C:\\Program Files\\OpenSCAD.

  stl       openscad/stl/<part>.stl        (full quality, $fn = 128)
  png       <pictures>/openscad/<part>.png   (preview colours, one per part)
  assembly  openscad/assembly.png and <pictures>/openscad/assembly_*.png
  matched   <pictures>/openscad_matched/<part>.png: each part's STL drawn from
            the camera of its SolidCraft pictures (<pictures>/frames/<part>/camera.json)

<pictures> is the folder named in the environment variable STATOR_WINDER_VIDEO,
else stator-winder-work/video in the system's temporary folder: pictures are
not kept in this folder.
"""
import json
import os
import tempfile
import shutil
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EXE = shutil.which("openscad") or r"C:\Program Files\OpenSCAD\openscad.com"
VIDEO = Path(os.environ.get("STATOR_WINDER_VIDEO") or Path(tempfile.gettempdir()) / "stator-winder-work" / "video")
SIZE = "--imgsize=1920,1080"


def run(args):
    t = time.time()
    r = subprocess.run([EXE] + args, capture_output=True, text=True)
    ok = r.returncode == 0
    print("%-6s %6.1fs  %s" % ("ok" if ok else "FAILED", time.time() - t, args[1]), flush=True)
    if not ok:
        print(r.stderr[-600:], flush=True)
    return ok


def main(what):
    parts = sorted((ROOT / "openscad" / "parts").glob("*.scad"))
    if "png" in what:
        out = VIDEO / "openscad"
        out.mkdir(parents=True, exist_ok=True)
        for p in parts:
            run(["-o", str(out / (p.stem + ".png")), SIZE, "--viewall", "--autocenter",
                 "-D", "$fn=64", str(p)])
    if "assembly" in what:
        asm = ROOT / "openscad" / "assembly.scad"
        run(["-o", str(ROOT / "openscad" / "assembly.png"), SIZE, "--viewall", "--autocenter",
             "-D", "$fn=48", "-D", "park_loose_parts=true", str(asm)])
        out = VIDEO / "openscad"
        out.mkdir(parents=True, exist_ok=True)
        run(["-o", str(out / "assembly_as_drawn.png"), SIZE, "--viewall", "--autocenter",
             "-D", "$fn=48", str(asm)])
        run(["-o", str(out / "assembly_parked.png"), SIZE, "--viewall", "--autocenter",
             "-D", "$fn=48", "-D", "park_loose_parts=true", str(asm)])
    if "matched" in what:
        out = VIDEO / "openscad_matched"
        out.mkdir(parents=True, exist_ok=True)
        wrapper = out / "_import.scad"
        wrapper.write_text("f = \"\";\nimport(f);\n")
        for cam_file in sorted((VIDEO / "frames").glob("*/camera.json")):
            name = cam_file.parent.name
            cam = json.loads(cam_file.read_text())
            view = "--camera=" + ",".join("%.4f" % v for v in cam["eye"] + cam["target"])
            if name == "assembly":
                run(["-o", str(out / "assembly.png"), SIZE, view, "--projection=p", "-D", "$fn=48",
                     "-D", "park_loose_parts=true", str(ROOT / "openscad" / "assembly.scad")])
                continue
            stl = ROOT / "openscad" / "stl" / (name + ".stl")
            if stl.exists():
                run(["-o", str(out / (name + ".png")), SIZE, view, "--projection=p",
                     "-D", "f=\"%s\"" % stl.as_posix(), str(wrapper)])
    if "stl" in what:
        out = ROOT / "openscad" / "stl"
        out.mkdir(parents=True, exist_ok=True)
        for p in parts:
            run(["-o", str(out / (p.stem + ".stl")), str(p)])


if __name__ == "__main__":
    main(sys.argv[1:] or ["png", "assembly", "stl"])
