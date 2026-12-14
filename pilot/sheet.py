#!/usr/bin/env python3
"""Contact sheet: all pilot steps in one look."""
import os, html
import steps as S

CELL = 430
COLS = 3

rows = []
for i, fn in enumerate(S.STEPS, 1):
    rows.append((i, f"step{i:02d}.png", S.TEXTS[i - 1]))

cells = ""
for i, img, txt in rows:
    cells += (f'<div class="cell"><img src="file:///tmp/pilot/png/{img}">'
              f'<div class="cap"><span class="num">{i}</span><p>{html.escape(txt)}</p></div></div>')

doc = f"""<!doctype html><html dir="rtl" lang="ar"><head><meta charset="utf-8"><style>
@font-face{{font-family:Cairo;src:url('file:///tmp/hs/assets/fonts/Cairo-600.ttf');font-weight:600}}
@font-face{{font-family:Cairo;src:url('file:///tmp/hs/assets/fonts/Cairo-700.ttf');font-weight:700}}
@font-face{{font-family:Baloo;src:url('file:///tmp/hs/assets/fonts/BalooBhaijaan2-700.ttf');font-weight:700}}
*{{box-sizing:border-box}}
body{{margin:0;background:#F0ECFA;font-family:Cairo,sans-serif;color:#241E28;padding:34px 30px 30px}}
h1{{font-family:Baloo,sans-serif;font-size:34px;margin:0 0 4px;color:#4A3149}}
.sub{{font-size:15px;color:#6E6577;margin:0 0 24px}}
.grid{{display:grid;grid-template-columns:repeat({COLS},{CELL}px);gap:20px;justify-content:center}}
.cell{{background:#fff;border-radius:20px;overflow:hidden;border:1px solid #EEE8F3}}
.cell img{{width:{CELL}px;height:{CELL}px;display:block}}
.cap{{padding:10px 12px 12px;display:flex;gap:8px;align-items:flex-start}}
.num{{flex:0 0 26px;height:26px;border-radius:13px;background:#6B4A63;color:#fff;font-weight:700;
font-size:14px;display:flex;align-items:center;justify-content:center}}
.cap p{{margin:0;font-size:12.5px;line-height:1.55;color:#4A3149}}
.foot{{margin-top:22px;font-size:12.5px;color:#6E6577;text-align:center}}
</style></head><body>
<h1>لفة تركية — معاينة التدرج</h1>
<p class="sub">١١ خطوة · لون طرحة واحد · أسهم الشد على كل صورة · نفس الشخص ونفس الإطار في كل الخطوات</p>
<div class="grid">{cells}</div>
<p class="foot">النموذج التجريبي (pilot) — بعد الموافقة تُطبَّق نفس الطريقة على الـ١٧ ستايل الباقية.</p>
</body></html>"""
open("/tmp/pilot/sheet.html", "w").write(doc)
print("sheet ok")
