"""The stator winder parts as SolidCraft features.

Every part is described in the machine's own coordinates, the same as in the
OpenSCAD file, so the assembly needs no placement and a part can be compared
with its original directly. Positions are expressions over named parameters.

How OpenSCAD constructs map to SolidCraft here:
    hull() of two equal cylinders        -> Slot sketch, extruded
    hull() of other cylinders or boxes   -> arcs joined by tangent lines, extruded
    cylinder / cube in a difference()    -> Cylinder / Box feature with "cut"
    cylinder(r1, r2)                     -> Cone feature
    cylinder($fn = 6)                    -> six-point polygon sketch, extruded
"""
from build import Part

S3 = "0.8660254037844386"      # sqrt(3)/2
XL, XR = "z_motor_x - z_rod_dx", "z_motor_x + z_rod_dx"   # vertical rods
YB = "nema17_holes/2"                                     # rear Z motor screws


def x_nut_spacer():
    p = Part("x_nut_spacer", "X nut spacer", {
        "spacer_d": "10 mm", "spacer_len": "8 mm", "spacer_h": "17.5 mm",
        "spacer_z0": "-22.5 mm", "screw_inset": "9 mm", "m3_hole": "3.3 mm"})
    y = "-(bottomRodsDist - screw_inset)"
    p.slot("XY", "spacer_z0", ["z_motor_x - spacer_len", y], ["z_motor_x", y], "spacer_d", "spacer_h",
           "Spacer", holes=[(["z_motor_x", y], "m3_hole")],
           caption="hull() of two cylinders becomes a Slot; the screw hole is a circle in the same sketch")
    return p


def roller(name, od, groove, bore):
    p = Part(name, "Wire roller", {"roller_od": od, "roller_groove_d": groove,
                                   "roller_w": "6 mm", "roller_bore": bore})
    p.cone([0, 0, 0], "roller_od", "roller_groove_d", "roller_w/2", name="Lower cone",
           caption="cylinder(r1, r2) becomes a Cone")
    p.cone([0, 0, "roller_w/2"], "roller_groove_d", "roller_od", "roller_w/2", name="Upper cone",
           caption="Second cone closes the V groove")
    p.cyl([0, 0, -1], "roller_bore", "roller_w + 2", name="Bore", caption="Axle bore")
    return p


def cone_bushing():
    p = Part("cone_bushing", "Cone bushing", {"cone_d": "22 mm", "shaft_d": "10 mm", "cone_h": "10 mm",
                                              "shaft_len": "40 mm", "bore": "3.3 mm"})
    p.cone([0, 0, 0], "cone_d", "shaft_d", "cone_h", name="Cone", caption="Cone")
    p.cyl([0, 0, "cone_h"], "shaft_d", "shaft_len - cone_h", op="join", name="Shaft", caption="Shaft")
    p.cyl([0, 0, -1], "bore", "shaft_len + 2", name="Bore", caption="Bore")
    return p


def hex_bushing():
    p = Part("hex_bushing", "Hex bushing", {"flange_d": "22 mm", "flange_t": "2 mm", "hex_d": "18.5 mm",
                                            "hex_len": "30 mm", "bore": "3.3 mm"})
    p.cyl([0, 0, 0], "flange_d", "flange_t", op="join", name="Flange", caption="Flange")
    r, h = "hex_d/2", "hex_d/2*" + S3
    pts = [[r, 0], ["hex_d/4", h], ["-hex_d/4", h], ["-" + r, 0], ["-hex_d/4", "-" + h], ["hex_d/4", "-" + h]]
    p.polygon("XY", 0, pts, "hex_len", "Hexagon", caption="cylinder($fn = 6) becomes a hexagon sketch")
    p.cyl([0, 0, -1], "bore", "hex_len + 2", name="Bore", caption="Bore")
    return p


def end_bar():
    p = Part("end_bar", "End bar", {"end_x": "-50 mm", "bar_w": "10 mm", "bar_t": "4 mm", "m3": "3 mm"})
    z0 = "-(bottom + 10)"
    p.slot("XY", z0, ["end_x", "-bottomRodsDist"], ["end_x", "bottomRodsDist"], "bar_w", "bar_t", "Bar",
           holes=[(["end_x", "-bottomRodsDist"], "m3"), (["end_x", "bottomRodsDist"], "m3"), (["end_x", 0], "m3")],
           caption="Slot with three screw holes, placed by bottomRodsDist")
    return p


TOWER = {"tower_z0": "9 mm", "post_w": "10 mm", "bridge_w": "7 mm", "post_y": "10 mm", "m3_tap": "3.2 mm"}


def tower_base(p, y_front, z0, h):
    """The U-shaped footprint the five Z tower parts share."""
    yb2 = YB + " + 1.5"
    p.slot("XY", z0, [XL, yb2], [XR, yb2], "bridge_w", h, "Bridge", caption="Bridge between the posts: a Slot")
    p.slot("XY", z0, [XL, y_front], [XL, YB], "post_w", h, "Left post", caption="Left post: a Slot, joined")
    p.slot("XY", z0, [XR, y_front], [XR, YB], "post_w", h, "Right post", caption="Right post: a Slot, joined")


def z_column():
    p = Part("z_column", "Z column", dict(TOWER, column_h="35 mm"))
    tower_base(p, "post_y", "tower_z0", "column_h")
    for x, side in ((XL, "left"), (XR, "right")):
        p.cyl([x, YB, "tower_z0 - 1"], "m3_tap", "column_h + 2", name="Screw hole " + side,
              caption="Screw hole on the Z motor's hole pattern")
    return p


