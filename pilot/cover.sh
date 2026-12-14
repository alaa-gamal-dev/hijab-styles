#!/bin/bash
set -e
{
cat <<'HTML'
<!doctype html><html dir="rtl"><head><meta charset="utf-8"><style>
@font-face{font-family:Cairo;src:url('file:///tmp/hs/assets/fonts/Cairo-700.ttf');font-weight:700}
@font-face{font-family:Cairo;src:url('file:///tmp/hs/assets/fonts/Cairo-400.ttf');font-weight:400}
html,body{margin:0;padding:0}
.stage{width:1200px;height:675px;background:#6B445F;position:relative;overflow:hidden;font-family:Cairo}
.fig{position:absolute;left:-56px;top:-92px;width:820px;height:820px}
.fig svg{display:block;width:820px;height:820px}
.txt{position:absolute;right:78px;top:196px;text-align:right;color:#FFF8F3}
.k{font-size:26px;font-weight:400;letter-spacing:.5px;color:#E7DEF1;opacity:.9}
.t{font-size:96px;font-weight:700;line-height:1.05;margin-top:6px}
.line{width:150px;height:5px;background:#E7DEF1;opacity:.55;margin:26px 0 0 auto;border-radius:3px}
.s{font-size:30px;font-weight:400;margin-top:24px;color:#F2E7EE}
</style></head><body><div class="stage">
<div class="fig">
HTML
cat svg/cover.svg
cat <<'HTML'
</div>
<div class="txt"><div class="k">حجاب حرير</div><div class="t">لفة تركية</div><div class="line"></div><div class="s">11 خطوة مصوّرة</div></div>
</div></body></html>
HTML
} > /tmp/pilot/cover.html
google-chrome --headless=new --disable-gpu --no-sandbox --hide-scrollbars \
  --force-device-scale-factor=2 --window-size=1200,675 --allow-file-access-from-files \
  --screenshot="/tmp/pilot/png/cover@2x.png" "file:///tmp/pilot/cover.html" >/dev/null 2>&1
python3 - <<'PY'
from PIL import Image
im=Image.open("/tmp/pilot/png/cover@2x.png").convert("RGB")
im=im.resize((1200,675), Image.LANCZOS)
im.save("/tmp/pilot/png/cover.png"); print("cover", im.size)
PY
