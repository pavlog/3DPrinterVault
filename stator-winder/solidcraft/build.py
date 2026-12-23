"""Rebuild the stator winder parts in SolidCraft and check them against OpenSCAD.

    python solidcraft/build.py                 build, export and check every part
    python solidcraft/build.py NAME [NAME...]  only these parts
    python solidcraft/build.py --frames NAME   also draw a picture after each feature
    python solidcraft/build.py --frames-only   only the pictures, of parts already built

For each part defined in parts.py this writes
    solidcraft/scripts/<part>.json   the SolidCraft command script (the source)
    solidcraft/parts/<part>.sc       the native design, with its parameters
    solidcraft/step/<part>.step      and  solidcraft/3mf/<part>.3mf
and checks the result against the OpenSCAD original:
    - bounding box and volume against openscad/stl/<part>.stl
    - thousands of random points classified inside/outside by SolidCraft and
      by tools/scad_eval.py, which evaluates the OpenSCAD source itself
The table goes to solidcraft/verification.md.

Scratch files and pictures are kept out of this folder: they go to the
system's temporary folder (stator-winder-work), the pictures to the folder
named in the environment variable STATOR_WINDER_VIDEO when it is set.

Needs solidcraft-cli (0.70 or newer) on PATH or in C:\\Program Files\\SolidCraft,
and numpy.
"""
import json
import math
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

sys.dont_write_bytecode = True      # no __pycache__ folders beside the sources

import numpy as np

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(HERE / "tools"))
import scad_eval  # noqa: E402

WORK = Path(tempfile.gettempdir()) / "stator-winder-work"
WORK.mkdir(exist_ok=True)
VIDEO = Path(os.environ.get("STATOR_WINDER_VIDEO") or WORK / "video")

CLI = shutil.which("solidcraft-cli") or r"C:\Program Files\SolidCraft\solidcraft-cli.exe"

# Parameters shared by all parts. The first five are the variables of the
# OpenSCAD file; the rest give names to numbers it repeats.
GLOBALS = {
    "bottom": ("40 mm", "top rod axis down to the bottom rod axis"),
    "bottomAxis": ("27.5 mm", "top rod axis down to the X screw axis"),
    "topRodsDist": ("30 mm", "top rods: distance from the centre line"),
    "bottomRodsDist": ("35 mm", "bottom rods: distance from the centre line"),
    "motorOffset": ("10 mm", "sideways shift of the stator motor"),
    "rod_d": ("3.175 mm", "guide rod diameter (1/8 in)"),
    "nema17_w": ("42 mm", "NEMA17 frame width"),
    "nema17_holes": ("31 mm", "NEMA17 mounting hole spacing"),
    "nema14_holes": ("26 mm", "NEMA14 mounting hole spacing"),
    "carriage_x0": ("11 mm", "front edge of the X carriage plate"),
    "z_motor_x": ("carriage_x0 + nema17_w/2", "X of the Z motor axis"),
    "z_rod_dx": ("nema17_w/2 - 5", "vertical rods: distance from the Z motor axis"),
}

IDENT = re.compile(r"[A-Za-z_][A-Za-z_0-9]*")

# Colours the OpenSCAD file gives its parts; the rest are OpenSCAD's default yellow.
COLOURS = {"back_stand": "#2e8b3d", "back_rod_clamp": "#d0342c", "front_rod_clamp": "#d0342c",
           "stator_motor_mount": "#f28c28", "head_mount": "#2a52be"}
DEFAULT_COLOUR = "#f2c53d"


def numeric(expr, table):
    """Value in mm of a parameter expression."""
    if isinstance(expr, (int, float)):
        return float(expr)
    text = str(expr).replace(" mm", "")
    names = {n: numeric(table[n], table) for n in IDENT.findall(text) if n in table}
    return float(eval(text, {"__builtins__": {}}, names))


