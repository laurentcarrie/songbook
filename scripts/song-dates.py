#!/usr/bin/env python3
"""Set meta.date in every song.yml to the date of the song's last real change.

The date is that of the last commit that changed the song folder other than the
date itself (meta.date / the meta: block), so committing the dates does not move
them. If the folder has tracked changes not committed yet (other than the date),
or no commit at all, the date is today: it is the day of the commit to come.

Exit code 1 when at least one song.yml was modified (run it before the commit,
then commit the result), 0 when every date was already right.
"""
import datetime
import re
import subprocess
import sys
from pathlib import Path

DATE_ONLY = re.compile(r"^[+-](  date: .*|meta:|)$")


def git(*args):
    return subprocess.run(
        ["git", *args], check=True, capture_output=True, text=True
    ).stdout


def has_real_change(diff):
    """True if a diff has a changed line that is not part of the date."""
    for line in diff.splitlines():
        if line[:1] in "+-" and not line.startswith(("+++", "---")):
            if not DATE_ONLY.match(line):
                return True
    return False


def song_date(folder, today):
    if has_real_change(git("diff", "HEAD", "-U0", "--", folder)):
        return today
    for line in git("log", "--format=%H %ad", "--date=short", "--", folder).splitlines():
        sha, day = line.split()
        if has_real_change(git("show", "--format=", "-U0", sha, "--", folder)):
            return day
    return today


def set_date(path, day):
    text = path.read_text()
    if re.search(r'^  date: ', text, re.M):
        text = re.sub(r'^  date: .*$', f'  date: "{day}"', text, count=1, flags=re.M)
    elif re.search(r'^meta:', text, re.M):
        text = re.sub(r'^meta:.*$', f'meta:\n  date: "{day}"', text, count=1, flags=re.M)
    else:
        text = text.rstrip("\n") + f'\n\nmeta:\n  date: "{day}"\n'
    path.write_text(text)


def main():
    today = datetime.date.today().isoformat()
    changed = 0
    for song in sorted(Path("songs").glob("**/song.yml")):
        folder = str(song.parent)
        day = song_date(folder, today)
        match = re.search(r'^  date: *"?([0-9-]*)"?', song.read_text(), re.M)
        current = match.group(1) if match else ""
        if current == day:
            continue
        set_date(song, day)
        print(f"update  {folder}  {current or '-'} -> {day}")
        changed += 1
    print(f"{changed} song.yml updated")
    if changed:
        print("run make dates and commit the result before pushing", file=sys.stderr)
    return 1 if changed else 0


if __name__ == "__main__":
    sys.exit(main())