def z_column_top():
    p = Part("z_column_top", "Z column top block", dict(TOWER, top_h="18 mm", m3_clear="3.4 mm", window_w="20 mm"))
    tower_base(p, "post_y", "tower_z0", "top_h")
    for x, side in ((XL, "left"), (XR, "right")):
        p.cyl([x, "post_y", "tower_z0 - 1"], "m3_clear", "top_h + 2", name="Screw hole " + side,
              caption="Screw hole")
    # sketch on XZ: sketch y is -Z
    p.slot("XZ", YB + " + 5.5", ["z_motor_x", "-(tower_z0 + 13)"], ["z_motor_x", "-(tower_z0 + 25)"],
           "window_w", "36", "Window", op="cut", direction="negative",
           caption="hull() of two cylinders in a difference(): a Slot, cut through")
    return p


def z_column_cap():
    p = Part("z_column_cap", "Z column cap", dict(TOWER, cap_z0="59 mm", cap_h="10 mm", head_d="6.5 mm", m3="3 mm"))
    tower_base(p, "post_y", "cap_z0", "cap_h")
    for x, side in ((XL, "left"), (XR, "right")):
        p.cyl([x, YB, "cap_z0 - 1"], "m3_tap", "cap_h + 2", name="Rear hole " + side, caption="Rear screw hole")
        p.cyl([x, YB, "cap_z0 + 6.5"], "head_d", "4", name="Rear counterbore " + side,
              caption="Counterbore for the screw head, from the top")
        p.cyl([x, "post_y", "cap_z0 - 0.5"], "head_d", "4", name="Front counterbore " + side,
              caption="Counterbore from below")
        p.cyl([x, "post_y", "cap_z0 + 3.75"], "m3", "10", name="Front hole " + side,
              caption="Hole above a 0.25 mm printed bridge")
    return p


def z_rod_holder(name, title, z0_name, z0, slit_len, holes):
    p = Part(name, title, dict(TOWER, **{z0_name: z0, "holder_h": "10 mm", "slit_w": "0.75 mm",
                                         "rod_fit": "rod_d + 0.3", "m3_hole": "3.3 mm"}))
    tower_base(p, "0", z0_name, "holder_h")
    for x, y, d, what in holes:
        p.cyl([x, y, z0_name + " - 1"], d, "holder_h + 2", name=what, caption=what)
    p.cyl(["z_motor_x - nema17_w/2", 4, z0_name + " + holder_h/2"], "rod_fit", "50", axis="X",
          name="Cross hole", caption="Cross hole for the pinch bolt")
    for x, side in (("z_motor_x - nema17_w/2 + 4.65", "left"), ("z_motor_x + nema17_w/2 - 5.35", "right")):
        p.box([x, 0, z0_name + " - 1"], ["slit_w", slit_len, "holder_h + 2"], name="Clamp slit " + side,
              caption="Slit that lets the clamp close on the rod")
    return p


def z_rod_holder_bottom():
    return z_rod_holder("z_rod_holder_bottom", "Z rod holder, bottom", "tower_z0", "9 mm", "8", [
        (XL, 0, "rod_fit", "Rod hole left"), (XR, 0, "rod_fit", "Rod hole right"),
        (XL, YB, "m3_tap", "Screw hole left"), (XR, YB, "m3_tap", "Screw hole right")])


def z_rod_holder_top():
    return z_rod_holder("z_rod_holder_top", "Z rod holder, top", "top_holder_z0", "79 mm", "10", [
        (XL, 0, "rod_fit", "Rod hole left"), (XL, "post_y", "m3_hole", "Screw hole left"),
        (XR, "post_y", "rod_fit", "Hole right, rear"), (XR, 0, "m3_hole", "Hole right, front")])


def back_rod_clamp():
    p = Part("back_rod_clamp", "Back rod clamp", {"back_clamp_x": "102 mm", "clamp_d": "10 mm",
                                                  "clamp_len": "12 mm", "m3": "3 mm"})
    ys = "nema17_w/2 + 4 + motorOffset"
    p.slot("YZ", "back_clamp_x", ["topRodsDist", 0], [ys, -10], "clamp_d", "clamp_len", "Clamp body",
           holes=[(["topRodsDist", 0], "rod_d + 0.4"), ([ys, -10], "m3")],
           caption="Slot from the rod (topRodsDist) to the stand screw (motorOffset), with both holes")
    p.outline("YZ", "back_clamp_x", [("topRodsDist", 0, 0.25), (ys, -10, 0.05)], "clamp_len", "Slit", op="cut",
              caption="hull() of unequal circles: two arcs and two tangent lines, cut")
    p.cyl(["back_clamp_x + 6", "topRodsDist - 6", -7], "m3", "20",
          axis=[0, 0.9063077870366499, 0.42261826174069944], name="Pinch screw hole",
          caption="rotate([-65,0,0]) cylinder: a Cylinder with a tilted axis")
    return p

C45 = "0.7071067811865476"
NUT_AC = "6.5 mm"              # M3 nut pocket, across corners


def hex_slot_pts(y, z_top, z_bottom):
    """Outline of hull() of two hexagons (points up) one above the other,
    in a sketch whose axes are (sideways, up)."""
    r, c = "nut_ac/2", "nut_ac/2*" + S3
    return [[y, "%s + %s" % (z_top, r)], ["%s + %s" % (y, c), "%s + nut_ac/4" % z_top],
            ["%s + %s" % (y, c), "%s - nut_ac/4" % z_bottom], [y, "%s - %s" % (z_bottom, r)],
            ["%s - %s" % (y, c), "%s - nut_ac/4" % z_bottom], ["%s - %s" % (y, c), "%s + nut_ac/4" % z_top]]


def end_plate():
    p = Part("end_plate", "End plate", {"end_x": "-50 mm", "plate_t": "3 mm", "m3": "3 mm"})
    z1, z2 = "-(bottom + 10)", "-(bottom + 5)"
    p.outline("YZ", "end_x", [("-bottomRodsDist", z1, 4), ("bottomRodsDist", z1, 4),
                              ("bottomRodsDist - 5", z2, 3.5), ("-(bottomRodsDist - 5)", z2, 3.5)],
              "plate_t", "Plate", holes=[(["-bottomRodsDist", z1], "m3"), (["bottomRodsDist", z1], "m3")],
              caption="hull() of four cylinders of two sizes: arcs joined by tangent lines")
    return p


