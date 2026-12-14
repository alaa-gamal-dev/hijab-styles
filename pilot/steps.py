#!/usr/bin/env python3
"""Turkish wrap (لفة تركية) — 11 step illustrations from one fixed rig."""
import math, os
import gen as g
from gen import (f, catmull, normals, ribbon, blob, ell, arrow, svg, character,
                 SCARF, SCARF_HI, SCARF_SH, SCARF_DP, CREAM, PLUM_DK, BLOUSE, SKIN_DP, W, H)

FILTERS = ('<filter id="soft" x="-30%" y="-30%" width="160%" height="160%">'
           '<feGaussianBlur stdDeviation="7"/></filter>'
           '<filter id="soft3" x="-30%" y="-30%" width="160%" height="160%">'
           '<feGaussianBlur stdDeviation="3"/></filter>'
           '<clipPath id="headclip"><path d="M 410 22 C 514 22 572 100 572 200 C 572 272 546 336 506 372 '
           'C 494 384 488 396 488 416 L 490 466 C 440 486 380 486 330 466 L 332 416 '
           'C 332 396 326 384 314 372 C 274 336 248 272 248 200 C 248 100 306 22 410 22 Z"/></clipPath>')


def face_open(top=96, side=104, bot=404):
    l, r = 410 - side, 410 + side
    return (f"M 410 {f(top)} C {f(410+side*0.60)} {f(top)} {f(r)} {f(top+58)} {f(r)} 226 "
            f"C {f(r)} 296 {f(410+side*0.54)} {f(bot-50)} {f(410+side*0.24)} {f(bot-13)} "
            f"C {f(410+side*0.13)} {f(bot-3)} 410 {f(bot)} 410 {f(bot)} "
            f"C 410 {f(bot)} {f(410-side*0.13)} {f(bot-3)} {f(410-side*0.24)} {f(bot-13)} "
            f"C {f(410-side*0.54)} {f(bot-50)} {f(l)} 296 {f(l)} 226 "
            f"C {f(l)} {f(top+58)} {f(410-side*0.60)} {f(top)} 410 {f(top)} Z")


def hood(top=96, side=104, bot=404, drape=None, fill="url(#cloth)"):
    inner = face_open(top, side, bot)
    if drape:
        dy = drape
        outer = ("M 410 22 C 514 22 572 100 572 200 C 572 272 546 336 506 372 "
                 "C 494 384 488 396 488 416 L 490 466 "
                 "C 532 500 580 536 602 592 C 614 624 608 652 594 674 "
                 f"C 542 718 472 752 410 {f(dy)} C 348 752 278 718 226 674 "
                 "C 212 652 206 624 218 592 C 240 536 288 500 330 466 L 332 416 "
                 "C 332 396 326 384 314 372 C 274 336 248 272 248 200 "
                 "C 248 100 306 22 410 22 Z")
    else:
        outer = ("M 410 22 C 514 22 572 100 572 200 C 572 272 546 336 506 372 "
                 "C 494 384 488 396 488 416 L 490 486 C 470 508 350 508 330 486 "
                 "L 332 416 C 332 396 326 384 314 372 C 274 336 248 272 248 200 "
                 "C 248 100 306 22 410 22 Z")
    s = [f'<path d="{inner}" fill="none" stroke="{SKIN_DP}" stroke-width="26" '
         f'opacity=".30" filter="url(#soft)"/>']
    s.append(f'<path d="{outer} {inner}" fill="{fill}" fill-rule="evenodd"/>')
    s.append(f'<path d="{inner}" fill="none" stroke="{SCARF_SH}" stroke-width="4" opacity=".85"/>')
    s.append(f'<path d="M {f(410-side*0.62)} {f(top+2)} C 410 {f(top-20)} '
             f'{f(410+side*0.62)} {f(top+2)} {f(410+side*0.88)} {f(top+46)}" fill="none" '
             f'stroke="{SCARF_HI}" stroke-width="5" opacity=".45" stroke-linecap="round"/>')
    return "".join(s)


