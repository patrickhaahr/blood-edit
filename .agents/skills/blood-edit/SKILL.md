---
name: blood-edit
description: Edit, caption, mix, render and check a film with the blood-edit command. Use when cutting shots together, adding captions, titles, photos or maps, mixing voice, music and effects, or measuring a finished MP4.
---

# blood-edit

Write one `edit.json`. Paths in it are relative to that file. Unknown fields are refused, with the line.

## The loop

1. `check` until `problems` is empty or every remaining one is intended. It draws nothing and takes under a second.
2. `sheet --every 2`, then `still --at T` on each caption line or graphic you doubt. Look at the pictures.
3. `render -o film.mp4` once. It reviews the film itself. Read `problems` and fix them in `edit.json`.

Exit code 0 good, 1 problems found, 2 could not run (read `error`).

## A slow voice

`pace voice.mp3 -o quick.mp3 --seconds 57` makes it fit: long pauses are shortened first, then the speech is sped up at the same pitch. Seconds is words / words a minute x 60. It refuses more than 1.3 times faster. Do it before word times are taken, because every word moves.

## edit.json

| Field | Meaning |
|---|---|
| `size` | `{"w":1080,"h":1920}` by default |
| `fps` | 30 by default. Frame folders must already be at this rate |
| `picture[]` | Clips in order. The film is as long as they are |
| `grade` | `gamma`, `contrast`, `saturation` (1 = untouched) and `grain` (0 to 4). Never applied to graphics or captions |
| `graphics[]` | Drawn over the picture, in order |
| `captions` | One word at a time, drawn last |
| `sound` | `voice`, `music`, `effects`, `loudness` (-14), `peak` (-1.5) |

**Clip**: `src` is a folder of PNG or JPG frames, a movie, or a still. `from`, `to` cut it, in seconds. `hold` freezes the last frame for that many seconds; a still needs it. `zoom` `{"from":1,"to":1.1}` pushes in slowly. `enter` is `cut`, `fade` or `slide`, over `enter_s` seconds, on top of the previous clip's last frame, so it never moves later clips. Anything not at `size` is scaled to cover it, cropped at the centre.

**Graphic**: `show`, `from`, `to`, `x`, `y` (its centre), `width`, `angle`, `enter`, `leave` (`cut`, `fade`, `pop`, `rise`). `show` is one of:
- `{"kind":"text","text":"1899","font":"T.ttf","size":160,"ink":{...}}`, one line
- `{"kind":"image","src":"photo.png"}`
- `{"kind":"svg","src":"map.svg"}`: shapes, strokes and linear gradients. Text, dashes, filters, clip paths, radial gradients and embedded images are refused

**Ink**: `fill`, `outline` (colors), `outline_px`, `shadow_px`.

**Captions**: `words` is `{"words":[{"text","start","end"}]}`, as speech-to-text services give it; words inside `[brackets]` are skipped. `font` (TrueType `.ttf`), `size`, `ink`. `y` `[{"from":0,"y":1370}]` moves them so they never cover a face. `highlight` lists lower-case words drawn in `highlight_fill`. `rewrite` `[{"spoken":"eighteen ninety-nine","written":"1899"}]`. `line_chars` 21.

**Sound**: the voice starts at 0 and peaks at -3 dB; `music` `{"src","db"}` dips under it by itself and fades out at the end. An effect is `{"src","at","db"}`. `at` is when it must be heard: silence before the hit is skipped. Give `"align":"start"` to beds such as wind or a crowd.

## Problems

| `fault` | Do |
|---|---|
| `buried_line` | Lower or move the effect under that line |
| `duplicate_effect` | Delete one |
| `effect_off_time`, `graphic_off_time`, `graphic_off_frame` | Fix the number |
| `caption_too_wide`, `caption_off_frame` | Smaller `size` or `line_chars`, other `y` |
| `caption_too_fast` | Raise `line_chars`, or accept it |
| `wrong_length` | The encode broke; render again |
| `black`, `frozen`, `flash` | Look at that second with `still`; the shot itself is broken |
| `loudness`, `peak` | Usually one effect far too loud |

`review` cannot see a bad picture or hear a wrong word. Someone still has to watch and listen.
