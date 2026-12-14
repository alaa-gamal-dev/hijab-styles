#!/usr/bin/env python3
"""Turkish wrap (لفة تركية) pilot: deterministic flat-vector step illustrations.

One character rig + one palette. Every image of the style is built from the same
code, so the character, framing, background and scarf colour are identical in
all of them; only the fabric state, the hands and the arrows change per step.
"""
import math, os

W = H = 820

# ---------------------------------------------------------------- palette
BG        = "#6B445F"
BG_DEEP   = "#5A3752"
SCARF     = "#97738D"   # the mauve of the reference artwork (AppColors.cardDark)
SCARF_HI  = "#B592AA"
SCARF_SH  = "#7C5A73"
SCARF_DP  = "#5E4159"
CAP       = "#F4ECEC"
CAP_SH    = "#DACDD2"
SKIN      = "#F6CBAD"
SKIN_SH   = "#E7B192"
SKIN_DP   = "#CE9376"
BLUSH     = "#F0A099"
LIP       = "#E2898A"
LIP_DK    = "#C26C6E"
BROW      = "#5C4038"
IRIS      = "#5E3B2C"
PUPIL     = "#2A1B16"
LASH      = "#3A2630"
BLOUSE    = "#E4D3DF"
BLOUSE_SH = "#CDB7C8"
CREAM     = "#FFF8F3"
PLUM_DK   = "#3E2739"


def f(v):
    return f"{v:.1f}".rstrip("0").rstrip(".")


# ---------------------------------------------------------------- geometry
def catmull(pts, n=14, closed=False):
    p = list(pts)
    if closed:
        p = [p[-1]] + p + [p[0], p[1]]
    else:
        p = [p[0]] + p + [p[-1]]
    out = []
    for i in range(len(p) - 3):
        p0, p1, p2, p3 = p[i], p[i + 1], p[i + 2], p[i + 3]
        for j in range(n):
            t = j / n
            t2, t3 = t * t, t * t * t
            x = 0.5 * ((2 * p1[0]) + (-p0[0] + p2[0]) * t +
                       (2 * p0[0] - 5 * p1[0] + 4 * p2[0] - p3[0]) * t2 +
                       (-p0[0] + 3 * p1[0] - 3 * p2[0] + p3[0]) * t3)
            y = 0.5 * ((2 * p1[1]) + (-p0[1] + p2[1]) * t +
                       (2 * p0[1] - 5 * p1[1] + 4 * p2[1] - p3[1]) * t2 +
                       (-p0[1] + 3 * p1[1] - 3 * p2[1] + p3[1]) * t3)
            out.append((x, y))
    out.append(p[-2])
    return out


def normals(line):
    n = len(line)
    out = []
    for i in range(n):
        a = line[max(0, i - 1)]
        b = line[min(n - 1, i + 1)]
        dx, dy = b[0] - a[0], b[1] - a[1]
        L = math.hypot(dx, dy) or 1.0
        out.append((-dy / L, dx / L))
    return out


def ribbon(pts, w0, w1=None, n=16, smooth=True, taper=None):
    if w1 is None:
        w1 = w0
    line = catmull(pts, n=n) if smooth else list(pts)
    nrm = normals(line)
    m = len(line)
    left, right = [], []
    for i, (x, y) in enumerate(line):
        t = i / (m - 1)
        w = w0 + (w1 - w0) * t
        if taper:
            w *= taper(t)
        nx, ny = nrm[i]
        left.append((x + nx * w / 2, y + ny * w / 2))
        right.append((x - nx * w / 2, y - ny * w / 2))
    d = "M " + " L ".join(f"{f(x)} {f(y)}" for x, y in left)
    d += " A " + f(w1 / 2) + " " + f(w1 / 2) + " 0 0 1 " + f(right[-1][0]) + " " + f(right[-1][1])
    d += " L " + " L ".join(f"{f(x)} {f(y)}" for x, y in reversed(right))
    d += " A " + f(w0 / 2) + " " + f(w0 / 2) + " 0 0 1 " + f(left[0][0]) + " " + f(left[0][1])
    return d + " Z"


def blob(pts, smooth=True):
    line = catmull(pts, n=18, closed=True) if smooth else list(pts)
    return "M " + " L ".join(f"{f(x)} {f(y)}" for x, y in line) + " Z"