def tail(pts, w0=120, w1=140, fill=SCARF):
    """Hanging panel of fabric with a soft hem."""
    line = catmull(pts, n=16)
    nrm = normals(line)
    m = len(line)
    left, right = [], []
    for i, (x, y) in enumerate(line):
        t = i / (m - 1)
        w = w0 + (w1 - w0) * t
        nx, ny = nrm[i]
        left.append((x + nx * w / 2, y + ny * w / 2))
        right.append((x - nx * w / 2, y - ny * w / 2))
    lx, ly = left[-1]
    rx, ry = right[-1]
    d = ("M " + " L ".join(f"{f(x)} {f(y)}" for x, y in left) +
         f" C {f(lx-4)} {f(ly+22)} {f(rx+4)} {f(ry+22)} {f(rx)} {f(ry)} " +
         "L " + " L ".join(f"{f(x)} {f(y)}" for x, y in reversed(right)) + " Z")
    fold = ribbon([(p[0] - w0 * 0.18, p[1] + 6) for p in pts], w0 * 0.24, w1 * 0.22, n=14)
    return (f'<path d="{d}" fill="{fill}"/>'
            f'<path d="{fold}" fill="{SCARF_SH}" opacity=".28"/>'
            f'<path d="{d}" fill="none" stroke="{SCARF_SH}" stroke-width="3" opacity=".7"/>')


def band(pts, w=96, fill=SCARF):
    d = ribbon(pts, w, w, n=16)
    shadow = ribbon([(p[0] + 2, p[1] + 12) for p in pts], w * 0.96, w * 0.96, n=16)
    body = (f'<path d="{shadow}" fill="{SCARF_DP}" opacity=".3" filter="url(#soft)"/>'
            f'<path d="{d}" fill="{fill}"/>'
            f'<path d="{d}" fill="none" stroke="{SCARF_DP}" stroke-width="3" opacity=".4"/>'
            f'<path d="{ribbon([(p[0], p[1]-w*0.26) for p in pts], w*0.22, w*0.22, n=16)}" '
            f'fill="{SCARF_HI}" opacity=".5"/>'
            f'<path d="{ribbon([(p[0], p[1]+w*0.34) for p in pts], w*0.18, w*0.18, n=16)}" '
            f'fill="{SCARF_DP}" opacity=".2"/>')
    return f'<g clip-path="url(#headclip)">{body}</g>'


def ghost(pts, w0=90, w1=96):
    d = ribbon(pts, w0, w1, n=16)
    return (f'<path d="{d}" fill="{SCARF_DP}" opacity=".16"/>'
            f'<path d="{d}" fill="none" stroke="{CREAM}" stroke-width="4" opacity=".8" '
            f'stroke-dasharray="13 11"/>')


def pin(x, y, r=11):
    return (f'<circle cx="{x}" cy="{y}" r="{r+4}" fill="{PLUM_DK}" opacity=".15"/>'
            f'<circle cx="{x}" cy="{y}" r="{r}" fill="{CREAM}"/>'
            f'<circle cx="{x}" cy="{y}" r="{r*0.46}" fill="{PLUM_DK}" opacity=".5"/>'
            f'<circle cx="{x-3}" cy="{y-3}" r="{r*0.26}" fill="#FFFFFF" opacity=".95"/>')


def badge(n):
    return (f'<g><circle cx="62" cy="62" r="29" fill="{CREAM}"/>'
            f'<text x="62" y="74" text-anchor="middle" font-family="Cairo" font-size="33" '
            f'font-weight="700" fill="{PLUM_DK}">{n}</text></g>')


def arms_for(hands):
    out = []
    for (hx, hy), side in hands:
        sx = 150 if side == "L" else 670
        out.append([(sx, 840), (sx + (-30 if side == "L" else 30), 680), (hx, hy + 46)])
    return out


