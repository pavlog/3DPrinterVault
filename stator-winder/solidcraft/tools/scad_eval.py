"""A small evaluator for the subset of OpenSCAD that BLDSWire.scad uses.
It answers one question: is a point inside the solid that an OpenSCAD module
describes? The SolidCraft rebuild is checked against it, because OpenSCAD
itself is not needed for that.
Supported: variables, arithmetic, vectors, ?:, module definitions and calls,
translate / rotate / scale / color, cube, cylinder (d, r, r1, r2, h, $fn),
union, difference, hull, for, the modifiers # (kept) and * (dropped).
Deliberate difference from OpenSCAD: a cylinder with $fn >= 32 is treated as
a true circle (OpenSCAD draws a polygon). A cylinder with a small $fn, such as
the hexagons, is the exact polygon.
hull() is only evaluated when its children form a prism (same extent along one
axis); anything else raises NotAPrism.
"""
import math
import re
from pathlib import Path
import numpy as np

class NotAPrism(Exception):
    pass

# ---------------------------------------------------------------- tokens
TOKEN = re.compile(r"\s*(?:(\d+\.\d*|\.\d+|\d+)|([A-Za-z_$][A-Za-z_0-9]*)|(\"[^\"]*\")|(.))")

def tokenize(text):
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    text = re.sub(r"//[^\n]*", "", text)
    out = []
    for num, ident, string, other in TOKEN.findall(text):
        if num:
            out.append(("num", float(num)))
        elif ident:
            out.append(("id", ident))
        elif string:
            out.append(("str", string[1:-1]))
        elif other.strip():
            out.append(("op", other))
    out.append(("eof", None))
    return out

# ---------------------------------------------------------------- parser
class Parser:
    def __init__(self, tokens):
        self.t, self.i = tokens, 0
    def peek(self, k=0):
        return self.t[self.i + k]
    def next(self):
        tok = self.t[self.i]
        self.i += 1
        return tok
    def accept(self, value):
        if self.peek() == ("op", value):
            self.i += 1
            return True
        return False
    def expect(self, value):
        if not self.accept(value):
            raise SyntaxError("expected %r, got %r at token %d" % (value, self.peek(), self.i))
    # statements -----------------------------------------------------
    def statements(self, end):
        out = []
        while self.peek() != end:
            s = self.statement()
            if s is not None:
                out.append(s)
        return out
    def statement(self):
        if self.accept(";"):
            return None
        kind, val = self.peek()
        if kind == "id" and val == "module":
            self.next()
            name = self.next()[1]
            self.expect("(")
            params = self.arguments()
            self.expect("{")
            body = self.statements(("op", "}"))
            self.expect("}")
            return ("module", name, params, body)
        if kind == "id" and self.peek(1) == ("op", "="):
            self.next()
            self.next()
            e = self.expr()
            self.expect(";")
            return ("assign", val, e)
        return self.instantiation()
    def instantiation(self):
        mods = ""
        while self.peek()[0] == "op" and self.peek()[1] in "#*%!":
            mods += self.next()[1]
        name = self.next()[1]
        self.expect("(")
        if name == "for":
            var = self.next()[1]
            self.expect("=")
            rng = self.expr()
            self.expect(")")
            args = [(var, rng)]
        else:
            args = self.arguments()
        if self.accept(";"):
            children = []
        elif self.accept("{"):
            children = self.statements(("op", "}"))
            self.expect("}")
        else:
            child = self.statement()
            children = [child] if child is not None else []
        return ("inst", mods, name, args, children)
    def arguments(self):
        args = []
        while not self.accept(")"):
            if self.peek()[0] == "id" and self.peek(1) == ("op", "="):
                name = self.next()[1]
                self.next()
                args.append((name, self.expr()))
            else:
                args.append((None, self.expr()))
            self.accept(",")
        return args
    # expressions ----------------------------------------------------
    def expr(self):
        c = self.additive()
        if self.accept("?"):
            a = self.expr()
            self.expect(":")
            b = self.expr()
            return ("?", c, a, b)
        return c
    def additive(self):
        left = self.term()
        while self.peek()[0] == "op" and self.peek()[1] in "+-":
            op = self.next()[1]
            left = (op, left, self.term())
        return left
    def term(self):
        left = self.unary()
        while self.peek()[0] == "op" and self.peek()[1] in "*/":
            op = self.next()[1]
            left = (op, left, self.unary())
        return left
    def unary(self):
        if self.accept("-"):
            return ("neg", self.unary())
        if self.accept("+"):
            return self.unary()
        return self.atom()
    def atom(self):
        kind, val = self.next()
        if kind == "num":
            return ("num", val)
        if kind == "str":
            return ("str", val)
        if kind == "id":
            return ("var", val)
        if val == "(":
            e = self.expr()
            self.expect(")")
            return e
        if val == "[":
            items = []
            while not self.accept("]"):
                items.append(self.expr())
                if self.accept(":"):
                    items.append(":")
                self.accept(",")
            if ":" in items:
                return ("range", [x for x in items if x != ":"])
            return ("vec", items)
        raise SyntaxError("unexpected %r" % (val,))