def ell(cx, cy, rx, ry, fill, op=None, rot=0):
    o = f' opacity="{op}"' if op else ""
    r = f' transform="rotate({f(rot)},{f(cx)},{f(cy)})"' if rot else ""
    return f'<ellipse cx="{f(cx)}" cy="{f(cy)}" rx="{f(rx)}" ry="{f(ry)}" fill="{fill}"{o}{r}/>'


# ---------------------------------------------------------------- character
def bg():
    return f'<rect width="{W}" height="{H}" fill="{BG}"/>' 


FACE = ("M 410 50 C 494 50 546 114 546 206 C 546 274 520 338 478 370 "
        "C 458 386 434 396 410 396 C 386 396 362 386 342 370 "
        "C 300 338 274 274 274 206 C 274 114 326 50 410 50 Z")

CAP_OUT = ("M 410 36 C 504 36 558 106 558 202 C 558 274 528 344 486 380 "
           "C 470 394 464 408 466 428 L 486 452 C 492 466 498 474 508 480 "
           "C 468 494 352 494 312 480 C 322 474 328 466 334 452 L 354 428 "
           "C 356 408 350 394 334 380 C 292 344 262 274 262 202 C 262 106 316 36 410 36 Z")

CAP_IN = ("M 410 88 C 475 88 518 146 518 226 C 518 296 468 358 436 395 "
          "C 424 405 414 408 410 408 C 406 408 396 405 384 395 "
          "C 352 358 302 296 302 226 C 302 146 345 88 410 88 Z")


def torso():
    s = []
    body = ("M 40 820 C 40 672 96 570 196 534 C 268 508 330 492 372 482 "
            "L 448 482 C 490 492 552 508 624 534 C 724 570 780 672 780 820 Z")
    s.append(f'<path d="{body}" fill="{BLOUSE}"/>')
    s.append(f'<path d="M 40 820 C 40 672 96 570 196 534 C 224 524 250 516 274 509 '
             f'C 202 566 182 690 180 820 Z" fill="{BLOUSE_SH}" opacity=".38"/>')
    s.append(f'<path d="M 780 820 C 780 672 724 570 624 534 C 596 524 570 516 546 509 '
             f'C 618 566 638 690 640 820 Z" fill="{BLOUSE_SH}" opacity=".38"/>')
    s.append(f'<path d="M 340 494 C 362 534 458 534 480 494 C 458 484 362 484 340 494 Z" '
             f'fill="{BLOUSE_SH}" opacity=".65"/>')
    return "".join(s)


def arm(pts, w0=134, w1=62):
    d = ribbon(pts, w0, w1, n=20)
    inner = ribbon([(p[0] + 12, p[1] + 8) for p in pts], w0 * 0.45, w1 * 0.4, n=20)
    return (f'<path d="{d}" fill="{BLOUSE}"/>'
            f'<path d="{inner}" fill="{BLOUSE_SH}" opacity=".3"/>'
            f'<path d="{d}" fill="none" stroke="{BLOUSE_SH}" stroke-width="2.5" opacity=".85"/>')


def cuff(cx, cy, ang, w=62, h=26):
    return (f'<g transform="translate({f(cx)},{f(cy)}) rotate({f(ang)})">'
            f'<rect x="{f(-w/2)}" y="{f(-h/2)}" width="{f(w)}" height="{f(h)}" rx="{f(h/2-2)}" '
            f'fill="{BLOUSE}" stroke="{BLOUSE_SH}" stroke-width="2.5"/></g>')


def neck():
    return (f'<path d="M 376 340 L 376 486 C 376 512 444 512 444 486 L 444 340 Z" fill="{SKIN}"/>'
            + ell(410, 368, 36, 24, SKIN_SH, .5))


