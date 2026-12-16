"""Validate saved counts and reject selected corruptions. No simulation."""
import csv
import subprocess
import sys
from pathlib import Path

import check_blocks
import sample_meeting as meeting
import sample_pairs as pairs
import sample_shifts as shifts

HERE = Path(__file__).resolve().parent


def rejected(call, *args, **kwargs):
    try:
        call(*args, **kwargs)
    except (AssertionError, ValueError):
        return
    raise ValueError("accepted invalid counts")


def main():
    with (HERE / 'PAIRS.csv').open() as f:
        r = csv.reader(f)
        assert next(r) == pairs.totals
        rows = [list(map(int, row)) for row in r]
    pairs.validate_complete(rows)
    rows[0][-1] += 1
    rejected(pairs.validate_complete, rows)

    header, data = (HERE / 'MEETINGS.csv').read_text().split('\n', 1)
    assert header.split(',') == meeting.totals
    rows = meeting.parse(data)
    meeting.validate_table(rows)
    rows[0][5] -= 1
    rejected(meeting.validate_table, rows)

    raw = (HERE / 'SHIFTS_13.csv').read_text()
    assert raw.splitlines()[0].split(',') == shifts.summary
    shifts.parse(raw, rounds=13)
    rejected(shifts.parse, raw)  # A partial sample cannot pass for 64 rounds.
    rejected(shifts.parse, raw + raw.splitlines()[1] + '\n', rounds=13)

    # Include a shell beyond the exact small-trajectory replay.
    shell = {}
    for k in range(8):
        m, v, o, u, c, states = next(check_blocks.exact(k, 0))
        y = states[0][0]
        shell[k, 0] = dict(mass=m, fourth=v, ongoing=o, maximum=u,
                           ongoing_count=c, launch=y, endpoint=y)
    check_blocks.check(shell)
    for bad in (-1, 0, float('nan'), float('inf'), 1):
        shell[7, 0]['fourth'] = bad
        rejected(check_blocks.check, shell)
    for module in (check_blocks, meeting, pairs, shifts):
        p = subprocess.run([sys.executable, '-B', '-O', module.__file__],
                           capture_output=True, text=True)
        assert p.returncode and 'assertions enabled' in p.stderr
    print('Passed three saved tables, corruption tests and optimized-mode guards.')


if __name__ == '__main__':
    main()
