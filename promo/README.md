# The promo film

38 seconds, upright (1080×1920), in two versions with the same picture:

- `tabiya-promo-music.mp4`: funk rock. For social media, YouTube and online ads. Not for TV, radio, DVDs or games.
- `tabiya-promo-drums.mp4`: drums only. **Where it is posted, the credit line for the drummers in `CREDITS.txt` has to stand
  next to it.**

`CREDITS.txt` lists everything that is in the film and its licence. The films and the song in the first one are not under
this repository's GPL.

## What is here
| Folder | What |
|---|---|
| `shots` | the ten 3D shots, finished |
| `app` | recordings of the real app, and one lesson in each language |
| `sounds` | the recordings of chess pieces and of a chess clock, the drummers' performances, the finished effects, and the finished mix with drums |
| `film` | the edit: `scripts/build.py` writes `film/index.html` |
| `scripts` | everything that makes the film |

Not here, because the licence does not allow handing it on or because it is large and easy to get. `scripts/fetch.sh` gets it:
the song by itself (Mixkit), the animation library (GSAP), the 3D chess set (Poly Haven, 510 MB) and the drum recordings
(Virtuosity Drums, 158 MB).

## Changing it
Needed: ffmpeg, Node, Python 3 and [uv](https://docs.astral.sh/uv/). For the 3D shots also Blender 5.3. Made on a Mac.

- **Words, times, the end card:** change `scripts/build.py`, then run `scripts/final.sh`. It takes about two minutes and replaces
  both films. `scripts/snap.sh look.png 4 12.5,17,24,36` puts single moments on one sheet, `build/look.png`, without rendering.
  The two lines under the name at the end are `offer` and `where`.
- **Sound:** `scripts/fetch.sh music drums`, change `scripts/sound.py`, run `scripts/np.sh scripts/sound.py`, then `scripts/final.sh`.
- **3D shots:** `scripts/fetch.sh chess`, change `scripts/film3d.py`. Try it small with `scripts/r3d.sh s4 25 8`, which writes
  pictures into `build/shots/s4_25`. For the film: `NOISE=.01 scripts/full.sh s4:60`. All ten shots take about 75 minutes.
- **App screens:** `scripts/app.sh <name of the test>` runs one test of `scripts/film_app_test.dart` and records it into `app`.

Look out for this: in the picture where a piece comes to rest, Blender can draw it black or torn. Delete that picture and
render it alone (`scripts/r3d.sh s10 100 96 56-56`). To find such pictures, render the shot small with
`PERSIST=0 TAG=_ref scripts/r3d.sh s10 25 8` and compare with `scripts/np.sh scripts/versus.py s10`: a difference above 20
is a fault. `scripts/flicker.py` measures how much the colours change from picture to picture.
