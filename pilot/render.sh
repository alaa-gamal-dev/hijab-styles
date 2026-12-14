#!/bin/bash
set -e
for s in "$@"; do
  n=$(basename "$s" .svg)
  cat > /tmp/pilot/page.html <<HTML
<!doctype html><html><head><meta charset="utf-8"><style>
@font-face{font-family:Cairo;src:url('file:///tmp/hs/assets/fonts/Cairo-700.ttf');font-weight:700}
@font-face{font-family:Cairo;src:url('file:///tmp/hs/assets/fonts/Cairo-400.ttf');font-weight:400}
html,body{margin:0;padding:0;background:#6B445F}svg{display:block}
</style></head><body>
HTML
  cat "$s" >> /tmp/pilot/page.html
  echo '</body></html>' >> /tmp/pilot/page.html
  google-chrome --headless=new --disable-gpu --no-sandbox --hide-scrollbars \
    --force-device-scale-factor=2 --window-size=820,820 \
    --allow-file-access-from-files \
    --screenshot="/tmp/pilot/png/$n@2x.png" "file:///tmp/pilot/page.html" >/dev/null 2>&1
  python3 - "$n" <<'PY'
import sys
from PIL import Image
n=sys.argv[1]
im=Image.open(f"/tmp/pilot/png/{n}@2x.png").convert("RGB")
im=im.resize((820,820), Image.LANCZOS)
im.save(f"/tmp/pilot/png/{n}.png")
print(n, im.size)
PY
done
