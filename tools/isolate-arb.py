#!/usr/bin/env python3
"""Keeps names and moves in one piece in the texts of languages that are read from right to left.

    python3 -I tools/isolate-arb.py ar he

"3... Nd4" would lose its number to the other side of the move otherwise. Every {placeholder} that holds words
is put between the invisible signs "first strong isolate" and "pop directional isolate". Numbers need none.
Can be run again at any time.
"""
import json
import re
import sys

FOLDER = 'app/lib/l10n'
OPEN, CLOSE = '\u2068', '\u2069'


def words(english):
    """The placeholders of every text that hold words, by its key."""
    return {
        key[1:]: [n for n, about in value.get('placeholders', {}).items() if about.get('type') == 'String']
        for key, value in english.items()
        if key.startswith('@') and isinstance(value, dict)
    }


def isolate(text, names):
    for name in names:
        text = re.sub(f'{OPEN}?\\{{{name}\\}}{CLOSE}?', f'{OPEN}{{{name}}}{CLOSE}', text)
    return text


if __name__ == '__main__':
    names = words(json.load(open(f'{FOLDER}/app_en.arb')))
    for language in sys.argv[1:]:
        path = f'{FOLDER}/app_{language}.arb'
        said = json.load(open(path))
        now = {k: isolate(v, names.get(k, [])) if isinstance(v, str) else v for k, v in said.items()}
        # Written as they are, the signs would be invisible in every editor.
        text = json.dumps(now, ensure_ascii=False, indent=2).replace(OPEN, '\\u2068').replace(CLOSE, '\\u2069')
        open(path, 'w').write(text + '\n')
        print(language, sum(now[k] != said[k] for k in now), 'texts changed')