def front_rod_clamp():
    p = Part("front_rod_clamp", "Front rod clamp", {"clamp_len": "12 mm", "clamp_d": "10 mm", "m3": "3 mm",
                                                    "mount_pocket": "42.3 mm", "slit_w": "0.5 mm",
                                                    "relief_w": "4 mm"})
    y = "-(bottomRodsDist - 5)"
    p.box(["-clamp_len", y, -3], ["clamp_len", 8, 8], op="join", name="Block", caption="cube() becomes a Box")
    p.cyl(["-clamp_len", y, 0], "clamp_d", "clamp_len", axis="X", op="join", name="Rod boss",
          caption="Boss around the rod")
    p.cyl(["-mount_pocket/2 + nema17_holes/2", "-(bottomRodsDist + 5) + 8.8 + 42.5/2 - nema17_holes/2", -24.5],
          "m3", "30", name="Motor screw hole", caption="Hole on the stator motor's screw pattern")
    p.cyl([-20, y, 0], "3.17 + 0.3", "30", axis="X", name="Rod hole", caption="Rod hole")
    p.slot("YZ", "-20", [y, 0], ["-(bottomRodsDist - 15)", 0], "slit_w", "30", "Slit", op="cut",
           caption="Clamp slit: a thin Slot, cut")
    p.slot("YZ", "-20", ["-bottomRodsDist", -5], ["-(bottomRodsDist - 15)", -5], "relief_w", "30", "Relief", op="cut",
           caption="Relief under the clamp")
    return p


def x_nut_holder():
    p = Part("x_nut_holder", "X nut holder", {"bar_d": "10 mm", "nut_ac": "6.28 + 0.8", "m3_hole": "3.3 mm",
                                              "m3_clear": "3.4 mm", "screw_inset": "9 mm"})
    zc = "-bottomAxis"
    p.slot("YZ", "10", ["-(bottomRodsDist - 15)", zc], ["bottomRodsDist - 15", zc], "bar_d", "25", "Inner bar",
           caption="Bar on the X screw axis (bottomAxis): a Slot")
    p.slot("YZ", "17", ["-(bottomRodsDist - 5)", zc], ["bottomRodsDist - 5", zc], "bar_d", "23", "Outer bar",
           caption="Wider bar, joined")
    for y, side in (("-(bottomRodsDist - 5)", "left"), ("bottomRodsDist - 5", "right")):
        p.cyl([17, y, zc], "m3_clear", "40", axis="X", name="Side hole " + side, caption="Side hole")
    p.box([-5.5, -35, -37.5], [30, 70, 20], name="Front cut", caption="cube() in the difference(): a Box cut")
    r, c = "nut_ac/2", "nut_ac/2*" + S3
    zt, zb = "-bottomAxis + " + c, "-bottomAxis - " + c
    p.polygon("YZ", "12", [[r, zc], ["nut_ac/4", zt], ["-nut_ac/4", zt], ["-" + r, zc], ["-nut_ac/4", zb],
                           ["nut_ac/4", zb]], "22", "Nut pocket", op="cut",
              caption="Hexagon pocket for the lead-screw nut")
    p.cyl([35, 0, zc], "45", "20", axis="X", name="Motor clearance", caption="Clearance cut")
    p.cyl([34.25, 0, zc], "m3_hole", "5", axis="X", name="Screw hole", caption="Lead screw hole")
    for y, side in (("-(bottomRodsDist - screw_inset)", "left"), ("bottomRodsDist - screw_inset", "right")):
        p.cyl(["z_motor_x", y, -35], "m3_hole", "45", name="Hanger hole " + side,
              caption="Hole for the screw down from the X carriage plate")
    return p


def bracket(name, title, x0, boss_y, boss_hole_z, box_y0, box_w):
    p = Part(name, title, {"bracket_x": x0, "bracket_t": "10 mm", "m3": "3 mm", "head_d": "7 mm"})
    zb = "-(bottom + 5)"
    p.outline("YZ", "bracket_x", [("bottomRodsDist - 5", zb, 0), ("bottomRodsDist + 5", zb, 0),
                                  ("bottomRodsDist", -10, 5)], "bracket_t", "Arm",
              caption="hull() of a cube and a cylinder: two corners and an arc with tangent lines")
    p.box(["bracket_x", box_y0, zb], ["bracket_t", box_w, 10], op="join", name="Foot", caption="Foot: a Box")
    p.cyl(["bracket_x", boss_y, "-bottom"], "10", "bracket_t", axis="X", op="join", name="Boss", caption="Boss")
    p.cyl(["bracket_x - 1", "bottomRodsDist", -10], "m3", "12", axis="X", name="Top hole", caption="Hole to the stand")
    p.cyl(["bracket_x + 5", "bottomRodsDist - 6", "-(bottom + 10) - 0.1"], "m3", "20", name="Base hole 1",
          caption="Hole to the base plate")
    p.cyl(["bracket_x + 5", "bottomRodsDist - 16", "-(bottom + 10) - 0.1"], "m3", "30", name="Base hole 2",
          caption="Second hole to the base plate")
    p.cyl(["bracket_x + 5", "bottomRodsDist - 6", "-bottom + 5 - 0.1"], "head_d", "10", name="Nut clearance",
          caption="Clearance above the foot")
    p.cyl(["bracket_x - 4", boss_y, boss_hole_z], "m3", "30", axis="X", name="Boss hole", caption="Boss hole")
    p.cyl(["bracket_x - 10", "bottomRodsDist", "-bottom"], "m3", "30", axis="X", name="Lower hole",
          caption="Lower hole to the stand")
    return p