def ev(e, env):
    k = e[0]
    if k == "num" or k == "str":
        return e[1]
    if k == "var":
        if e[1] in ("true", "false"):
            return e[1] == "true"
        return env[e[1]]
    if k == "neg":
        return -ev(e[1], env)
    if k == "vec":
        return [ev(x, env) for x in e[1]]
    if k == "range":
        v = [ev(x, env) for x in e[1]]
        a, step, b = (v[0], 1, v[1]) if len(v) == 2 else v
        n = int(math.floor((b - a) / step + 1e-9)) + 1
        return [a + i * step for i in range(n)]
    if k == "?":
        return ev(e[2], env) if ev(e[1], env) else ev(e[3], env)
    a, b = ev(e[1], env), ev(e[2], env)
    return {"+": a + b, "-": a - b, "*": a * b, "/": a / b if k == "/" else None}[k] if k != "/" else a / b

# ---------------------------------------------------------------- solids
def rot(deg):
    x, y, z = [math.radians(a) for a in deg]
    cx, sx, cy, sy, cz, sz = math.cos(x), math.sin(x), math.cos(y), math.sin(y), math.cos(z), math.sin(z)
    rx = np.array([[1, 0, 0], [0, cx, -sx], [0, sx, cx]])
    ry = np.array([[cy, 0, sy], [0, 1, 0], [-sy, 0, cy]])
    rz = np.array([[cz, -sz, 0], [sz, cz, 0], [0, 0, 1]])
    m = np.eye(4)
    m[:3, :3] = rz @ ry @ rx
    return m

def affine(scale=None, shift=None):
    m = np.eye(4)
    if scale is not None:
        m[0, 0], m[1, 1], m[2, 2] = scale
    if shift is not None:
        m[:3, 3] = shift
    return m

