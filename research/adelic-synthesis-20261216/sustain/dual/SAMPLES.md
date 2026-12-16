# What the interrupted runs measured

**EMPIRICAL.** Two experiments use different probability spaces and different meanings of meeting. Each saved row contains integer totals. Repeated observations of the same source across dates or parameters are dependent. No finite sample tests a single escaping orbit.

## First intersection of two ordinary paths

[MEETINGS.csv](MEETINGS.csv) covers the entire [planned grid](sample_meeting.py). We recovered 277 complete batches, ran the missing 43 with the specified seeds and validated all 320. The 140 rows reuse 1,804,800 source draws across seven transformations and four cutoffs. No pair in these rows remained unresolved at the cap of $32n$ shortcut steps per trajectory.

Draw an integer $x$ uniformly from $[2^n,2^{n+1})$. For positive $m$, use $h=\lfloor m\log_2 3\rfloor$ and $y=\lfloor 3^m x/2^h\rfloor$. For $m=-1,-2$, add a uniform independent integer in $[0,2^h)$ with $h=n/2,n/4$ respectively. Stop each path on first reaching a state at most $2^b$. The meeting event allows unequal dates and requires intersection **above** the cutoff. Equal landing points are equivalent here. A first crossing to $z$ from above can only come from $2z$, and intersecting paths have identical futures. This explains the exact agreement of the two columns.

For $m=\sqrt n$ and $b=n/2$, compare the observed fraction to the leading term of [Meeting (1)](MEETING.md). The estimated standard error is the binomial Monte Carlo error for one row. It does not bound the finite-size error of the asymptotic formula.

| n | Draws | Met | Observed | Leading term | Standard error |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 256 | 640,000 | 272,096 | 0.42515 | 0.84203 | 0.00062 |
| 1,024 | 640,000 | 366,395 | 0.57249 | 0.84203 | 0.00062 |
| 4,096 | 320,000 | 222,488 | 0.69527 | 0.84760 | 0.00081 |
| 16,384 | 192,000 | 147,062 | 0.76595 | 0.84760 | 0.00097 |
| 65,536 | 12,800 | 10,399 | 0.81242 | 0.84899 | 0.00345 |

Even at the largest size the gap exceeds ten estimated standard errors. It narrows across these five sizes. Extrapolation from moderate bit lengths is unreliable. The analytic inputs and asymptotic remainder in the proposed law still matter.

## Counted mergers on binary periods

[SHIFTS_13.csv](SHIFTS_13.csv) includes precisely the first 13 rounds at each of five sizes. The interrupted set contained 63 batches. Completing the two missing batches of round 13 gives 65 of the 320 in the full design. This is a balanced partial experiment, with 630,500 source draws and 210 rows. The default full driver rejects it unless the smaller round count is supplied.

The [sampler](shift_count.cpp) chooses a source uniformly modulo the power of two for the last tested date. At each date it compares the source and the source plus a shift. A tie means equal odd counts. A counted merger also requires equal state at that same date. At $l=32768$, date 315808, the uniform octave shift gave 9,288 counted mergers in 19,500 trials (47.63%). The fixed shift $2^l$ gave 9,900 (50.77%), with 9,901 ties. The test uses the same source for the seven shifts. Marginal errors do not give a paired error for a difference.

## Reproduction

Run from this directory with assertions enabled. The first three commands read saved totals. The fourth also checks rejection of corrupted examples. The last commands regenerate from seeds with GMP and can be expensive. Use a fresh directory for a new replay or a trusted batch directory to resume.

```sh
python -B sample_meeting.py MEETINGS.csv
python -B sample_shifts.py SHIFTS_13.csv --rounds 13
python -B sample_pairs.py PAIRS.csv
python -B check_tables.py
work=$(mktemp -d)
g++ -O3 -std=c++17 first_meeting.cpp -lgmpxx -lgmp -o "$work/meeting"
g++ -O3 -std=c++17 shift_count.cpp -lgmpxx -lgmp -o "$work/shift"
python -B sample_meeting.py "$work/m" --exe "$work/meeting" --save "$work/m.csv"
python -B sample_shifts.py "$work/s" --exe "$work/shift" --rounds 13 --save "$work/s.csv"
cmp MEETINGS.csv "$work/m.csv"
cmp SHIFTS_13.csv "$work/s.csv"
```

For the earlier [paired survival study](PAIRS.md) the 644 recovered batches reproduce its saved totals byte for byte. The [mass calculation](BLOCKS.md) has complete shell data through 36. Shell 37 was unfinished and contributes nothing to the displayed figures.