def stator_hub():
    p = Part("stator_hub", "Stator hub", {"hub_d": "29 mm", "hub_h": "16 mm", "boss_w": "20 mm", "boss_h": "8 mm",
                                          "shaft_bore": "5.4 mm", "m3": "3 mm", "nut_ac": NUT_AC,
                                          "groove_r": "1.5 mm", "screw_z": "11 mm"})
    p.cyl([0, 0, 0], "hub_d", "hub_h", op="join", name="Hub", caption="Hub cylinder")
    p.box(["-boss_w/2", "-boss_w/2", "hub_h"], ["boss_w", "boss_w", "boss_h"], op="join", name="Square boss",
          caption="Square boss that carries the stator adapter")
    p.cyl([0, 0, -1], "shaft_bore", "hub_h + boss_h + 2", name="Shaft bore", caption="Bore for the 5 mm motor shaft")
    zg = "hub_h + boss_h/2"
    for sign, side in (("", "rear"), ("-", "front")):
        p.sketch("YZ", "-12", "Groove %s sketch" % side)
        p.cmd("sketch.ellipse", center=[sign + "boss_w/2", zg], major=[sign + "boss_w/2", zg + " + groove_r"],
              minor_radius="groove_r/2")
        p.finish()
        p.extrude("25", "Groove " + side, op="cut", caption="scale() on a cylinder: an Ellipse sketch, cut")
    for sign, side in (("", "right"), ("-", "left")):
        p.sketch("XZ", "-12", "Groove %s sketch" % side)      # sketch y is -Z
        p.cmd("sketch.ellipse", center=[sign + "boss_w/2", "-(%s)" % zg],
              major=[sign + "boss_w/2", "-(%s + groove_r)" % zg], minor_radius="groove_r/2")
        p.finish()
        p.extrude("25", "Groove " + side, op="cut", caption="Groove on the other pair of faces")
    p.cyl([-15, 0, "screw_z"], "m3", "30", axis="X", name="Set screw hole", caption="Set screw hole")
    for x0, side in (("-8", "left"), ("5", "right")):
        p.polygon("YZ", x0, hex_slot_pts("0", "screw_z + 0.75", "0"), "3", "Nut slot " + side, op="cut",
                  caption="hull() of two hexagons: a six-point outline, cut")
    return p


def stator_adapter():
    p = Part("stator_adapter", "Stator adapter", {
        "adapter_d": "35 mm", "adapter_z0": "16 mm", "adapter_h": "14 mm", "spoke_r": "20 mm", "spoke_w": "4 mm",
        "tip_r": "21 mm", "tip_w": "3 mm", "socket_w": "20.6 mm", "stator_holes": "16 mm", "m3_clear": "3.4 mm",
        "m3_tap": "3.2 mm", "nut_ac": NUT_AC})
    p.cyl([0, 0, "adapter_z0"], "adapter_d", "adapter_h", op="join", name="Disc", caption="Disc")
    zs = "adapter_z0 + adapter_h - 4"
    p.slot("XY", zs, ["-spoke_r*" + C45, "-spoke_r*" + C45], ["spoke_r*" + C45, "spoke_r*" + C45], "spoke_w", "4",
           "Bar", caption="One bar across the disc: a Slot")
    p.slot("XY", zs, ["(tip_r + 2)*" + C45, "(tip_r - 2)*" + C45], ["(tip_r - 2)*" + C45, "(tip_r + 2)*" + C45],
           "tip_w", "4", "Tip A", caption="Hook at the end of the bar")
    p.slot("XY", zs, ["-(tip_r + 2)*" + C45, "-(tip_r - 2)*" + C45], ["-(tip_r - 2)*" + C45, "-(tip_r + 2)*" + C45],
           "tip_w", "4", "Tip B", caption="Hook at the opposite end")
    p.cmd("solid.pattern.circular", features=["Bar", "Tip A", "Tip B"], axis="Z", count=5, name="Spokes")
    p.mark("The for loop becomes a Circular Pattern of three features")
    p.box(["-socket_w/2", "-socket_w/2", "adapter_z0 - 0.5"], ["socket_w", "socket_w", "8.5"], name="Socket",
          caption="Square socket for the hub")
    p.cyl([0, 0, "adapter_z0 + 8"], "4.5", "8", name="Centre hole", caption="Centre hole")
    for sign, side in (("", "A"), ("-", "B")):
        xy = sign + "stator_holes/2*" + C45
        p.cyl([xy, xy, "adapter_z0 + 8"], "m3_clear", "8", name="Stator screw hole " + side,
              caption="Stator screw hole, 16 mm pattern")
        p.cone([xy, xy, "adapter_z0 + 8"], "6.2", "3.3", "1.6", op="cut", name="Countersink " + side,
               caption="Countersink: a Cone, cut")
    p.cyl([0, -20, "adapter_z0 + 4"], "m3_tap", "40", axis="Y", name="Cross hole Y", caption="Set screw hole")
    p.cyl([-20, 0, "adapter_z0 + 4"], "m3_tap", "40", axis="X", name="Cross hole X", caption="Set screw hole")
    p.polygon("YZ", "11.8", hex_slot_pts("0", "adapter_z0 + 4.5", "adapter_z0 - 1"), "3.2", "Nut slot", op="cut",
              caption="Nut slot")
    p.cmd("solid.pattern.circular", features=["Nut slot"], axis="Z", count=4, name="Nut slots")
    p.mark("Second for loop: a Circular Pattern of the nut slot")
    return p


