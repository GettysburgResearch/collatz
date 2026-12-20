# Checks and controls for the finite rank profile

**EMPIRICAL.** [check_rank.py](check_rank.py) enumerates the original finite rank example through $k=3$, every rank drop by valuation and every residue cutoff in those examples, a small non-identical channel example for the posterior inequality, the disjoint lines through one point of the binary affine plane, and a two-cell implementation of [SLICES](SLICES.md). The Hellinger comparison uses floating point. The finite scripts do not verify the asymptotic inputs or the exchange lemma.

[Sample output](sample.txt) comes from [sample.cpp](sample.cpp), following [the earlier grid sampler][sampler]. These commands use GMP, C++17 and Python 3. They write the executable outside the checkout.

~~~sh
python3 -B check_rank.py
g++ -O3 -std=c++17 -Wall -Wextra -Werror sample.cpp -lgmpxx -lgmp -o /tmp/tatesample
for n in 32 128 512 2048; do /tmp/tatesample 60000 "$n" "$((n+250))"; done
/tmp/tatesample 12000 8192 8442
~~~

For each independent trial sample a uniform ternary unit at depth $n=2k$. For each $b=n/8,n/4,n/2,3n/4$, sample a fresh independent lift of its low $b$ trits. Each mismatch is a Bernoulli measurement of $G_b$ in [POSTERIOR](POSTERIOR.md). Columns are $n$, trial count, mark index, positive count in the original sample and four mismatch counts. Mark 0 means landing at 1. Marks 1 and 2 mean missing 1 through 8 or $n$ subsequent shortcut steps, respectively.

| Depth | Trials | Landing equals 1 | Miss through 8 | Miss through n |
|---:|---:|---:|---:|---:|
| 32 | 60,000 | 25,949 | 19,224 | 2,724 |
| 128 | 60,000 | 25,226 | 18,275 | 2 |
| 512 | 60,000 | 22,827 | 16,628 | 0 |
| 2,048 | 60,000 | 19,950 | 14,629 | 0 |
| 8,192 | 12,000 | 3,698 | 2,659 | 0 |

Entries in the final three columns are **mismatches** at $b=n/2$. With 12,000 trials the worst-case single-proportion standard error under independent sampling is about 0.0046. The columns share inputs. For the first mark at $n=8192$ the mismatch rate was about 0.308, compared with the plug-in limiting prediction $p(1-p)\approx0.246$ using $p=5205/12000$. There are substantial finite-scale effects. The full-deadline zeros have no force against a small exceptional basin. The two controls show why an argument based solely on approximating arbitrary landing marks would have a problem.

[sampler]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/sample.cpp