class Node:
    """kind: cube | cyl | union | diff | hull. m: 4x4 placement in the parent."""
    def __init__(self, kind, m=None, children=(), **data):
        self.kind, self.m, self.children, self.data = kind, np.eye(4) if m is None else m, list(children), data
    # points of the node's own solid, in the parent's frame (for hull, bounds)
    def cloud(self):
        if self.kind == "cube":
            sx, sy, sz = self.data["size"]
            pts = np.array([[x, y, z] for x in (0, sx) for y in (0, sy) for z in (0, sz)], float)
        elif self.kind == "cyl":
            n = int(self.data["fn"]) if self.data["fn"] < 32 else 720
            a = np.arange(n) * 2 * math.pi / n
            ring = np.column_stack([np.cos(a), np.sin(a)])
            h, r1, r2 = self.data["h"], self.data["r1"], self.data["r2"]
            pts = np.vstack([np.column_stack([ring * r1, np.zeros(n)]), np.column_stack([ring * r2, np.full(n, h)])])
        elif self.kind == "diff":
            pts = self.children[0].cloud() if self.children else np.zeros((0, 3))
        else:
            parts = [c.cloud() for c in self.children]
            pts = np.vstack(parts) if parts else np.zeros((0, 3))
        return pts @ self.m[:3, :3].T + self.m[:3, 3]
    def inside(self, p):
        inv = np.linalg.inv(self.m)
        q = p @ inv[:3, :3].T + inv[:3, 3]
        k = self.kind
        if k == "cube":
            s = self.data["size"]
            return np.all((q >= 0) & (q <= np.array(s)), axis=1)
        if k == "cyl":
            h, r1, r2, fn = self.data["h"], self.data["r1"], self.data["r2"], self.data["fn"]
            z = q[:, 2]
            r = r1 + (r2 - r1) * np.clip(z / h, 0, 1)
            if fn >= 32:
                radial = np.hypot(q[:, 0], q[:, 1]) <= r
            else:
                ang = np.arctan2(q[:, 1], q[:, 0])
                sector = 2 * math.pi / fn
                rel = np.mod(ang, sector) - sector / 2
                radial = np.hypot(q[:, 0], q[:, 1]) * np.cos(rel) <= r * math.cos(sector / 2)
            return radial & (z >= 0) & (z <= h)
        if k == "union":
            res = np.zeros(len(q), bool)
            for c in self.children:
                res |= c.inside(q)
            return res
        if k == "diff":
            if not self.children:
                return np.zeros(len(q), bool)
            res = self.children[0].inside(q)
            for c in self.children[1:]:
                res &= ~c.inside(q)
            return res
        if k == "hull":
            return self.hull_inside(q)
        raise ValueError(k)
    def hull_inside(self, q):
        if "prism" not in self.data:
            pts = np.vstack([c.cloud() for c in self.children])
            for axis in range(3):
                vals = np.unique(np.round(pts[:, axis], 6))
                if len(vals) == 2:
                    others = [a for a in range(3) if a != axis]
                    lo = pts[np.isclose(pts[:, axis], vals[0], atol=1e-5)][:, others]
                    hi = pts[np.isclose(pts[:, axis], vals[1], atol=1e-5)][:, others]
                    h_lo, h_hi = convex_hull(lo), convex_hull(hi)
                    if len(h_lo) != len(h_hi) or not np.allclose(h_lo, h_hi, atol=1e-5):
                        continue
                    self.data["prism"] = (axis, vals[0], vals[1], others, h_lo)
                    break
            else:
                raise NotAPrism("hull() whose children do not form a prism")
        axis, lo, hi, others, poly = self.data["prism"]
        ok = (q[:, axis] >= lo) & (q[:, axis] <= hi)
        a, b = poly, np.roll(poly, -1, axis=0)
        idx = np.flatnonzero(ok)      # only points inside the slab need the polygon test
        for start in range(0, len(idx), 4096):
            sel = idx[start:start + 4096]
            xy = q[sel][:, others]
            cross = ((b[:, 0] - a[:, 0])[None, :] * (xy[:, 1][:, None] - a[:, 1][None, :])
                     - (b[:, 1] - a[:, 1])[None, :] * (xy[:, 0][:, None] - a[:, 0][None, :]))
            ok[sel] = np.all(cross >= -1e-9, axis=1)
        return ok

def convex_hull(pts):
    """Andrew's monotone chain; counter-clockwise."""
    p = np.unique(np.round(pts, 7), axis=0)
    p = p[np.lexsort((p[:, 1], p[:, 0]))]
    def half(points):
        out = []
        for x in points:
            while len(out) >= 2 and ((out[-1][0] - out[-2][0]) * (x[1] - out[-2][1])
                                     - (out[-1][1] - out[-2][1]) * (x[0] - out[-2][0])) <= 1e-12:
                out.pop()
            out.append(x)
        return out
    lower, upper = half(p), half(p[::-1])
    return np.array(lower[:-1] + upper[:-1])

