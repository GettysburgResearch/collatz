# Banthia's incoming-path period test

**External result, conditional on finite computations.** Rahil Banthia,
[A lower bound on the length of a Collatz cycle](https://github.com/anotb/collatz-density/blob/7c2ce7463fe6704c93c3d4f45f4f603062c4c1d4/cycles/note/period.tex),
17 December 2026. This review pins [the public package](https://github.com/anotb/collatz-density/tree/7c2ce7463fe6704c93c3d4f45f4f603062c4c1d4/cycles)
and supplies a separate arithmetic check.

Count $k$ odd operations $x\mapsto3x+1$ and $h$ halvings in a lap of
a positive cycle other than $1,4,2$. The ordinary period is $k+h$.
Under the shortcut map $T$ that combines each odd operation with its
first halving, the lap takes $h$ steps. The stated lower bounds are

| Odd operations $Q$ | Shortcut steps $P$ | Ordinary steps $N=P+Q$ |
|---:|---:|---:|
| 4,300,088,629,776,831 | 6,815,479,227,973,696 | 11,115,567,857,750,527 |

The ordinary figure is $31{,}266.994\ldots$ times the 355,504,839,929
in [Bařina (2025)](https://doi.org/10.1007/s11227-025-07337-0).
This leaves existence open and gives no exclusion of infinite escape.

## What has to be trusted

[CycleResult.lean](https://github.com/anotb/collatz-density/blob/7c2ce7463fe6704c93c3d4f45f4f603062c4c1d4/cycles/proof/CycleResult.lean#L94-L119)
takes two inputs to prove $Qh\le Pk$ and the period bounds.

1. Each odd $1<x<2^{64}$ eventually drops below $x$. Banthia cites
   Bařina's verification below $2^{71}$.
2. The seven return tests A through G succeed. The selected starts
   must reach below $2^{48}$ in at most 2,048 shortcut steps.
   The [receipt](https://github.com/anotb/collatz-density/blob/7c2ce7463fe6704c93c3d4f45f4f603062c4c1d4/cycles/receipt.json)
   gives 4,595 jobs and 39,052,455,425,844 checks with zero unresolved.
   Some starts can occur multiple times.

We inspected the theorem statement, note and receipt. We did not build
the upstream Lean project, reproduce the CPU/GPU runs or independently
verify their link to the formal hypotheses.

## Reusable mechanism

The least **positive start feeding the cycle**, including starts outside
the cycle, is bounded below by the small-descent input. For a cycle point
$x_i=T^i(x)$ let $J_i$ count odd departures and put
$p=766512153894657$, $q=483615324366283$, $P_0=P-8p$, $Q_0=Q-8q$.
Banthia minimizes the following rounded height over incoming paths
$T^s(z)=x_i$, $3\nmid z$, $0\le s\le16$, where $J_s(z)$ counts
odd departures from $z$.

$$
D_i=\min_{z,s}\left\lfloor Q_0\log_2(z-3/2)+Q_0(i-s)
              -P_0(J_i-J_s(z))\right\rfloor .
$$

Batch A controls recovery of the minimum to at most one unit above
an earlier value. The later tests force drops by eight units at aligned
restarts within a budget of $Q$ odd steps. The identity
$P_0Q-Q_0P=8$ preserves the alignment. A full lap changes the minimum
by precisely $Q_0h-P_0k$ because the available incoming paths repeat.
This last comparison is where a periodic orbit gives more than a
general escaping orbit. A local minimum with bounded recovery alone
does not force ordinary descent.

## Exact arithmetic replay

The product over odd departures gives $h/k>\log_2 3$.
Assume Banthia's upper bound $h/k\le P/Q$. Since $p/q<\log_2 3$
and $qP-pQ=1$, the integers $u=qh-pk\ge1$ and $v=Pk-Qh\ge0$ give

$$
k=Qu+qv,\qquad h=Pu+pv,\qquad
0\le v/u < (P-Q\log_2 3)/(q\log_2 3-p).
$$

[replay.py](replay.py) encloses both logarithms by rational sums and
geometric tail bounds. It verifies that the slope cutoff lies strictly
between 3 and 4 and determines the exact row ends through
$2\cdot10^{17}$ ordinary steps. Below $2N$ only $u=1$ and
$v\in\{0,1,2,3\}$ survive. The complete 447 reconstructed rows match
the SHA-256 of the normalized [source CSV](https://github.com/anotb/collatz-density/blob/7c2ce7463fe6704c93c3d4f45f4f603062c4c1d4/cycles/lengths.csv)
with the header and terminal newline removed and LF separators.
They are arithmetic candidates only. Run `python3 replay.py` here.