def head():
    s = [f'<path d="{FACE}" fill="{SKIN}"/>']
    s.append(f'<path d="M 300 180 C 288 262 316 336 368 372 C 330 344 300 276 300 180 Z" fill="{SKIN_SH}" opacity=".45"/>')
    s.append(f'<path d="M 520 180 C 532 262 504 336 452 372 C 490 344 520 276 520 180 Z" fill="{SKIN_SH}" opacity=".45"/>')
    s.append(ell(336, 288, 29, 17, BLUSH, .3))
    s.append(ell(484, 288, 29, 17, BLUSH, .3))
    # brows
    s.append(f'<path d="{ribbon([(324,184),(352,170),(390,176)], 11, 6.5, n=12)}" fill="{BROW}"/>')
    s.append(f'<path d="{ribbon([(496,184),(468,170),(430,176)], 11, 6.5, n=12)}" fill="{BROW}"/>')
    # eyes
    for ex, sgn in ((352, 1), (468, -1)):
        s.append(ell(ex, 240, 25, 17, "#FFFFFF"))
        s.append(ell(ex, 241, 12.4, 12.4, IRIS))
        s.append(ell(ex, 242, 5.6, 5.6, PUPIL))
        s.append(ell(ex - 5, 236, 4.4, 4.4, "#FFFFFF", .95))
        s.append(ell(ex + 6, 248, 2.6, 2.6, "#FFFFFF", .5))
        s.append(f'<path d="M {ex-26} 234 A 26 19 0 0 1 {ex+26} 234" fill="none" '
                 f'stroke="{LASH}" stroke-width="5.5" stroke-linecap="round"/>')
        ox = ex + sgn * 26
        s.append(f'<path d="M {ox-1} 240 L {ox + sgn*8} 231" stroke="{LASH}" stroke-width="4.5" stroke-linecap="round"/>')
        s.append(f'<path d="M {ex-24} 250 A 24 16 0 0 0 {ex+24} 250" fill="none" '
                 f'stroke="{SKIN_DP}" stroke-width="1.6" opacity=".35"/>')
    # nose
    s.append(f'<path d="M 404 256 C 398 278 402 292 412 294" fill="none" stroke="{SKIN_DP}" '
             f'stroke-width="4" stroke-linecap="round" opacity=".65"/>')
    s.append(f'<path d="M 396 296 C 402 302 418 302 424 296" fill="none" stroke="{SKIN_DP}" '
             f'stroke-width="3.4" stroke-linecap="round" opacity=".45"/>')
    # lips
    s.append(f'<path d="M 382 328 C 392 317 404 324 410 324 C 416 324 428 317 438 328 '
             f'C 426 342 394 342 382 328 Z" fill="{LIP_DK}"/>')
    s.append(f'<path d="M 384 329 C 396 341 424 341 436 329 C 428 349 392 349 384 329 Z" fill="{LIP}"/>')
    return "".join(s)


def collar():
    return (f'<path d="M 56 820 C 56 690 110 596 210 558 C 276 532 330 516 372 506 '
            f'L 448 506 C 490 516 544 532 610 558 C 710 596 764 690 764 820 Z" fill="{BLOUSE}"/>'
            f'<path d="M 330 512 C 356 560 464 560 490 512 C 466 502 354 502 330 512 Z" fill="{BLOUSE_SH}" opacity=".55"/>')


def cap():
    return (f'<path d="{CAP_OUT} {CAP_IN}" fill="{CAP}" fill-rule="evenodd"/>'
            f'<path d="M 340 96 C 372 66 448 66 480 96" fill="none" stroke="{CAP_SH}" stroke-width="4" opacity=".8"/>'
            f'<path d="M 300 190 C 294 268 320 330 366 372" fill="none" stroke="{CAP_SH}" stroke-width="3" opacity=".55"/>'
            f'<path d="M 520 190 C 526 268 500 330 454 372" fill="none" stroke="{CAP_SH}" stroke-width="3" opacity=".55"/>')


def hand(cx, cy, ang, scale=1.0, pose="open", mirror=False):
    """Flat vector hand as one silhouette: palm, four finger bumps, thumb."""
    s = scale * (-1 if mirror else 1)
    a = math.radians(ang)
    ca, sa = math.cos(a), math.sin(a)

    def T(x, y):
        x, y = x * s, y * s
        return (cx + x * ca - y * sa, cy + x * sa + y * ca)

    if pose == "grip":
        pts = [(-15, 26), (-21, 6), (-28, -6), (-24, -16), (-15, -12),
               (-13, -26), (-4, -31), (-2, -22),
               (1, -34), (9, -30), (9, -20),
               (13, -29), (19, -25), (19, -16),
               (23, -23), (27, -16), (23, -8),
               (24, 8), (17, 26)]
    elif pose == "pinch":
        pts = [(-15, 26), (-21, 6), (-28, -6), (-24, -16), (-15, -12),
               (-13, -24), (-5, -29), (-3, -20),
               (0, -30), (8, -26), (8, -18),
               (12, -26), (18, -22), (18, -14),
               (22, -20), (26, -14), (22, -6),
               (24, 8), (17, 26)]
    else:
        pts = [(-15, 28), (-22, 6), (-30, -8), (-25, -20), (-16, -14),
               (-14, -36), (-5, -42), (-3, -32),
               (0, -46), (8, -42), (8, -31),
               (12, -41), (18, -37), (18, -26),
               (22, -33), (27, -25), (23, -15),
               (25, 8), (18, 28)]
    d = blob([T(x, y) for x, y in pts])
    out = [f'<path d="{d}" fill="{SKIN}"/>']
    for x0, y0, x1, y1 in ((-11, -16, -12, -26), (-1, -22, -2, -30),
                           (9, -20, 9, -28), (19, -16, 19, -24)):
        p0 = T(x0, y0)
        p1 = T(x1, y1)
        out.append(f'<path d="M {f(p0[0])} {f(p0[1])} L {f(p1[0])} {f(p1[1])}" stroke="{SKIN_DP}" '
                   f'stroke-width="{f(1.6*scale)}" opacity=".35" stroke-linecap="round"/>')
    return "".join(out)


