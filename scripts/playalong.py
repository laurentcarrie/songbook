#!/usr/bin/env python3
"""Make a play-along (piano, bass, drums, no guitar) of a song: an mp3 and an Audacity project.

    scripts/playalong.py <song> [--ly solo.ly] [--no-aup] [--force]

<song> is a song directory, or a fuzzy match on "author title" (like `make song`).
Without --ly the whole song is played, from the structure of song.yml, with one Audacity label per
section. With --ly only the chords of that file (its first \\chordmode block) are played, with one
label every two bars. 4/4 only, at the tempo of song.yml, after a one-bar count-in.

Writes [<ly>-]playalong.mp3 and .aup3 in the song directory. The .aup3 needs Audacity with the
mod-script-pipe module enabled (Preferences > Modules); an existing one is kept unless --force.
"""

import argparse
import os
import re
import signal
import subprocess
import sys
import tempfile
import time
from fractions import Fraction
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
SOUNDFONT = os.environ.get("SOUNDFONT", "/usr/share/sounds/sf2/FluidR3_GM.sf2")
QUALITIES = {
    "": "", "m": ":m", "7": ":7", "m7": ":m7", "7M": ":maj7", "maj7": ":maj7",
    "dim": ":dim", "dim7": ":dim7", "sus2": ":sus2", "sus4": ":sus4", "7sus4": ":7sus4",
    "5": ":5", "6": ":6", "m6": ":m6", "9": ":9", "m9": ":m9",
}


def die(message):
    sys.exit(f"playalong: {message}")


# A song is read into a list of bars, a bar being a list of (beats, chord, bass note), in LilyPond
# syntax; chord and bass are None for a rest. Labels are (first bar, end bar, text), 0-based.


class Loader(yaml.SafeLoader):
    pass


def untagged(loader, _suffix, node):
    if isinstance(node, yaml.MappingNode):
        return loader.construct_mapping(node, deep=True)
    return loader.construct_scalar(node)


Loader.add_multi_constructor("!", untagged)


def load(song_dir):
    return yaml.load((song_dir / "song.yml").read_text(), Loader)


def find_song(name):
    if (Path(name) / "song.yml").is_file():
        return Path(name).resolve()
    wanted = name.lower().replace(" ", "")
    found = []
    for song_yml in sorted((ROOT / "songs").rglob("song.yml")):
        info = load(song_yml.parent).get("info", {})
        letters = iter(f"{info.get('author', '')} {info.get('title', '')}".lower())
        if all(c in letters for c in wanted):
            found.append(song_yml.parent)
    if len(found) != 1:
        die(f"{len(found)} songs match {name!r}: " + ", ".join(str(p.relative_to(ROOT)) for p in found[:8]))
    return found[0]


def lily_note(name):
    """Bf -> bes, Cs -> cis"""
    return name[0].lower() + {"": "", "s": "is", "#": "is", "f": "es", "b": "es"}[name[1:]]


def yml_chord(token):
    if token == "HRest":
        return None, None
    m = re.fullmatch(r"([A-G][sf#b]?)([^/]*)(?:/([A-G][sf#b]?))?", token)
    if not m or m[2] not in QUALITIES:
        die(f"unknown chord in song.yml: {token!r}")
    root, bass = lily_note(m[1]), lily_note(m[3]) if m[3] else None
    return (root, QUALITIES[m[2]] + (f"/{bass}" if bass else "")), bass or root


def bars_of_song(data):
    items = {s["id"]: s["item"] for s in data.get("structure") or []}
    bars, labels = [], []
    for section in data.get("structure") or []:
        item = section["item"]
        if not isinstance(item, dict):
            continue
        title = item.get("title") or section["id"]
        if item.get("link"):
            item = items[item["link"]]
        if "rows" not in item:
            continue
        first = len(bars)
        for row in item["rows"]:
            times = re.search(r"\bx\s*(\d+)\s*$", row)
            if times:
                row = row[: times.start()]
            cells = [cell.split() for cell in row.split("|") if cell.strip()]
            row_bars = []
            for cell in cells:
                beats = Fraction(4, len(cell))
                row_bars.append([(beats, *yml_chord(token)) for token in cell])
            bars += row_bars * (int(times[1]) if times else 1)
        labels.append((first, len(bars), title))
    if not bars:
        die("no chords in the structure of song.yml")
    return bars, labels


def block_end(text, open_brace):
    depth = 0
    for i in range(open_brace, len(text)):
        depth += {"{": 1, "}": -1}.get(text[i], 0)
        if depth == 0:
            return i
    die("unbalanced braces in the chords")


def expand_repeats(text):
    while m := re.search(r"\\repeat\s+\w+\s+(\d+)\s*\{", text):
        end = block_end(text, m.end() - 1)
        body = " ".join([text[m.end() : end]] * int(m[1]))
        text = text[: m.start()] + body + text[end + 1 :]
    return text