class Part:
    def __init__(self, name, title, params=None):
        self.name, self.title = name, title
        self.locals = dict(params or {})          # name -> "expr" (mm)
        self.cmds, self.marks = [], []
        self.first = True
        self.sketches = 0

    # ---- low level
    def table(self):
        t = {k: v[0] for k, v in GLOBALS.items()}
        t.update(self.locals)
        return t

    def val(self, expr):
        return numeric(expr, self.table())

    def cmd(self, command, **params):
        self.cmds.append({"command": command, "params": params})

    def mark(self, caption):
        """A video frame is taken here: after the commands so far."""
        self.marks.append((len(self.cmds), caption))

    def body(self, op):
        if self.first:
            self.first = False
            return {"operation": "new", "body_name": self.name}
        return {"operation": op}

    def sketch(self, plane, offset, name):
        self.sketches += 1
        self.cmd("sketch.create", plane=plane, offset=str(offset), name=name)

    def finish(self):
        self.cmd("sketch.solve")
        self.cmd("sketch.finish")

    def extrude(self, distance, name, op="join", direction="positive", caption=None):
        self.cmd("solid.extrude", distance=str(distance), direction=direction, name=name, **self.body(op))
        self.mark(caption or name)

    # ---- shapes
    def slot(self, plane, offset, p0, p1, width, distance, name, op="join", direction="positive",
             holes=(), caption=None):
        """hull() of two equal cylinders: a slot, extruded. holes: [(centre, diameter)]."""
        self.sketch(plane, offset, name + " sketch")
        self.cmd("sketch.slot.center_to_center", p0=[str(c) for c in p0], p1=[str(c) for c in p1],
                 width=str(width))
        for centre, dia in holes:
            self.cmd("sketch.circle.center", center=[str(c) for c in centre], diameter=str(dia))
        self.finish()
        self.extrude(distance, name, op, direction, caption)

    def outline(self, plane, offset, items, distance, name, op="join", direction="positive",
                holes=(), caption=None):
        """hull() of parallel cylinders and box corners: the convex outline of
        circles (x, y, r) and points (x, y, 0), as arcs joined by tangent lines.
        Coordinates and radii are expressions, so the outline follows them."""
        t = self.table()
        nums = [(numeric(x, t), numeric(y, t), numeric(r, t)) for x, y, r in items]
        order = hull_order(nums)
        self.sketch(plane, offset, name + " sketch")
        normals = []
        for k, i in enumerate(order):
            j = order[(k + 1) % len(order)]
            (xi, yi, ri), (xj, yj, rj) = nums[i], nums[j]
            length = math.hypot(xj - xi, yj - yi)
            dx, dy = (xj - xi) / length, (yj - yi) / length
            a = (ri - rj) / length
            b = math.sqrt(max(0.0, 1 - a * a))
            normals.append((a * dx + b * dy, a * dy - b * dx))
        arcs, ends = {}, {}
        for k, i in enumerate(order):
            x, y, r = nums[i]
            n_in, n_out = normals[k - 1], normals[k]
            start = [x + r * n_in[0], y + r * n_in[1]]
            end = [x + r * n_out[0], y + r * n_out[1]]
            ends[i] = (start, end)
            if r > 0:
                arcs[i] = "a%d" % (len(arcs) + 1)
                self.cmd("sketch.arc.center_point", center=[str(items[i][0]), str(items[i][1])],
                         start=start, end=end)
        lines = []
        for k, i in enumerate(order):
            j = order[(k + 1) % len(order)]
            p = ends[i][1] if nums[i][2] > 0 else [str(items[i][0]), str(items[i][1])]
            q = ends[j][0] if nums[j][2] > 0 else [str(items[j][0]), str(items[j][1])]
            self.cmd("sketch.line", points=[p, q])
            lines.append(("l%d" % (k + 1), i, j))
        for line, i, j in lines:
            for c in (i, j):
                if c in arcs:
                    self.cmd("sketch.constraint.tangent", a=line, b=arcs[c])
        for i, arc in arcs.items():
            self.cmd("sketch.dimension", entities=[arc], type="radius", value=str(items[i][2]))
        for centre, dia in holes:
            self.cmd("sketch.circle.center", center=[str(c) for c in centre], diameter=str(dia))
        self.finish()
        self.extrude(distance, name, op, direction, caption)

    def polygon(self, plane, offset, points, distance, name, op="join", direction="positive", caption=None):
        self.sketch(plane, offset, name + " sketch")
        self.cmd("sketch.line", points=[[str(c) for c in p] for p in points], closed=True)
        self.finish()
        self.extrude(distance, name, op, direction, caption)

    def cyl(self, base, d, h, axis="Z", op="cut", name=None, caption=None):
        self.cmd("solid.cylinder", diameter=str(d), height=str(h), base=[str(c) for c in base],
                 axis=axis, name=name, **self.body(op))
        self.mark(caption or name)

    def cone(self, base, d, top_d, h, axis="Z", op="join", name=None, caption=None):
        self.cmd("solid.cone", diameter=str(d), top_diameter=str(top_d), height=str(h),
                 base=[str(c) for c in base], axis=axis, name=name, **self.body(op))
        self.mark(caption or name)

    def box(self, corner, size, op="cut", name=None, caption=None):
        self.cmd("solid.box", length=str(size[0]), width=str(size[1]), height=str(size[2]),
                 corner=[str(c) for c in corner], name=name, **self.body(op))
        self.mark(caption or name)

    # ---- output
    def used_params(self):
        blob = json.dumps(self.cmds)
        t = self.table()
        need = []

        def add(n):
            if n in need:
                return
            for m in IDENT.findall(str(t[n])):
                if m in t and m != n:
                    add(m)
            need.append(n)

        for n in IDENT.findall(blob):
            if n in t:
                add(n)
        # globals first, in their own order, then the part's own
        return [n for n in GLOBALS if n in need] + [n for n in self.locals if n in need]

    def script(self, upto=None):
        t = self.table()
        head = [{"command": "parameters.add", "params": {"name": n, "expression": t[n]}} for n in self.used_params()]
        paint = [{"command": "appearance.assign",
                  "params": {"bodies": [self.name], "color": COLOURS.get(self.name, DEFAULT_COLOUR)}}]
        if upto is None:      # the finished part also carries its name and title for the bill of materials
            paint.append({"command": "document.metadata.set",
                          "params": {"values": {"part_number": self.name, "description": self.title}}})
        return {"commands": head + (self.cmds if upto is None else self.cmds[:upto]) + paint}