def arrow(pts, label=None, label_pos=None, w=9, color=CREAM):
    d = "M " + " L ".join(f"{f(x)} {f(y)}" for x, y in catmull(pts, n=16))
    tipx, tipy = pts[-1]
    px, py = pts[-2]
    ang = math.degrees(math.atan2(tipy - py, tipx - px))
    head = (f'<g transform="translate({f(tipx)},{f(tipy)}) rotate({f(ang)})">'
            f'<path d="M 4 0 L -24 -14 L -17 0 L -24 14 Z" fill="{color}"/></g>')
    out = (f'<path d="{d}" fill="none" stroke="{PLUM_DK}" stroke-width="{w+7}" '
           f'stroke-linecap="round" opacity=".16"/>'
           f'<path d="{d}" fill="none" stroke="{color}" stroke-width="{w}" stroke-linecap="round"/>' + head)
    if label:
        lx, ly = label_pos or pts[len(pts) // 2]
        out += (f'<g><rect x="{f(lx-34)}" y="{f(ly-25)}" width="68" height="38" rx="19" fill="{CREAM}"/>'
                f'<text x="{f(lx)}" y="{f(ly+3)}" text-anchor="middle" font-family="Cairo" '
                f'font-size="23" font-weight="700" fill="{PLUM_DK}">{label}</text></g>')
    return out


def svg(body, extra_defs=""):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">'
            f'<defs><radialGradient id="glow" cx="50%" cy="40%" r="66%">'
            f'<stop offset="0%" stop-color="#7B5471"/><stop offset="100%" stop-color="{BG_DEEP}"/></radialGradient>'
            f'<linearGradient id="cloth" x1="0" y1="0" x2="0.35" y2="1">'
            f'<stop offset="0%" stop-color="{SCARF_HI}"/><stop offset="60%" stop-color="{SCARF}"/>'
            f'<stop offset="100%" stop-color="{SCARF_SH}"/></linearGradient>'
            f'<linearGradient id="clothV" x1="0" y1="0" x2="0" y2="1">'
            f'<stop offset="0%" stop-color="{SCARF_HI}"/><stop offset="100%" stop-color="{SCARF}"/></linearGradient>'
            f'{extra_defs}</defs>{body}</svg>')


def character(arms_pts, hands_spec, head_extra="", behind="", cap_on=True, arms_front=True):
    """Full figure: background, arms, torso, neck, head, cap, head fabric, hands."""
    s = [bg()]
    s.append(behind)
    if not arms_front:
        for p in arms_pts:
            s.append(arm(p))
    s.append(torso())
    if arms_front:
        for p in arms_pts:
            s.append(arm(p))
    s.append(neck())
    s.append(head())
    if cap_on:
        s.append(cap())
    s.append(head_extra)
    for h in hands_spec:
        s.append(hand(**h))
    return "".join(s)


if __name__ == "__main__":
    os.makedirs("/tmp/pilot/svg", exist_ok=True)
    arms = [[(160, 820), (146, 620), (250, 360)], [(660, 820), (674, 620), (570, 360)]]
    hands = [dict(cx=252, cy=370, ang=10, scale=1.35, pose="open"),
             dict(cx=568, cy=370, ang=-10, scale=1.35, pose="open", mirror=True)]
    open("/tmp/pilot/svg/base.svg", "w").write(svg(character(arms, hands)))
    print("ok")