def stator_motor_mount():
    p = Part("stator_motor_mount", "Stator motor mount", {
        "mount_len": "45 mm", "mount_z0": "-14 mm", "mount_t": "11 mm", "edge_w": "8.5 mm",
        "mount_pocket": "42.3 mm", "m3": "3 mm", "nut_ac": NUT_AC})
    y0, y1 = "-(bottomRodsDist + 5)", "-(bottomRodsDist + 5) + 51 + edge_w"
    p.outline("XY", "mount_z0", [(0, y0, 0), (0, y1, 0),
                                 ("-mount_len", "-(bottomRodsDist + 0.75) + 51", "edge_w/2"),
                                 ("-mount_len", "-(bottomRodsDist + 0.75)", "edge_w/2")],
              "mount_t", "Plate", caption="hull() of two boxes and two cylinders: one outline, extruded")
    py0 = "-(bottomRodsDist + 5) + 8.8"
    py1 = py0 + " + mount_pocket"
    k = "2.8284271247461903"          # 4 / sqrt(2): reach of the 45 degree corner blocks
    pts = [[1, py0], [1, py1], ["-mount_pocket + 2.8", py1], ["-mount_pocket", "-(bottomRodsDist + 5) + 6 + mount_pocket"],
           ["-mount_pocket", "-(bottomRodsDist + 5) + 6 + 2*" + k], ["-mount_pocket + " + k, "-(bottomRodsDist + 5) + 6 + " + k],
           ["-mount_pocket + 2.8", py0]]
    p.polygon("XY", "-4.5", pts, "20", "Motor pocket", op="cut", direction="negative",
              caption="Pocket for the NEMA17 body, with the two corner blocks left in")
    cx, cy = "-mount_pocket/2", py0 + " + 42.5/2"
    for sx in ("+", "-"):
        for sy in ("+", "-"):
            p.cyl(["%s %s nema17_holes/2" % (cx, sx), "%s %s nema17_holes/2" % (cy, sy), -24.5], "m3", "30",
                  name="Motor screw hole %s%s" % (sx, sy), caption="Motor screw hole, 31 mm pattern")
    p.cyl([cx, cy, -24.5], "31", "30", name="Shaft opening", caption="Opening for the hub")
    for y, side in (("-bottomRodsDist", "left"), ("-bottomRodsDist + 50", "right")):
        p.cyl([-30, y, -10], "m3", "35", axis="X", name="Stand screw hole " + side, caption="Screw hole to the front stand")
        p.polygon("YZ", "-8", hex_slot_pts(y, "0", "-10.5"), "3", "Nut slot " + side, op="cut", caption="Nut slot")
    return p


def batch2():
    return [
        end_plate(),
        front_rod_clamp(),
        x_nut_holder(),
        bracket("front_stand_bracket", "Front stand bracket", "5 mm", "nema17_w/2 + 4 - motorOffset", "-bottom",
                "14.5", "25"),
        bracket("back_stand_bracket", "Back stand bracket", "77 mm", "nema14_holes/2",
                "-(bottomAxis + nema14_holes/2)", "12.5", "27.5"),
        stator_hub(),
        stator_adapter(),
        stator_motor_mount(),
    ]


# ------------------------------------------------------------------ frame
def base_plate():
    p = Part("base_plate", "Base plate", {"stand_x": "0 mm", "back_x": "92 mm", "base_t": "5 mm", "rail_w": "10 mm",
                                          "rib_w": "5 mm", "mid_rib_w": "7 mm", "m3": "3 mm"})
    z0, y = "-(bottom + 10)", "bottomRodsDist"

    def bar(name, x0, y0, x1, y1, w, caption):
        p.slot("XY", z0, [x0, y0], [x1, y1], w, "base_t", name, caption=caption)

    def cross(name, x, w, caption="Cross rib: a Slot between the rails"):
        bar(name, x, "-" + y, x, y, w, caption)

    bar("Rail right", "stand_x - 45", "-" + y, "back_x + 28", "-" + y, "rail_w", "Side rail: hull() of two cylinders, a Slot")
    cross("End rib", "stand_x - 47.5", "rib_w")
    cross("Rib 1", "stand_x - 35", "rib_w")
    cross("Rib 2", "stand_x - 10", "rib_w")
    p.outline("XY", z0, [("stand_x + 5", "-" + y, "rail_w/2"), ("stand_x + 10", "-" + y, "rail_w/2"),
                         ("stand_x + 10", y, "rail_w/2"), ("stand_x + 5", y, "rail_w/2")], "base_t", "Front pad",
              caption="hull() of four cylinders: the pad under the front stand")
    cross("Rib 3", "stand_x + 43.5", "mid_rib_w")
    p.outline("XY", z0, [("back_x - 10", "-" + y, "rail_w/2"), ("back_x - 5", "-" + y, "rail_w/2"),
                         ("back_x - 5", y, "rail_w/2"), ("back_x - 10", y, "rail_w/2")], "base_t", "Back pad",
              caption="The pad under the back stand")
    cross("Rib 4", "back_x + 13", "rib_w")
    cross("End rib back", "back_x + 30", "rail_w")
    bar("Rail left", "stand_x - 45", y, "back_x + 28", y, "rail_w", "Second side rail")
    bar("Diagonal A", "stand_x", y, "back_x - 5", "-" + y, "rail_w", "Diagonal brace")
    bar("Diagonal B", "stand_x", "-" + y, "back_x - 5", y, "rail_w", "Second diagonal")
    bar("Centre bar", "stand_x + 5", 0, "back_x - 10", 0, "rail_w", "Centre bar")
    bar("Centre rib", "stand_x - 45", 0, "back_x + 28", 0, "rib_w", "Thin centre rib, full length")
    holes = [("stand_x + 10", 0), ("stand_x + 10", y + " - 6"), ("stand_x + 10", y + " - 16"),
             ("stand_x + 10", "-(%s - 6)" % y), ("stand_x + 10", "-(%s - 16)" % y),
             ("stand_x + 43.5", "-" + y), ("stand_x + 43.5", y),
             ("back_x - 10", 0), ("back_x - 10", y + " - 6"), ("back_x - 10", y + " - 16"),
             ("back_x - 10", "-(%s - 6)" % y), ("back_x - 10", "-(%s - 16)" % y)]
    for n, (hx, hy) in enumerate(holes, 1):
        p.cyl([hx, hy, "-(bottom + 10) - 1"], "m3", "10", name="Hole %d" % n, caption="M3 hole")
        p.cone([hx, hy, "-(bottom + 10) - 0.1"], "6.2", "3", "1.6", op="cut", name="Countersink %d" % n,
               caption="Countersink from below: a Cone, cut")
    return p