# ---------------------------------------------------------------- build
class Model:
    def __init__(self, text):
        self.ast = Parser(tokenize(text)).statements(("eof", None))
        self.modules = {s[1]: s for s in self.ast if s[0] == "module"}
        self.env = {"$preview": False, "$fn": 0}
        for s in self.ast:
            if s[0] == "assign":
                self.env[s[1]] = ev(s[2], self.env)
        self.hulls = 0
    def build(self, stmts, env):
        env = dict(env)
        for s in stmts:
            if s[0] == "assign":
                env[s[1]] = ev(s[2], env)
        nodes = []
        for s in stmts:
            if s[0] == "inst":
                n = self.inst(s, env)
                if n is not None:
                    nodes.append(n)
        return nodes
    def inst(self, s, env):
        _, mods, name, args, children = s
        if "*" in mods or "%" in mods:
            return None
        if name == "for":
            var, rng = args[0]
            kids = []
            for v in ev(rng, env):
                kids += self.build(children, dict(env, **{var: v}))
            return Node("union", children=kids)
        pos = [ev(e, env) for n, e in args if n is None]
        named = {n: ev(e, env) for n, e in args if n is not None}
        if name in ("translate", "rotate", "scale", "color", "union", "difference", "hull"):
            kids = self.build(children, env)
            if name == "translate":
                return Node("union", affine(shift=pos[0]), kids)
            if name == "rotate":
                return Node("union", rot(pos[0]), kids)
            if name == "scale":
                return Node("union", affine(scale=pos[0]), kids)
            if name == "difference":
                return Node("diff", children=kids)
            if name == "hull":
                self.hulls += 1
                return Node("hull", children=kids)
            return Node("union", children=kids)
        if name == "cube":
            size = pos[0] if isinstance(pos[0], list) else [pos[0]] * 3
            return Node("cube", size=size)
        if name == "cylinder":
            h = named.get("h", pos[0] if pos else 1)
            if "d" in named:
                r1 = r2 = named["d"] / 2
            elif "r" in named:
                r1 = r2 = named["r"]
            else:
                r1, r2 = named.get("r1", 1), named.get("r2", 1)
            fn = named.get("$fn", env.get("$fn", 0))
            return Node("cyl", h=h, r1=r1, r2=r2, fn=fn)
        mod = self.modules[name]
        local = dict(env)
        for i, (pname, default) in enumerate(mod[2]):
            if pname is None:      # parameter without default: name is in the expr slot
                pname, default = default[1], None
            if pname in named:
                local[pname] = named[pname]
            elif i < len(pos):
                local[pname] = pos[i]
            elif default is not None:
                local[pname] = ev(default, env)
        for k, v in named.items():
            if k.startswith("$"):
                local[k] = v
        return Node("union", children=self.build(mod[3], local))
    def solid(self, module_name):
        env = dict(self.env)
        env["$fn"] = 128
        return Node("union", children=self.build(self.modules[module_name][3], env))

def load_part(openscad_dir, name):
    """The solid of openscad/parts/<name>.scad as a Node, and its Model."""
    d = Path(openscad_dir)
    text = (d / "common.scad").read_text() + "\n" + (d / "parts" / (name + ".scad")).read_text()
    text = re.sub(r"include\s*<[^>]*>", "", text)
    text = re.sub(r"^%s\(\);\s*$" % re.escape(name), "", text, flags=re.M)
    model = Model(text)
    return model.solid(name), model

if __name__ == "__main__":
    import sys
    base = Path(sys.argv[1])
    rng = np.random.default_rng(1)
    for f in sorted((base / "parts").glob("*.scad")):
        try:
            node, model = load_part(base, f.stem)
            cloud = node.cloud()
            lo, hi = cloud.min(axis=0), cloud.max(axis=0)
            pts = rng.uniform(lo, hi, size=(40000, 3))
            frac = node.inside(pts).mean()
            print("%-22s hulls %2d  bounds %s .. %s  volume ~ %.0f mm3" % (
                f.stem, model.hulls, np.round(lo, 2), np.round(hi, 2), frac * np.prod(hi - lo)))
        except NotAPrism as e:
            print("%-22s NOT A PRISM: %s" % (f.stem, e))
