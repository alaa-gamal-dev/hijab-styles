# Pilot: deterministic step-illustration rig (لفة تركية)

Branch `pilot-step-rig` only. Nothing here is wired into the app: `lib/` and
`assets/images/styles/` are untouched, and this branch is not merged.

The 108 generated step images that were rejected had a real defect: the scarf
colour drifted from image to image, so a style's steps did not look like one
scarf. This pilot replaces model output with a fixed drawing rig: one
character, one palette, one framing, drawn from code. Only the fabric state,
the hands and the arrows change between steps, so colour drift is impossible
by construction.

## Layout

    pilot/
      README.md            this file
      gen.py               character rig: palette, head, face, hands, arms, arrows
      steps.py             the 11 fabric states + the 11 Arabic instructions
      render.sh            SVG -> PNG at 820x820 (headless Chrome, 2x, downsampled)
      sheet.py             contact-sheet HTML (RTL, Arabic captions)
      cover.sh             cover render at 1200x675
      svg/step01..11.svg   the 11 step images as editable SVG
      svg/cover.svg        the cover as editable SVG

The rendered PNGs of this pilot are not in the repo (the branch was filled through
the GitHub web uploader, which prefixes uploaded files with a counter). Render
them from the SVG or straight from `steps.py`; the output is deterministic.

## Palette (do not change per step)

    BG        #6B445F   background (reference artwork)
    SCARF     #97738D   scarf = AppColors.cardDark in lib/theme.dart
    SCARF_HI  #B592AA   highlight   SCARF_SH #7C5A73 shade   SCARF_DP #5E4159 deep
    BLOUSE    #E4D3DF   BLOUSE_SH #CDB7C8
    SKIN      #F6CBAD   SKIN_SH #E7B192   SKIN_DP #CE9376
    CAP       #F4ECEC   under-cap    CAP_SH #DACDD2
    CREAM     #FFF8F3   arrows and labels    PLUM_DK #3E2739   label text

## Rendering

The scripts were written against a clone at `/tmp/hs` and a work dir at
`/tmp/pilot`. Point them at wherever you work first:

    sed -i "s|/tmp/hs|$PWD|g; s|/tmp/pilot|$PWD/pilot|g" pilot/*.py pilot/*.sh

Then, from the repo root:

    python3 pilot/steps.py                       # writes pilot/svg/step01..11.svg + cover.svg
    bash pilot/render.sh pilot/svg/step*.svg     # writes pilot/png/step01..11.png (820x820)
    python3 pilot/sheet.py                       # writes pilot/sheet.html
    bash pilot/cover.sh                          # writes pilot/png/cover.png (1200x675)

`sheet.py` only writes the HTML; screenshot it at 2130px wide, then crop the
page to its content and downscale for a thumbnail:

    google-chrome --headless=new --window-size=2130,3150 --screenshot=pilot/png/sheet.png \
      --allow-file-access-from-files file://$PWD/pilot/sheet.html

Fonts come from `assets/fonts/` (Cairo 400/700 for Arabic, Baloo Bhaijaan 2 for
headings). Rendering needs Chrome; nothing else is installed beyond Python 3
and Pillow.

## How the drawing is built

`gen.py` owns everything shared by every style:

- `bg()`, `torso()`, `arm(pts,w0,w1)`, `neck()`, `head()`, `cap()` — the
  character. Same code for every style, so the face and framing never move.
- `hand(cx,cy,ang,scale,pose,mirror)` — one flat hand silhouette; `pose` is
  `open`, `grip` or `pinch`; `ang` is the wrist direction (0 points up);
  `mirror` flips it for the left hand.
- `arrow(pts,label,label_pos,w)` — cream arrow with a plum shadow plus an
  optional cream label pill. `pts` is the path the pulling hand travels;
  `label_pos` is the pill centre, or `None` for an arrow with no label.
- `character(arms,hands,head_extra,behind,cap_on,arms_front)` — composites the
  figure. `head_extra` is where a step's fabric layers go, `behind` is drawn
  under the torso (fabric at the back of the neck), `arms_front=False` hides
  raised forearms behind the shoulders, `cap_on=False` skips the under-cap
  once the scarf covers it.

`steps.py` owns one style. Each step function returns fabric layers plus hand
positions:

- `face_open(top,side,bot)` — the opening the face shows through. `top` is the
  hairline: raise it for styles that sit further back, lower it for a closer
  front edge.
- `hood(top,side,bot,drape,fill)` — the fabric around the head, drawn as one
  even-odd path (outer silhouette minus the face opening) so the opening is
  always clean. `drape` gives the finished look a long front point.
- `band(pts,width)` — one wrap across the crown, clipped to the head; this is
  what makes a wrap read as a layer.
- `tail(pts,w0,w1)` — a hanging panel with a soft hem and a fold shadow.
- `ghost(...)` — dashed outline of where the fabric was a step earlier.
- `pin(x,y)` — the hijab pin.
- `badge(n)` — the step number, top-left.

## Adding a style

1. Copy `steps.py` to a per-style module (e.g. `styles/turkish.py`).
2. Write the 10-12 step script in Arabic first, one line per step, naming the
   hand position and the fabric state at that moment. The image only has to
   teach what the line says.
3. Write one function per step: build the fabric layers for that state, choose
   the hands, choose the arrows. Reuse steps 1-5 across styles — under-cap,
   triangle in front, scarf on, tails to the back, tails forward — because
   nearly every wrap starts the same way. Only the wrapping stages differ.
4. Register the functions in `STEPS` and the Arabic lines in `TEXTS`, in the
   same order.
5. Render, then look at the contact sheet, not the single images: the question
   is whether the progression reads left to right in one glance.
6. Build the cover from the final step's state (`cover.sh` embeds
   `svg/cover.svg`, which `steps.py` writes from the last step) so the cover
   and the steps show the same scarf.

## Placing arrows and labels

- Put the arrow along the direction the hand actually travels, starting where
  the hand starts. Short arrows (60-90px) read better than long ones.
- Keep the arrow and the label off the face. If a step pulls at the temples,
  point the arrows up beside the face and put the label on the background.
- One or two words per label (`شد`, `لف`, `ثبّت`, `دخّل`, `شد لفوق`). The long
  instruction belongs in the step text, not on the image.
- A label pill is cream with plum text; on the background, plain cream text
  also works and is quieter.
- `ghost()` for a step where the fabric moves out of view (tails taken to the
  back), so the reader sees where it went.

## Known polish items on this pilot

- Step 5: the two tails read slightly rigid at thumbnail size.
- Step 11: the front drape is fuller than the reference artwork.
- Step 4: the dashed cue is busy in a small cell.