def bars_of_ly(ly):
    source = ly.read_text()
    m = re.search(r"=\s*\\chordmode\s*\{", source)
    if not m:
        die(f"no \\chordmode block in {ly.name}: nothing to play")
    block = source[m.end() : block_end(source, m.end() - 1)]
    number = re.search(r"mesure\s+(\d+)", block) or re.search(r"currentBarNumber\s*=\s*#(\d+)", source)
    first_number = int(number[1]) if number else 1
    text = expand_repeats(re.sub(r"%\{.*?%\}|%[^\n]*", " ", block, flags=re.S))
    text = re.sub(r"\\tempo\s+\d+\s*=\s*\d+", " ", text)

    bars, bar, filled, duration = [], [], Fraction(0), "1"
    for token in text.replace("|", " ").split():
        t = re.fullmatch(r"([a-grsR](?:is|es|s)*)[',]*((?:1|2|4|8|16)\.*(?:\*\d+(?:/\d+)?)?)?((?::[^/\s]*)?(?:/\+?([a-g](?:is|es|s)*))?)", token)
        if not t:
            die(f"cannot read {token!r} in the chords of {ly.name}")
        duration = t[2] or duration
        base, _, factor = duration.partition("*")
        value = Fraction(4, int(base.rstrip("."))) * (2 - Fraction(1, 2 ** base.count(".")))
        beats = value * Fraction(factor or 1)
        rest = t[1] in ("r", "s", "R")
        bar.append((beats, None if rest else (t[1], t[3]), None if rest else t[4] or t[1]))
        filled += beats
        if filled >= 4:
            if filled > 4:
                die(f"a chord crosses the bar line at bar {first_number + len(bars)} of {ly.name} (4/4 only)")
            bars.append(bar)
            bar, filled = [], Fraction(0)
    if bar or not bars:
        die(f"the chords of {ly.name} do not end on a bar line")

    labels = []
    for start in range(0, len(bars), 2):
        end = min(start + 2, len(bars))
        names = []
        for b in bars[start:end]:
            for _, chord, _ in b:
                if chord:
                    name = chord[0].replace("is", "#").replace("es", "b")
                    name = name[0].upper() + name[1:] + chord[1].replace(":", "")
                    if name not in names:
                        names.append(name)
        numbers = f"{first_number + start}" + (f"-{first_number + end - 1}" if end - start > 1 else "")
        labels.append((start, end, f"mes. {numbers} : {' '.join(names)}"))
    return bars, labels


def duration_of(beats):
    return f"4*{beats.numerator}/{beats.denominator}"


def lilypond_tracks(bars, tempo):
    chords, bass = [], []
    for bar in bars:
        for beats, chord, low in bar:
            length = duration_of(beats)
            if chord is None:
                chords.append(f"r{length}")
                bass.append(f"r{length}")
                continue
            chords.append(f"{chord[0]}{length}{chord[1]}")
            if beats.denominator == 1:
                bass += [f"{low}4"] * beats.numerator
            else:
                bass.append(f"{low}{length}")
    drums = f"\\repeat unfold {len(bars)} {{ << {{ hh8 hh hh hh hh hh hh hh }} \\\\ {{ bd4 sn bd sn }} >> }}"
    start = f"\\tempo 4 = {tempo} "
    return {
        "piano": '\\new Staff \\with { midiInstrument = "electric piano 1" } '
        f"{{ {start}R1 \\chordmode {{ {' '.join(chords)} }} }}",
        "basse": '\\new Staff \\with { midiInstrument = "electric bass (finger)" } '
        f"{{ \\clef bass {start}R1 \\transpose c c, {{ {' '.join(bass)} }} }}",
        "batterie": f"\\new DrumStaff \\drummode {{ {start}hh4 hh hh hh {drums} }}",
    }


def run(*command, **kwargs):
    return subprocess.run(command, check=True, **kwargs)


def peak_db(wavs):
    inputs = [a for w in wavs for a in ("-i", str(w))]
    mix = f"amix=inputs={len(wavs)}:normalize=0,aformat=sample_fmts=flt,volumedetect"
    log = run("ffmpeg", "-hide_banner", *inputs, "-filter_complex", mix, "-f", "null", "-",
              capture_output=True, text=True).stderr
    return float(re.search(r"max_volume: (-?[\d.]+) dB", log)[1])