def hull_order(circles):
    """Indices of the circles on the convex hull, counter-clockwise."""
    pts, owner = [], []
    for i, (x, y, r) in enumerate(circles):
        if r == 0:
            pts.append((x, y))
            owner.append(i)
        else:
            for k in range(720):
                a = 2 * math.pi * k / 720
                pts.append((x + r * math.cos(a), y + r * math.sin(a)))
                owner.append(i)
    pts = np.array(pts)
    hull = scad_eval.convex_hull(pts)
    order = []
    for h in hull:
        i = owner[int(np.argmin(np.hypot(pts[:, 0] - h[0], pts[:, 1] - h[1])))]
        if not order or order[-1] != i:
            order.append(i)
    if len(order) > 1 and order[0] == order[-1]:
        order.pop()
    return order


# ------------------------------------------------------------------ running
def cli(args, check=True):
    r = subprocess.run([CLI] + [str(a) for a in args], capture_output=True, text=True, encoding="utf-8")
    if check and r.returncode != 0:
        raise RuntimeError("solidcraft-cli %s\n%s" % (" ".join(str(a) for a in args[:3]), (r.stderr or r.stdout)[-1500:]))
    return r


def stl_stats(path):
    """Bounding box and volume of an ASCII STL."""
    v = np.array([[float(x) for x in line.split()[1:4]]
                  for line in Path(path).read_text().splitlines() if line.lstrip().startswith("vertex")])
    tri = v.reshape(-1, 3, 3)
    vol = np.einsum("ij,ij->i", tri[:, 0], np.cross(tri[:, 1], tri[:, 2])).sum() / 6
    return v.min(axis=0), v.max(axis=0), abs(vol)


def classify(sc_file, body, pts, work):
    script = {"commands": [{"command": "inspect.classify_points",
                            "params": {"body": body, "points": pts[i:i + 256].tolist()}}
                           for i in range(0, len(pts), 256)]}
    sfile, ofile = work / "classify.json", work / "classify_out.json"
    sfile.write_text(json.dumps(script))
    cli(["run", sfile, "--in", sc_file, "--results", "--quiet", "--json-out", ofile])
    out = as_list(json.loads(ofile.read_text(encoding="utf-8")))
    res = []
    for step in out:
        res += [r["class"] for r in find_key(step, "results")]
    return res


def as_list(reply):
    return reply["results"] if isinstance(reply, dict) else reply


