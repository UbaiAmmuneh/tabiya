#!/usr/bin/env python3
"""Compares the words of the screens in one language with the English ones.

    python3 -I tools/check-arb.py es [de ..]
"""
import json
import os
import re
import runpy
import sys

FOLDER = 'app/lib/l10n'
# The plural forms every language needs besides "other". "=0" and "=1" are allowed everywhere.
RIGHT_TO_LEFT = {'ar', 'he'}
PLURALS = {'ar': {'zero', 'one', 'two', 'few', 'many'}, 'he': {'one', 'two'}, 'ru': {'one', 'few', 'many'}}


def parts(text, issues):
    """The placeholders and the choices of a message: {name}, {name, plural|select, case{...} ..}."""
    names, choices, i = set(), [], 0
    while i < len(text):
        if text[i] == '}':
            issues.append('a } without its {')
            return names, choices
        if text[i] != '{':
            i += 1
            continue
        depth, start = 1, i + 1
        i += 1
        while i < len(text) and depth:
            depth += {'{': 1, '}': -1}.get(text[i], 0)
            i += 1
        if depth:
            issues.append('a { without its }')
            return names, choices
        inside = text[start:i - 1]
        head = re.match(r'\s*(\w+)\s*,\s*(plural|select)\s*,(.*)$', inside, re.S)
        if not head:
            names.add(inside.strip())
            continue
        name, kind, rest = head.groups()
        names.add(name)
        cases, at = {}, 0
        while at < len(rest):
            case = re.compile(r'\s*(=?\w+)\s*\{').match(rest, at)
            if not case:
                if rest[at:].strip():
                    issues.append('cannot read "%s"' % rest[at:].strip()[:30])
                break
            depth, at = 1, case.end()
            begin = at
            while at < len(rest) and depth:
                depth += {'{': 1, '}': -1}.get(rest[at], 0)
                at += 1
            cases[case.group(1)] = rest[begin:at - 1]
        choices.append((name, kind, frozenset(cases)))
        for inner in cases.values():
            more, deeper = parts(inner, issues)
            names |= more
            choices += deeper
    return names, choices


def check(language):
    english = {k: v for k, v in json.load(open(f'{FOLDER}/app_en.arb')).items() if not k.startswith('@')}
    said = json.load(open(f'{FOLDER}/app_{language}.arb'))
    everything = json.load(open(f'{FOLDER}/app_en.arb'))
    tool = runpy.run_path(os.path.join(os.path.dirname(__file__), 'isolate-arb.py'), run_name='tool')
    names_in = tool['words'](everything)
    problems = []
    if said.get('@@locale') != language:
        problems.append('@@locale is not ' + language)
    said = {k: v for k, v in said.items() if not k.startswith('@')}
    problems += [f'{k}: missing' for k in english if k not in said]
    problems += [f'{k}: is not in the English file' for k in said if k not in english]
    for key, text in said.items():
        if key not in english:
            continue
        issues = []
        names, choices = parts(text, issues)
        wanted, chosen = parts(english[key], [])
        if names != wanted:
            issues.append(f'placeholders {sorted(names)} instead of {sorted(wanted)}')
        for name, kind, cases in choices:
            if 'other' not in cases:
                issues.append(f'{name} has no "other"')
            if kind == 'plural':
                missing = PLURALS.get(language, {'one'}) - cases
                if '=1' in cases:
                    missing -= {'one'}
                if '=0' in cases:
                    missing -= {'zero'}
                if '=2' in cases:
                    missing -= {'two'}
                if missing:
                    issues.append(f'{name} has no {sorted(missing)}')
                # Flutter knows only one of the two, and takes the later one without a word.
                for number, word in (('=0', 'zero'), ('=1', 'one'), ('=2', 'two')):
                    if number in cases and word in cases:
                        issues.append(f'{name} has both {number} and {word}')
        for name in {n for n, kind, _ in chosen if kind == 'select'}:
            ours = [c for n, kind, c in choices if n == name and kind == 'select']
            theirs = [c for n, kind, c in chosen if n == name and kind == 'select']
            if not ours or any(c != theirs[0] for c in ours):
                issues.append(f'the cases of {name} differ from the English')
        if "''" in text:
            issues.append('one apostrophe is enough')
        if language in RIGHT_TO_LEFT and tool['isolate'](text, names_in.get(key, [])) != text:
            issues.append('run isolate-arb.py ' + language)
        if len(text) > len(english[key]) * 2.2 + 30:
            issues.append('much longer than the English')
        problems += [f'{key}: {issue}' for issue in issues]
    print('\n'.join(problems[:60]))
    print(f'OK {language}, {len(said)} texts' if not problems else f'{len(problems)} problems')
    return not problems


sys.exit(0 if all([check(language) for language in sys.argv[1:]]) else 1)
