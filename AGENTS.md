# blood-edit

A film editor for agents, in Blood. What it does and every field: `.agents/skills/blood-edit/SKILL.md`. Change that file whenever `edit.json`, a command or a fault changes.

- `just check` is the full gate; `just test-one NAME` runs one test.
- Blood is pre-alpha and pinned to 0.0.21 in `devenv.nix` and `package.blood`. Learn it from `blood guide` and `blood map --sig 'std.*'`, not from memory.
- The Blood binary must stay unpatched (`dontFixup`), or its standard library check fails.
- FFmpeg opens media and saves the MP4. Everything between is drawn and mixed here.
- Never commit footage, characters, voices or anything of one channel. Tests make their own media with FFmpeg.

## Files

| File | Holds |
|---|---|
| `project.blood` | `edit.json` as types |
| `font.blood` | TrueType outlines and kerning |
| `paint.blood` | Letters and pictures onto a canvas |
| `captions.blood` | Words to lines, and their animation |
| `picture.blood` | Clips to frames, joins, grade, YUV |
| `sound.blood` | Mix, ducking, compression, buried lines |
| `pace.blood` | Shorter pauses and faster speech at the same pitch |
| `film.blood` | One frame from all layers; the render loop |
| `review.blood` | Every fault |
| `ffmpeg.blood` | The only place FFmpeg is called |
| `main.blood` | Commands and their JSON |