# ------------------------------------------------------------------ steps
def s1():
    """Under-cap on."""
    hands = [((302, 322), "L"), ((518, 322), "R")]
    return dict(hands=[dict(cx=302, cy=322, ang=18, scale=1.3, pose="open"),
                       dict(cx=518, cy=322, ang=-18, scale=1.3, pose="open", mirror=True)],
                arms=arms_for(hands), head_extra="", arrows="")


def s2():
    """Square folded into a triangle, held in front of the chest."""
    tri = "M 236 440 L 584 440 L 410 720 Z"
    fabric = (f'<path d="{tri}" fill="{SCARF}"/>'
              f'<path d="M 410 448 L 268 448 L 410 700 Z" fill="{SCARF_HI}" opacity=".22"/>'
              f'<path d="{tri}" fill="none" stroke="{SCARF_SH}" stroke-width="4"/>'
              f'<path d="M 410 452 L 410 700" stroke="{SCARF_SH}" stroke-width="4" opacity=".35"/>')
    hands = [((236, 430), "L"), ((584, 430), "R")]
    return dict(hands=[dict(cx=236, cy=430, ang=-14, scale=1.26, pose="pinch"),
                       dict(cx=584, cy=430, ang=14, scale=1.26, pose="pinch", mirror=True)],
                arms=arms_for(hands), head_extra=fabric, arrows="", arms_front=True)


def s3():
    """Scarf on the head, both tails in front, equal."""
    h = hood(top=96, side=104, bot=404)
    t = (tail([(278, 318), (262, 500), (284, 650)], 96, 142) +
         tail([(542, 318), (558, 500), (536, 650)], 96, 142))
    hands = [((300, 352), "L"), ((520, 352), "R")]
    return dict(hands=[dict(cx=300, cy=352, ang=14, scale=1.26, pose="grip"),
                       dict(cx=520, cy=352, ang=-14, scale=1.26, pose="grip", mirror=True)],
                arms=arms_for(hands), head_extra=h + t, cap_on=False, arms_front=True,
                arrows=arrow([(268, 440), (262, 512)], "شد", (198, 478), w=8) +
                       arrow([(552, 440), (558, 512)], "شد", (622, 478), w=8))


def s4():
    """Tails taken back behind the head."""
    h = hood(top=96, side=104, bot=404)
    gh = (ghost([(300, 380), (282, 470), (350, 530)]) +
          ghost([(520, 380), (538, 470), (470, 530)]))
    hands = [((284, 400), "L"), ((536, 400), "R")]
    return dict(hands=[dict(cx=284, cy=400, ang=46, scale=1.24, pose="grip"),
                       dict(cx=536, cy=400, ang=-46, scale=1.24, pose="grip", mirror=True)],
                arms=arms_for(hands), head_extra=h + gh, cap_on=False, arms_front=True,
                arrows=arrow([(292, 352), (272, 452)], "", None, w=8) +
                       arrow([(528, 352), (548, 452)], "", None, w=8))


def s5():
    """Tails crossed at the nape, brought forward, right one longer."""
    h = hood(top=104, side=104, bot=402)
    t = (tail([(280, 318), (262, 448), (290, 572)], 104, 96) +
         tail([(540, 318), (560, 508), (558, 706)], 108, 120))
    hands = [((292, 486), "L"), ((552, 500), "R")]
    return dict(hands=[dict(cx=292, cy=486, ang=4, scale=1.24, pose="grip"),
                       dict(cx=552, cy=500, ang=-4, scale=1.24, pose="grip", mirror=True)],
                arms=arms_for(hands), head_extra=h + t, cap_on=False, arms_front=True,
                arrows=arrow([(574, 566), (582, 656)], "شد", (648, 612), w=8))