def find_key(obj, key):
    if isinstance(obj, dict):
        if key in obj and isinstance(obj[key], list):
            return obj[key]
        for v in obj.values():
            r = find_key(v, key)
            if r is not None:
                return r
    return None


def build(part, frames=False, points=6144):
    out = {"name": part.name}
    scripts, designs = HERE / "scripts", HERE / "parts"
    work = WORK
    for d in (scripts, designs, HERE / "step", HERE / "3mf"):
        d.mkdir(exist_ok=True)
    sfile = scripts / (part.name + ".json")
    sfile.write_text(json.dumps(part.script(), indent=1) + "\n")
    sc = designs / (part.name + ".sc")
    res = work / "run.json"
    cli(["run", sfile, "--save", sc, "--out", HERE / "step" / (part.name + ".step"),
         "--out", HERE / "3mf" / (part.name + ".3mf"), "--results", "--quiet", "--json-out", res])
    results = as_list(json.loads(res.read_text(encoding="utf-8")))
    sc.with_name(sc.name + ".bak").unlink(missing_ok=True)       # SolidCraft's backup of the file it replaced
    cmds = part.script()["commands"]
    out["warnings"] = ["%s: %s" % (r.get("name"), r["warning"]) for r in results
                       if isinstance(r, dict) and r.get("warning")]
    out["missed"] = [r.get("name") for c, r in zip(cmds, results)
                     if c["params"].get("operation") == "cut" and isinstance(r, dict)
                     and "changed_bodies" in r and not r["changed_bodies"]]
    dofs = [find_dof(r) for c, r in zip(cmds, results) if c["command"] == "sketch.solve"]
    out["sketches"], out["dof"] = len(dofs), dofs
    out["features"] = len(part.marks)
    out["params"] = len(part.used_params())

    m = json.loads(cli(["eval", sc]).stdout)
    assert m["body_count"] == 1, "%s: %d bodies" % (part.name, m["body_count"])
    b = m["bodies"][0]
    lo, hi, vol = np.array(b["bbox"]["min"]), np.array(b["bbox"]["max"]), b["volume_mm3"]
    out["bbox"] = (lo, hi)
    out["volume"] = vol

    stl = ROOT / "openscad" / "stl" / (part.name + ".stl")
    if stl.exists():
        slo, shi, svol = stl_stats(stl)
        out["bbox_diff"] = float(max(np.abs(lo - slo).max(), np.abs(hi - shi).max()))
        out["vol_diff"] = (vol - svol) / svol
    node, _ = scad_eval.load_part(ROOT / "openscad", part.name)
    rng = np.random.default_rng(7)
    cloud = node.cloud()
    blo = np.minimum(lo, cloud.min(axis=0)) - 0.3
    bhi = np.maximum(hi, cloud.max(axis=0)) + 0.3
    if np.prod(bhi - blo) > 40000:       # large, thin parts get more points
        points = 4 * points
    pts = np.round(rng.uniform(blo, bhi, size=(points, 3)), 4)
    mine = node.inside(pts)
    theirs = classify(sc, part.name, pts, work)
    bad = [(p.tolist(), bool(a), b_) for p, a, b_ in zip(pts, mine, theirs)
           if b_ != "on" and a != (b_ == "inside")]
    out["points"], out["mismatch"], out["bad"] = points, len(bad), bad[:5]
    out["inside"] = int(mine.sum())

    if frames:
        take_frames(part, lo, hi)
    return out


def find_dof(obj):
    if isinstance(obj, dict):
        if "dof" in obj:
            return obj["dof"]
        for v in obj.values():
            r = find_dof(v)
            if r is not None:
                return r
    return None


FOV = 22.5      # degrees, the field of view OpenSCAD uses, so both programs can draw the same picture


def camera(target, dist, yaw=-35.0, pitch=28.0):
    """A SolidCraft camera, and the same camera as OpenSCAD takes it (eye and target)."""
    y, p = math.radians(yaw), math.radians(pitch)
    eye = [target[0] - dist * math.sin(y) * math.cos(p), target[1] - dist * math.cos(y) * math.cos(p),
           target[2] + dist * math.sin(p)]
    return ({"target": list(target), "yaw": y, "pitch": p, "distance": dist, "fov": math.radians(FOV)},
            {"eye": eye, "target": list(target)})


