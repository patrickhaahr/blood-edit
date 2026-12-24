# blood-edit

A film editor for agents. One `edit.json` describes a film; `blood-edit` draws it, mixes it, masters it, encodes it and measures the result. It is written in [Blood](https://github.com/anomalyco/blood). FFmpeg only opens media files and saves the MP4.

```sh
blood-edit check  edit.json                      # clips, caption lines and problems, in under a second
blood-edit still  edit.json --at 3.5 -o x.png    # one finished frame
blood-edit sheet  edit.json --every 2 -o x.png   # many small frames on one page
blood-edit sound  edit.json -o mix.wav           # the mastered sound alone
blood-edit render edit.json -o film.mp4          # the film, then its review
blood-edit review edit.json film.mp4             # measure a finished film
blood-edit mouth  voice.mp3 --fps 12             # mouth openness for lip sync
blood-edit pace   voice.mp3 -o quick.mp3 --seconds 57   # faster speech at the same pitch
```

Every command prints one JSON object. Exit code 0 is good, 1 means problems were found, 2 means it could not run.

A 91 second 1080x1920 film made of 2,184 PNG frames takes about 25 seconds from `edit.json` to reviewed MP4 on a 32-thread desktop.

## Example

```json
{
  "fps": 24,
  "picture": [
    { "src": "frames/s01" },
    { "src": "archive.mp4", "from": 2.0, "to": 5.5, "enter": "fade" },
    { "src": "photo.jpg", "hold": 3.0, "zoom": { "from": 1.0, "to": 1.1 } }
  ],
  "graphics": [
    { "show": { "kind": "text", "text": "1899", "font": "fonts/Title.ttf", "size": 160 }, "from": 0.4, "to": 2.0, "x": 540, "y": 500 }
  ],
  "captions": { "words": "voice.json", "font": "fonts/Title.ttf", "size": 76, "y": [{ "from": 0, "y": 1370 }] },
  "sound": {
    "voice": "voice.mp3",
    "music": { "src": "music.mp3", "db": -8 },
    "effects": [{ "src": "kick.mp3", "at": 1.52, "db": -10 }]
  }
}
```

[The skill](.agents/skills/blood-edit/SKILL.md) lists every field and what `review` looks for.

## Build

`direnv allow` (or `devenv shell`), then `just build`. The binary is `out/blood-edit`; it needs `ffmpeg` on the path. Linux x86-64 only so far.

## License

GPL-3.0-or-later. The test font in `fixtures/` is DM Serif Display under the [SIL Open Font License](fixtures/OFL.txt).