def s6():
    """Long right tail wrapped diagonally across the crown."""
    h = hood(top=150, side=104, bot=400)
    b = band([(556, 330), (536, 216), (486, 130), (410, 92), (342, 118), (300, 196)], 96)
    t = tail([(534, 360), (552, 500), (556, 620)], 108, 122)
    hands = [((266, 218), "R"), ((556, 470), "L")]
    return dict(hands=[dict(cx=266, cy=218, ang=-34, scale=1.14, pose="pinch"),
                       dict(cx=556, cy=470, ang=-4, scale=1.2, pose="grip", mirror=True)],
                arms=arms_for(hands), head_extra=h + b + t, cap_on=False, arms_front=False,
                arrows=arrow([(520, 300), (492, 200), (430, 140), (362, 146)], "لف", (610, 316), w=9))


def s7():
    """Pin the band end at the left temple."""
    h = hood(top=150, side=104, bot=400)
    b = band([(556, 330), (536, 216), (486, 130), (410, 92), (342, 118), (300, 196)], 96)
    hands = [((266, 212), "R")]
    return dict(hands=[dict(cx=266, cy=212, ang=-26, scale=1.14, pose="pinch")],
                arms=arms_for(hands), head_extra=h + b + pin(296, 200), cap_on=False, arms_front=False,
                arrows=arrow([(198, 276), (246, 230)], "ثبّت", (146, 330), w=8))


def s8():
    """Second wrap, above the first."""
    h = hood(top=150, side=104, bot=400)
    b1 = band([(556, 330), (536, 216), (486, 130), (410, 92), (342, 118), (300, 196)], 96)
    b2 = band([(298, 236), (346, 150), (410, 116), (476, 142), (530, 232)], 88)
    hands = [((270, 250), "L")]
    return dict(hands=[dict(cx=270, cy=250, ang=26, scale=1.14, pose="pinch")],
                arms=arms_for(hands), head_extra=h + b1 + b2 + pin(296, 200), cap_on=False, arms_front=False,
                arrows=arrow([(318, 288), (410, 190), (508, 214)], "لف", (410, 148), w=9))


def s9():
    """Tuck the end under the band."""
    h = hood(top=150, side=104, bot=398)
    b1 = band([(556, 330), (536, 216), (486, 130), (410, 92), (342, 118), (300, 196)], 96)
    b2 = band([(298, 236), (346, 150), (410, 116), (476, 142), (530, 232)], 88)
    stub = ribbon([(530, 232), (556, 280), (548, 322)], 74, 58, n=14)
    hands = [((548, 300), "R")]
    return dict(hands=[dict(cx=548, cy=300, ang=-44, scale=1.22, pose="pinch", mirror=True)],
                arms=arms_for(hands),
                head_extra=h + b1 + b2 + f'<path d="{stub}" fill="{SCARF}"/>' +
                           f'<path d="{stub}" fill="none" stroke="{SCARF_SH}" stroke-width="3"/>' + pin(300, 200), cap_on=False, arms_front=False,
                arrows=arrow([(626, 372), (572, 320)], "دخّل", (656, 414), w=8))


def s10():
    """Lift the front edge for volume."""
    h = hood(top=178, side=104, bot=396)
    b1 = band([(556, 336), (536, 226), (486, 144), (410, 108), (342, 132), (300, 208)], 92)
    b2 = band([(298, 252), (346, 166), (410, 132), (476, 158), (530, 248)], 86)
    hands = [((288, 258), "L"), ((532, 258), "R")]
    return dict(hands=[dict(cx=288, cy=258, ang=18, scale=1.14, pose="grip"),
                       dict(cx=532, cy=258, ang=-18, scale=1.14, pose="grip", mirror=True)],
                arms=arms_for(hands), head_extra=h + b1 + b2 + pin(296, 214), cap_on=False, arms_front=False,
                arrows=arrow([(306, 250), (282, 198)], "", None, w=8) +
                       arrow([(514, 250), (538, 198)], "", None, w=8) +
                       f'<text x="182" y="132" font-family="Cairo" font-size="30" font-weight="700" '
                       f'fill="{PLUM_DK}" text-anchor="middle">شد لفوق</text>')