def take_frames(part, lo, hi):
    out = VIDEO / "frames" / part.name
    out.mkdir(parents=True, exist_ok=True)
    work = WORK
    centre = ((lo + hi) / 2).tolist()
    cam, scad_cam = camera(centre, float(np.linalg.norm(hi - lo)) * 3.2)
    (out / "camera.json").write_text(json.dumps(scad_cam))
    camera_json = json.dumps(cam)
    lines = []
    for k, (upto, caption) in enumerate(part.marks, 1):
        sfile = work / "frame.json"
        sfile.write_text(json.dumps(part.script(upto)))
        png = out / ("%02d.png" % k)
        cli(["snapshot", sfile, "--out", png, "--width", 1920, "--height", 1080, "--camera", camera_json, "--no-grid", "--no-axes"])
        lines.append((png.name, caption))
    (out / "captions.json").write_text(json.dumps(lines, indent=1))


def report(rows):
    lines = ["# Check of the SolidCraft rebuild against the OpenSCAD original", "",
             "Written by `solidcraft/build.py`. Each part is compared in the machine's own",
             "coordinates, so a part that is in the wrong place fails as well.", "",
             "- **Box**: largest difference between the bounding boxes of the SolidCraft body",
             "  and of the OpenSCAD STL, in mm.",
             "- **Volume**: SolidCraft volume against the STL. OpenSCAD draws circles as",
             "  128-sided polygons, so its volumes come out up to 0.05 % smaller on round",
             "  bodies and larger on round holes.",
             "- **Points**: random points in and around the part, classified inside or",
             "  outside by SolidCraft and by `tools/scad_eval.py` from the OpenSCAD source.",
             "  \"Differ\" counts the points where the two disagree.",
             "- **Sketch dof**: remaining degrees of freedom of each sketch (0 = fully defined).", "",
             "| Part | Features | Parameters | Sketch dof | Box, mm | Volume, mm3 | vs STL | Points | Inside | Differ |",
             "|---|---|---|---|---|---|---|---|---|---|"]
    for r in rows:
        if "error" in r:
            lines.append("| `%s` | FAILED: %s |||||||||" % (r["name"], r["error"].replace("|", "/").replace("\n", " ")[:300]))
            continue
        dof = "none" if not r["dof"] else ("all 0" if all(d == 0 for d in r["dof"]) else str(r["dof"]))
        lines.append("| `%s` | %d | %d | %s | %s | %.1f | %s | %d | %d | %d |" % (
            r["name"], r["features"], r["params"], dof,
            "%.4f" % r["bbox_diff"] if "bbox_diff" in r else "no STL", r["volume"],
            "%+.3f %%" % (100 * r["vol_diff"]) if "vol_diff" in r else "no STL",
            r["points"], r["inside"], r["mismatch"]))
    (HERE / "verification.md").write_text("\n".join(lines) + "\n")


if __name__ == "__main__":
    import parts as defs
    args = sys.argv[1:]
    frames = "--frames" in args
    if "--frames-only" in args:        # pictures of parts that are already built
        for p in defs.all_parts():
            if not [a for a in args if not a.startswith("--")] or p.name in args:
                b = json.loads(cli(["eval", HERE / "parts" / (p.name + ".sc")]).stdout)["bodies"][0]
                take_frames(p, np.array(b["bbox"]["min"]), np.array(b["bbox"]["max"]))
                print("frames", p.name, flush=True)
        sys.exit(0)
    names = [a for a in args if not a.startswith("--")]
    todo = [p for p in defs.all_parts() if not names or p.name in names]
    rows = []
    for p in todo:
        try:
            r = build(p, frames=frames)
            dof = r["dof"]
            print("%-22s box %.4f  vol %+.3f%%  points differ %d/%d  dof %s" % (
                p.name, r.get("bbox_diff", float("nan")), 100 * r.get("vol_diff", float("nan")),
                r["mismatch"], r["points"], dof), flush=True)
            for b in r["bad"]:
                print("     differs at", b, flush=True)
            for w in r["warnings"]:
                print("     warning", w[:200], flush=True)
            if r["missed"]:
                print("     cuts that changed nothing:", r["missed"], flush=True)
        except Exception as e:  # keep going with the other parts
            r = {"name": p.name, "error": str(e)}
            print("%-22s FAILED: %s" % (p.name, str(e)[-700:]), flush=True)
        rows.append(r)
    if not names:
        report(rows)