def stand_shape(p, back):
    """The stand outline that the OpenSCAD module standShape() draws.
    Front stand: from stand_x towards +X. Back stand: turned round, towards -X."""
    d = "negative" if back else "positive"
    ym = "nema17_w/2 + 4 + motorOffset"

    def bar(name, y0, z0, y1, z1, w, caption, t="stand_t"):
        p.slot("YZ", "stand_x", [y0, z0], [y1, z1], w, t, name, direction=d, caption=caption)

    bar("Top bar", "-topRodsDist", 0, "topRodsDist", 0, "bar_w", "standShape(): the top bar between the rods, a Slot")
    for sign, side in (("-", "right"), ("", "left")):
        p.cyl(["stand_x - boss_len" if back else "stand_x", sign + "topRodsDist", 0], "10", "boss_len", axis="X",
              op="join", name="Rod boss " + side, caption="Boss around the top rod")
    bar("Diagonal A", "topRodsDist", 0, "-bottomRodsDist", "-bottom", "brace_w", "Diagonal from topRodsDist to bottomRodsDist")
    bar("Diagonal B", "-topRodsDist", 0, "bottomRodsDist", "-bottom", "brace_w", "Second diagonal")
    bar("Bottom bar", "-bottomRodsDist", "-bottom", "bottomRodsDist", "-bottom", "bar_w", "Bottom bar at -bottom")
    bar("Centre bar", 0, "-bottom/2", 0, "-bottom", "brace_w", "Centre bar")
    for sign, side in (("-", "right"), ("", "left")):
        bar("Motor bar " + side, sign + "(%s)" % ym, -10, sign + "(%s)" % ym, "-bottom", "bar_w",
            "Upright at the stator motor screws (motorOffset)")
        p.outline("YZ", "stand_x", [(sign + "(topRodsDist + 1)", 0, 4), (sign + "(%s)" % ym, -10, 5)], "stand_t",
                  "Shoulder " + side, direction=d, caption="hull() of unequal cylinders: arcs and tangent lines")
        p.box(["stand_x - stand_t" if back else "stand_x",
               ("bottomRodsDist - 5" if sign == "" else "-(bottomRodsDist + 5)"), "-(bottom + 5)"],
              ["stand_t", 10, 10], op="join", name="Foot " + side, caption="Foot: a Box")


def front_stand():
    p = Part("front_stand", "Front stand", {"stand_x": "0 mm", "stand_t": "5 mm", "boss_len": "10 mm", "m3": "3 mm",
                                            "bearing_d": "10.2 mm", "bearing_depth": "9.1 mm", "bar_w": "10 mm",
                                            "brace_w": "6 mm", "inner_w": "8 mm"})
    stand_shape(p, back=False)
    yi, ym = "nema17_w/2 + 4 - motorOffset", "nema17_w/2 + 4 + motorOffset"
    for sign, side in (("", "left"), ("-", "right")):
        p.slot("YZ", "stand_x", [sign + "(%s)" % yi, -10], [sign + "(%s)" % yi, "-bottom"], "inner_w", "stand_t",
               "Inner bar " + side, caption="Extra upright for the stator motor mount")
    p.cyl(["stand_x", 0, "-bottomAxis"], "16", "boss_len", axis="X", op="join", name="Screw boss",
          caption="Boss on the X screw axis (bottomAxis)")
    for sign, side in (("-", "right"), ("", "left")):
        p.cyl(["stand_x - 1", sign + "topRodsDist", 0], "rod_d + 0.3", "boss_len + 2", axis="X",
              name="Rod hole " + side, caption="Top rod hole")
    p.cyl(["stand_x - 1", 0, "-bottomAxis"], "bearing_d", "bearing_depth", axis="X", name="Bearing pocket",
          caption="Pocket on the X screw axis")
    p.cone(["stand_x + 8", 0, "-bottomAxis"], "10", "9", "2.1", axis="X", op="cut", name="Pocket lip",
           caption="Tapered lip that stops the bearing")
    n = 0
    for y in (yi, "-(%s)" % ym, "-(%s)" % yi, ym):
        for z in (-10, "-bottom"):
            n += 1
            p.cyl(["stand_x - 1", y, z], "m3", "stand_t + 2", axis="X", name="Screw hole %d" % n, caption="M3 hole")
    return p


def back_stand():
    p = Part("back_stand", "Back stand", {"stand_x": "92 mm", "stand_t": "5 mm", "boss_len": "10 mm", "m3": "3 mm",
                                          "bar_w": "10 mm", "brace_w": "6 mm"})
    stand_shape(p, back=True)
    h, zc = "nema14_holes/2", "-bottomAxis"
    corners = [("-" + h, zc + " - " + h), (h, zc + " - " + h), (h, zc + " + " + h), ("-" + h, zc + " + " + h)]
    p.outline("YZ", "stand_x", [(y, z, 4) for y, z in corners], "stand_t", "Motor plate", direction="negative",
              caption="NEMA14 face plate: hull() of four cylinders on the 26 mm pattern")
    for sign, side in (("-", "right"), ("", "left")):
        p.cyl(["stand_x - boss_len - 1", sign + "topRodsDist", 0], "rod_d + 0.2", "boss_len + 2", axis="X",
              name="Rod hole " + side, caption="Top rod hole")
        p.cyl(["stand_x - stand_t - 1", sign + "bottomRodsDist", "-bottom"], "m3", "stand_t + 2", axis="X",
              name="Lower hole " + side, caption="M3 hole to the bracket")
        p.cyl(["stand_x - stand_t - 1", sign + "(nema17_w/2 + 4 + motorOffset)", -10], "m3", "stand_t + 2", axis="X",
              name="Upper hole " + side, caption="M3 hole to the bracket and the rod clamp")
    for n, (y, z) in enumerate(corners, 1):
        p.cyl(["stand_x - 9", y, z], "m3", "10", axis="X", name="Motor screw hole %d" % n, caption="NEMA14 screw hole")
    p.cyl(["stand_x - 9", 0, zc], "22.2", "10", axis="X", name="Pilot hole", caption="NEMA14 pilot hole")
    return p