def s11():
    """Final look."""
    h = hood(top=170, side=104, bot=396, drape=772)
    b1 = band([(556, 336), (536, 226), (486, 144), (410, 108), (342, 132), (300, 208)], 92)
    b2 = band([(298, 252), (346, 166), (410, 132), (476, 158), (530, 248)], 86)
    return dict(hands=[], arms=[], head_extra=h + b1 + b2 + pin(302, 210), arrows="", cap_on=False)


STEPS = [s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11]

TEXTS = [
    "ارفعي شعرك لأعلى وثبّتيه، ثم اسحبي البندانة القطنية من الجبهة للخلف حتى تغطي الشعر والأذنين بالكامل. اضغطي بإصبعيك على جانبي الرأس للتأكد أن كل خصلة دخلت تحت البندانة.",
    "افتحي الإيشارب المربع واطويه على شكل مثلث كبير، وامسكي الطرفين العُلويين بيديك الاثنتين أمام صدرك والحرف الطويل في الأعلى.",
    "ضعي الحرف الطويل على مقدمة الرأس فوق البندانة بحيث يغطي خط الشعر، ثم اسحبي الطرفين لأسفل بالتساوي حتى يستقر الحرف على الجبهة ويصبح الطرفان متساويين أمام كتفيك.",
    "خذي الطرفين إلى الخلف مرة واحدة، واعقديهما على شكل X عند أسفل الرقبة من الخلف مع شد بسيط لأسفل، حتى يصبح الرأس محاطًا بالقماش من كل الجهات.",
    "أعيدي الطرفين إلى الأمام فوق كتفيك، واجعلي الطرف اليمين أطول من الشمال، ثم ارفعي الطرف اليمين الطويل من عند أسفل الأذن.",
    "لفّي الطرف اليمين قطريًا فوق أعلى الرأس حتى الجانب الشمال، مع شد مستمر في اتجاه السهم، حتى يتكوّن حزام عريض يميل على الجبهة.",
    "ثبّتي نهاية الشريط بدبوس عند الجانب الشمال تحت حرف اللفة، حتى يختفي الدبوس ولا يظهر.",
    "كمّلي الطرف الزائد لفّة ثانية حول الرأس، أعلى قليلًا من اللفة الأولى، وأدخلي حرفها تحت اللفة الأولى عند الجانب اليمين.",
    "اسحبي الطرف المتبقي وأدخليه داخل اللفة عند الجانب اليمين بإصبعك، وافرديه طبقة مسطحة بدون كسر.",
    "شدّي حرف اللفة الأمامي لأعلى قليلًا حتى يتكوّن حجم خفيف فوق الجبهة، وافردي الجانبين على الوجه بالراحة.",
    "اللفة جاهزة: الحرف الأمامي مرتفع عن الحاجبين، والجانبان مفرودان، والدبوس مخفي تحت اللفة. عدّلي أي كرمشة بإصبعك على الجانبين.",
]

COVER = "/tmp/pilot/svg/cover.svg"


def write_cover():
    d = s11()
    body = character(d["arms"], d["hands"], d["head_extra"], d.get("behind", ""),
                     cap_on=d.get("cap_on", True), arms_front=d.get("arms_front", True))
    open(COVER, "w").write(svg(body))


if __name__ == "__main__":
    os.makedirs("/tmp/pilot/svg", exist_ok=True)
    for i, fn in enumerate(STEPS, 1):
        d = fn()
        body = character(d["arms"], d["hands"], d["head_extra"], d.get("behind", ""),
                         cap_on=d.get("cap_on", True), arms_front=d.get("arms_front", True)) + d["arrows"] + badge(i)
        open(f"/tmp/pilot/svg/step{i:02d}.svg", "w").write(svg(body, FILTERS))
    write_cover()
    print("wrote", len(STEPS))