def render(tracks, work):
    """One wav per track, with the same gain so that the mix peaks at -1 dB."""
    raw = []
    for name, staff in tracks.items():
        (work / f"{name}.ly").write_text(f'\\version "2.24.0"\n\\score {{ {staff} \\midi {{ }} }}\n')
        run("lilypond", "--loglevel=ERROR", f"{name}.ly", cwd=work)
        run("fluidsynth", "-ni", "-q", "-g", "0.5", "-F", str(work / f"{name}-raw.wav"), "-r", "44100",
            SOUNDFONT, str(work / f"{name}.midi"), stdout=subprocess.DEVNULL)
        raw.append(work / f"{name}-raw.wav")
    gain = -1.0 - peak_db(raw)
    wavs = []
    for name in tracks:
        wavs.append(work / f"{name}.wav")
        run("ffmpeg", "-loglevel", "error", "-y", "-i", str(work / f"{name}-raw.wav"),
            "-af", f"volume={gain:.2f}dB", str(wavs[-1]))
    return wavs


class Audacity:
    """The mod-script-pipe of a running Audacity, started if needed."""

    def __init__(self):
        pipes = [Path(f"/tmp/audacity_script_pipe.{way}.{os.getuid()}") for way in ("to", "from")]
        if subprocess.run(["pgrep", "-x", "audacity"], stdout=subprocess.DEVNULL).returncode:
            for pipe in pipes:
                pipe.unlink(missing_ok=True)
            subprocess.Popen(["audacity"], start_new_session=True, stdin=subprocess.DEVNULL,
                             stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            for _ in range(40):
                if all(p.exists() for p in pipes):
                    break
                time.sleep(1)
            time.sleep(3)
        if not all(p.exists() for p in pipes):
            die("no Audacity script pipe: enable mod-script-pipe in Preferences > Modules, restart Audacity")
        signal.signal(signal.SIGALRM, lambda *_: die("Audacity does not answer (a dialog open?)"))
        signal.alarm(20)
        self.to = open(pipes[0], "w")
        self.back = open(pipes[1])
        signal.alarm(0)

    def do(self, command):
        signal.alarm(120)
        self.to.write(command + "\n")
        self.to.flush()
        reply = []
        while True:
            line = self.back.readline()
            if line in ("\n", "") and reply:
                break
            if not line:
                die("Audacity closed the pipe")
            reply.append(line)
        signal.alarm(0)
        if "Failed" in reply[-1]:
            die(f"Audacity refused {command!r}: {''.join(reply).strip()}")
        return "".join(reply[:-1])


def make_project(out, wavs, labels, bar_seconds):
    audacity = Audacity()
    audacity.do("New:")
    time.sleep(2)
    if '"kind"' in audacity.do("GetInfo: Type=Tracks"):
        die("the active Audacity window is not empty: close the other projects and retry")
    for wav in wavs:
        audacity.do(f'Import2: Filename="{wav}"')
    for i, (first, end, text) in enumerate(labels):
        audacity.do(f"SelectTime: Start={first * bar_seconds:.6f} End={end * bar_seconds:.6f}")
        audacity.do("AddLabel:")
        text = text.replace('"', "'")
        audacity.do(f'SetLabel: Label={i} Text="{text}"')
    audacity.do(f'SaveProject2: Filename="{out}"')


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("song")
    parser.add_argument("--ly", help="play only the chords of this file of the song directory")
    parser.add_argument("--no-aup", action="store_true", help="only the mp3")
    parser.add_argument("--force", action="store_true", help="replace an existing .aup3")
    args = parser.parse_args()

    song_dir = find_song(args.song)
    data = load(song_dir)
    tempo = data.get("info", {}).get("tempo")
    if not tempo:
        die("no info.tempo in song.yml")
    if args.ly:
        ly = song_dir / args.ly
        if not ly.is_file():
            die(f"no such file: {ly}")
        bars, labels = bars_of_ly(ly)
        name = f"{ly.stem}-playalong"
    else:
        bars, labels = bars_of_song(data)
        name = "playalong"
    # one bar of count-in before the first bar
    labels = [(0, 1, "décompte")] + [(first + 1, end + 1, text) for first, end, text in labels]

    mp3 = song_dir / f"{name}.mp3"
    project = song_dir / f"{name}.aup3"
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        wavs = render(lilypond_tracks(bars, tempo), work)
        inputs = [a for w in wavs for a in ("-i", str(w))]
        run("ffmpeg", "-loglevel", "error", "-y", *inputs, "-filter_complex",
            f"amix=inputs={len(wavs)}:normalize=0", "-b:a", "192k", str(mp3))
        print(f"playalong: {len(bars)} bars at {tempo} bpm -> {mp3}")
        if args.no_aup:
            return
        if Path(f"{project}-wal").exists():
            die(f"{project.name} is open in Audacity: close it first")
        if project.exists():
            if not args.force:
                die(f"{project.name} exists (it may hold your edits): --force (make: FORCE=1) replaces it")
            project.unlink()
        make_project(project, wavs, labels, 4 * 60 / tempo)
        print(f"playalong: {project}")


if __name__ == "__main__":
    main()
