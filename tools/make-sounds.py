#!/usr/bin/env python3
"""Makes the four short sounds of the board. They are ours, so nobody's licence applies.

A piece on a wooden board is a short knock (noise) and the ring of the board (a few tones that fade fast).
"""
import math
import pathlib
import random
import struct
import wave

RATE = 44100
OUT = pathlib.Path(__file__).resolve().parent.parent / "app/assets/sounds"


def silence(seconds):
    return [0.0] * int(RATE * seconds)


def ring(tones, seconds, attack=0.002):
    """Tones of (pitch, loudness, seconds until it has faded to a third)."""
    return [
        min(1.0, i / (RATE * attack))
        * sum(a * math.exp(-i / RATE / fade) * math.sin(2 * math.pi * f * i / RATE) for f, a, fade in tones)
        for i in range(int(RATE * seconds))
    ]


def knock(pitch, loudness, seconds=0.16):
    noise = random.Random(7)
    body = ring([(pitch, 0.9, 0.028), (pitch * 2.32, 0.42, 0.016), (pitch * 4.1, 0.16, 0.008)], seconds, 0.0006)
    last = 0.0
    out = []
    for i, tone in enumerate(body):
        last += 0.35 * (noise.uniform(-1, 1) - last)  # softens the hiss
        out.append(loudness * (tone + 0.8 * last * math.exp(-i / RATE / 0.004)))
    return out


def mix(*parts):
    """Lays sounds over each other, each from its own moment."""
    length = max(int(RATE * at) + len(sound) for at, sound in parts)
    out = [0.0] * length
    for at, sound in parts:
        start = int(RATE * at)
        for i, value in enumerate(sound):
            out[start + i] += value
    return out


def save(name, samples, peak):
    top = max(abs(s) for s in samples)
    fade = int(RATE * 0.01)  # no click at the end
    data = b"".join(
        struct.pack("<h", int(32767 * peak * s / top * min(1.0, (len(samples) - i) / fade)))
        for i, s in enumerate(samples)
    )
    OUT.mkdir(parents=True, exist_ok=True)
    with wave.open(str(OUT / f"{name}.wav"), "wb") as file:
        file.setnchannels(1)
        file.setsampwidth(2)
        file.setframerate(RATE)
        file.writeframes(data)


save("move", knock(330, 1.0), 0.55)
save("capture", mix((0, knock(410, 0.75)), (0.055, knock(270, 1.0, 0.2))), 0.65)
save("check", mix((0, knock(330, 0.8)), (0.04, ring([(660, 0.5, 0.11), (1320, 0.12, 0.05)], 0.42))), 0.6)
save(
    "done",
    mix(*[(0.11 * n, ring([(f, 0.5, 0.2), (2 * f, 0.1, 0.08)], 0.7)) for n, f in enumerate((440, 554.37, 659.26))]),
    0.5,
)