# ------------------------------------------------------------------ carriage and head
def x_carriage_plate():
    p = Part("x_carriage_plate", "X carriage plate", {"plate_z0": "2.5 mm", "plate_t": "7.5 mm", "m3_clear": "3.4 mm"})
    p.box(["carriage_x0", "-(topRodsDist + 5)", "plate_z0"], ["nema17_w", "2*(topRodsDist + 5)", "plate_t"], op="join",
          name="Plate", caption="hull() of two overlapping cubes is just a Box")
    p.box(["carriage_x0 - 1", "-43.5/2", -14], [503, 43.5, 20], name="Motor recess", caption="Recess for the Z motor body")
    p.cyl(["z_motor_x", 0, 0], "23", "11", name="Pilot hole", caption="Opening for the motor's pilot ring")
    for x, side in ((XL, "left"), (XR, "right")):
        p.cyl([x, 0, 0], "rod_d + 0.4", "120", name="Rod hole " + side, caption="Vertical guide rod hole")
    for sx in ("-", "+"):
        for sy in ("", "-"):
            p.cyl(["z_motor_x %s nema17_holes/2" % sx, sy + "nema17_holes/2", 0], "m3_clear", "20",
                  name="Motor screw hole %s%s" % (sx, sy or "+"), caption="Z motor screw hole, 31 mm pattern")
    side_holes = [("z_motor_x - nema17_holes/2", "topRodsDist - 4"), ("z_motor_x + nema17_holes/2", "topRodsDist - 3"),
                  ("z_motor_x", "topRodsDist - 4"), ("z_motor_x - nema17_holes/2", "-(topRodsDist - 4)"),
                  ("z_motor_x + nema17_holes/2", "-(topRodsDist - 4)"), ("z_motor_x", "-(topRodsDist - 4)")]
    for n, (x, y) in enumerate(side_holes, 1):
        p.cyl([x, y, -7], "m3_clear", "20", name="Side hole %d" % n, caption="Side hole near the top rod")
    return p


def z_carriage():
    p = Part("z_carriage", "Z carriage", {"zc_z0": "29 mm", "zc_h": "15 mm", "nut_ac": "6.28 + 0.5", "m3_tap": "3.2 mm",
                                          "slit_w": "0.5 mm"})
    p.outline("XY", "zc_z0", [(XL, 0, 4.5), (XL + " + 6", 3, 1.5), (XL + " + 6", -3, 1.5)], "zc_h", "Left bush",
              caption="hull() of three cylinders around the left rod")
    p.outline("XY", "zc_z0", [(XL, 0, 2.725), (XR, 0, 2.725), (XR, 3, 1.5), (XL, 3, 1.5)], "zc_h", "Web",
              caption="Web between the rods: four cylinders, joined")
    p.outline("XY", "zc_z0", [(XR, 0, 4.5), (XR + " - 6", 3, 1.5), (XR + " - 6", -3, 1.5)], "zc_h", "Right bush",
              caption="Right bush")
    for x, side in ((XL, "left"), (XR, "right")):
        p.cyl([x, 0, "zc_z0 - 1"], "rod_d + 0.3", "zc_h + 2", name="Rod hole " + side, caption="Guide rod hole")
    slits = [("Slit left", XL, -1.2, XL + " + 7", -1.2), ("Slit left end", XL + " + 7", -1.2, XL + " + 8", -3.2),
             ("Slit right", XR, -1.2, XR + " - 7", -1.2), ("Slit right end", XR + " - 7", -1.2, XR + " - 8", -3.2)]
    for name, x0, y0, x1, y1 in slits:
        p.slot("XY", "zc_z0 - 1", [x0, y0], [x1, y1], "slit_w", "zc_h + 2", name, op="cut",
               caption="Spring slit: a thin Slot, cut")
    r, c = "nut_ac/2", "nut_ac/2*" + S3
    p.polygon("XY", "zc_z0 + 5", [["z_motor_x + " + r, 0], ["z_motor_x + nut_ac/4", c], ["z_motor_x - nut_ac/4", c],
                                  ["z_motor_x - " + r, 0], ["z_motor_x - nut_ac/4", "-" + c],
                                  ["z_motor_x + nut_ac/4", "-" + c]], "20", "Nut pocket", op="cut",
              caption="Pocket for the Z lead-screw nut")
    p.cyl(["z_motor_x", 0, "zc_z0 - 1"], "m3_tap", "50", name="Lead screw hole", caption="Lead screw hole")
    for n, x in enumerate(("z_motor_x - 5", "z_motor_x + 5", "z_motor_x - 11.5", "z_motor_x + 11.5"), 1):
        p.cyl([x, -15, "zc_z0 + zc_h/2"], "m3_tap", "20", axis="Y", name="Head screw hole %d" % n,
              caption="Hole for the head mount screw")
    return p


def xz(x, z):
    """A point of a sketch on XZ: sketch y is -Z."""
    return ("z_motor_x + %s" % x if not str(x).startswith("-") else "z_motor_x - %s" % str(x)[1:],
            "-(head_z0 + %s)" % z if not str(z).startswith("-") else "-(head_z0 - %s)" % str(z)[1:])


