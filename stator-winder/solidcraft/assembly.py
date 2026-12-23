"""Put the rebuilt parts together in SolidCraft.

    python solidcraft/assembly.py

Writes solidcraft/assembly.json (the command script), assembly.sc,
assembly.step, bom.csv and bom.json. Run build.py first: the assembly links
the designs in solidcraft/parts/.

The parts were modelled in the machine's coordinates, so each one is inserted
where it is. The seven parts the OpenSCAD file draws at the origin are parked
in a row beside the machine.
"""
import json
import subprocess
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import build  # noqa: E402
import parts as defs  # noqa: E402

FRAME = ["base_plate", "front_stand", "back_stand", "front_stand_bracket", "back_stand_bracket",
         "stator_motor_mount", "front_rod_clamp", "back_rod_clamp", "end_plate", "end_bar"]
X_GROUP = ["x_carriage_plate", "x_nut_holder", "x_nut_spacer", "z_rod_holder_bottom", "z_column", "z_column_top",
           "z_column_cap", "z_rod_holder_top"]
Z_GROUP = ["z_carriage", "head_mount", "wire_liner", "nozzle"]
LOOSE = ["cone_bushing", "hex_bushing", "stator_hub", "stator_adapter", "wire_roller_11", "wire_roller_20",
         "wire_roller_17"]

# Bought parts the OpenSCAD file draws for reference (name, description, features).
BOUGHT = [
    ("NEMA17 stepper 40 mm", "Stator rotation (E). 42 mm frame, 39.72 mm body, 5 mm shaft", FRAME, [
        ("solid.box", {"length": 42, "width": 42, "height": 39.72, "corner": [-42, -31, -45]}),
        ("solid.cylinder", {"diameter": 5, "height": 24, "base": [-21, -10, -5.28], "operation": "join"})]),
    ("NEMA17 stepper 23 mm", "Z axis. 42 mm frame, 23 mm body, 5 mm shaft", X_GROUP, [
        ("solid.box", {"length": 42, "width": 42, "height": 23, "corner": [11, -21, -17]}),
        ("solid.cylinder", {"diameter": 5, "height": 24, "base": [32, 0, 6], "operation": "join"})]),
    ("NEMA14 stepper 34 mm", "X axis. 35 mm frame, 34 mm body, 5 mm shaft", FRAME, [
        ("solid.box", {"length": 34, "width": 35, "height": 35, "corner": [92, -17.5, -45]}),
        ("solid.cylinder", {"diameter": 5, "height": 24, "base": [68, 0, -27.5], "axis": "X", "operation": "join"})]),
    ("Top rod 3.175 x 122", "Guide rod, 1/8 in (3.175 mm) x 122 mm", FRAME, [
        ("solid.cylinder", {"diameter": 3.175, "height": 122, "base": [-35, -30, 0], "axis": "X", "operation": "new"})]),
]
ROD = "Top rod 3.175 x 122"


def script():
    c = []

    def add(command, **params):
        c.append({"command": command, "params": params})

    names = FRAME + X_GROUP + Z_GROUP + LOOSE          # the base plate first: the first part is the grounded one
    assert sorted(names) == sorted(p.name for p in defs.all_parts())
    for n in names:
        extra = {}
        if n in LOOSE:
            extra["translate"] = [-50 + 45 * LOOSE.index(n), -90, -50]
        add("component.insert_design", path="parts/%s.sc" % n, name=n, **extra)
    for name, desc, group, feats in BOUGHT:
        add("component.create", name=name, activate=True)
        for command, params in feats:
            add(command, **dict(params, body_name=name) if command == "solid.box" or params.get("operation") == "new" else params)
        add("appearance.assign", bodies=[name], color="#8a8f98")
        add("component.activate", component="root")
        add("component.metadata.set", component=name, bom_type="purchased", description=desc)
    add("occurrence.copy", component=ROD, translate=[0, 60, 0])      # the second top rod
    occ = lambda n: n + ":1"
    add("occurrence.ground", occurrence=occ("base_plate"), grounded=True)
    frame = FRAME + LOOSE + [b[0] for b in BOUGHT if b[2] is FRAME]
    add("joint.rigid_group", occurrences=[occ(n) for n in frame] + [ROD + ":2"])
    add("joint.rigid_group", occurrences=[occ(n) for n in X_GROUP + [b[0] for b in BOUGHT if b[2] is X_GROUP]])
    add("joint.rigid_group", occurrences=[occ(n) for n in Z_GROUP])
    add("joint.as_built", type="slider", a="front_stand", b="x_carriage_plate", name="X axis",
        at={"occurrence": "front_stand", "point": [0, -30, 0], "z": [1, 0, 0]}, limits=[[-1, 29]])
    add("joint.as_built", type="slider", a="x_carriage_plate", b="z_carriage", name="Z axis",
        at={"occurrence": "x_carriage_plate", "point": [16, 0, 10], "z": [0, 0, 1]}, limits=[[-20, 35]])
    add("explode.create", name="Exploded")
    add("joint.list", exclude_rigid_groups=True)
    add("assembly.bom", path="bom.csv")
    add("assembly.bom", path="bom.json")
    return {"commands": c}


if __name__ == "__main__":
    s = script()
    (HERE / "assembly.json").write_text(json.dumps(s, indent=1) + "\n")
    r = subprocess.run([build.CLI, "run", "assembly.json", "--script-relative", "--save", "assembly.sc",
                        "--out", "assembly.step", "--results", "--json-out", str(build.WORK / "assembly_run.json")],
                       cwd=HERE, capture_output=True, text=True, encoding="utf-8")
    (HERE / "assembly.sc.bak").unlink(missing_ok=True)
    print(r.stdout[-1500:], r.stderr[-3000:])
    sys.exit(r.returncode)