def head_mount():
    p = Part("head_mount", "Head mount", {"head_z0": "29 mm", "head_y": "-8.5 mm", "plate_t": "4 mm", "m3_clear": "3.4 mm",
                                          "rib_w": "3 mm"})
    p.slot("XY", "head_z0", ["z_motor_x - 7", "head_y + 4.5"], ["z_motor_x + 7", "head_y + 4.5"], "rib_w", "30", "Rib",
           caption="Rib that meets the Z carriage: a Slot")
    r = 2

    def plate(name, pts, caption):
        p.outline("XZ", "head_y", [xz(x, z) + (r,) for x, z in pts], "plate_t", name, caption=caption)

    plate("Main plate", [(-17, 2), (10, 2), (10, 28), (-8, 28), (-29, 3)], "hull() of five cylinders: one outline")
    plate("Liner arm", [(10, 2), (10, 28), (28, 2), (28, 18)], "Arm for the wire liner")
    plate("Nozzle arm", [(-17, 2), (-29, 3), (-17, -18), (-29, -18)], "Arm down to the nozzle")
    plate("Gusset", [(-10, 2), (-17, -5)], "Small gusset")
    holes = [(-5, 8), (5, 8), (-5, 23), (5, 23), (-5, 22), (5, 22), (-5, 24), (5, 24), (-23, -3), (-23, -15),
             (24.5, 5), (24.5, 15)]
    for n, (x, z) in enumerate(holes, 1):
        p.cyl(["z_motor_x + %s" % x if x >= 0 else "z_motor_x - %s" % -x, -15,
               "head_z0 + %s" % z if z >= 0 else "head_z0 - %s" % -z], "m3_clear", "20", axis="Y",
              name="Hole %d" % n, caption="M3 hole")
    return p


def wire_liner():
    p = Part("wire_liner", "Wire liner", {"head_z0": "29 mm", "head_y": "-8.5 mm", "plate_t": "4 mm", "m3_clear": "3.4 mm",
                                          "block_t": "9 mm"})
    r = 2
    p.outline("XZ", "head_y", [xz(x, z) + (r,) for x, z in [(23, 2), (23, 18), (48, 2), (32, 18), (48, 4)]], "plate_t",
              "Plate", caption="hull() of five cylinders")
    p.outline("XZ", "head_y - block_t", [xz(x, z) + (r,) for x, z in [(32, 12), (32, 18), (48, 2), (48, 4)]], "block_t",
              "Block", caption="Thicker block for the wire channel")
    for n, z in enumerate((5, 15), 1):
        p.cyl(["z_motor_x + 24.5", -15, "head_z0 + %d" % z], "m3_clear", "20", axis="Y", name="Screw hole %d" % n,
              caption="Screw hole to the head mount")
    p.cyl(["z_motor_x + 24.5", "head_y - block_t", "head_z0 + 15"], "12", "block_t", axis="Y", name="Pocket",
          caption="12 mm pocket")
    p.cyl(["z_motor_x + 29.5", -15, "head_z0 + 20"], "2.4", "30", axis=[0.7071067811865476, 0, -0.7071067811865476],
          name="Wire channel", caption="rotate([0,135,0]) cylinder: the tilted wire channel")
    return p


def nozzle():
    p = Part("nozzle", "Nozzle", {"nozzle_zc": "0 mm", "nozzle_t": "5 mm", "m3_clear": "3.4 mm", "wire_d": "2.4 mm"})

    def pt(x, z):
        return ("z_motor_x - %s" % x, "-(nozzle_zc + %s)" % z if z >= 0 else "-(nozzle_zc - %s)" % -z)

    p.outline("XZ", "0", [pt(35, 6) + (1.7,), pt(35, -5) + (1.7,), pt(12, 6) + (1.7,), pt(12, -6) + (1.7,),
                          pt(23, 11) + (3,), pt(23, -11) + (3,)], "nozzle_t", "Body",
              caption="hull() of six cylinders of two sizes")
    p.box(["z_motor_x - 46", 3, "nozzle_zc - 6"], [10, 2, 6], op="join", name="Tip", caption="The tip: a Box")
    p.sketch("XZ", "0", "Notch sketch")
    p.cmd("sketch.ellipse", center=["z_motor_x - 36.8", "-(nozzle_zc - 10)"], major=["z_motor_x - 28.8", "-(nozzle_zc - 10)"],
          minor_radius="nozzle_t - 1")
    p.finish()
    p.extrude("nozzle_t", "Notch", op="cut", caption="scale([2,1,1]) cylinder: an Ellipse, cut")
    for n, z in enumerate((6, -6), 1):
        p.cyl(["z_motor_x - 23", -15, "nozzle_zc + %d" % z if z > 0 else "nozzle_zc - %d" % -z], "m3_clear", "20",
              axis="Y", name="Screw hole %d" % n, caption="Screw hole to the head mount")
    p.cyl(["z_motor_x - 53", 4, "nozzle_zc - 3"], "wire_d", "50", axis="X", name="Wire channel",
          caption="Wire channel through the tip")
    return p


def batch3():
    return [base_plate(), front_stand(), back_stand(), x_carriage_plate(), z_carriage(), head_mount(), wire_liner(),
            nozzle()]


def all_parts():
    return [
        x_nut_spacer(),
        roller("wire_roller_11", "11 mm", "7 mm", "3.3 mm"),
        roller("wire_roller_17", "17 mm", "14 mm", "3.4 mm"),
        roller("wire_roller_20", "20 mm", "17 mm", "3.3 mm"),
        cone_bushing(),
        hex_bushing(),
        end_bar(),
        z_column(),
        z_column_top(),
        z_column_cap(),
        z_rod_holder_bottom(),
        z_rod_holder_top(),
        back_rod_clamp(),
    ] + batch2() + batch3()
