# Pointwise tests for Collatz

**PROPOSED research, 13 December 2026. Collatz remains open.**
The most promising direction here is to compare two actual portions
of **one** ordinary orbit. For escape this forces exact integer
relations at prescribed time differences. For cycles the same
order comparison can be combined with the very limited ways in
which adjacent ranks can lose convexity. A separate construction
makes smaller failing starts in *other* components, even in cases
where searching for a smaller visitor to the same state is ineffective.

Use $T(x)=x/2$ on evens and $T(x)=(3x+1)/2$ on odds.
A parity word lists input bits from left to right.
The odd subsequence satisfies $2^{a_i}x_{i+1}=3x_i+1$ with $a_i\ge1$.
An escaping orbit tends to infinity. A failing start never visits one.
Any such orbit either escapes or eventually enters a nontrivial cycle.
The results below concern positive ordinary integers.

## 1. An exact constraint on every escape

Start with [CROSSINGS](sc/CROSSINGS.md). Put $\gamma=\log_2 3$ and
$\delta_p=\lceil p\gamma\rceil-p\gamma$. For **every** escape and
every positive integer $p$ with
$\delta_p<\log_2(1+1/(3x_0))$, there is a date $t$ with
$$
             x_{t+p}=2^k x_t+u,\qquad k\ge3,\qquad
                          0<3u<2^k-1 .
$$
This includes all sufficiently large upper convergent denominators.
The proof slides a window of $p$ odd steps. Its sum of logarithmic
corrections eventually drops below $\delta_p$. At the last crossing
two successive odd equations trap the integer $u$. If $k=3$ then
$u=1$ and $x_{t+p+2}=9x_t+2$. Otherwise $x_{t+p}>16x_t$.

In particular, if $m_n=\min_{i\ge n}x_i=o(n^2)$, there must be
arbitrarily late ninefold rises in $o(n)$ steps. An escape in
$c n^\alpha\le x_n\le Cn^\alpha$ eventually, with $0<\alpha<2$
and $C<9c$, is impossible. For $1<\alpha<2$ and $C<16c$, §3
even locates $\gg Q^{2-\alpha}$ distinct relations $x_{t+p}=8x_t+1$
with $x_t\equiv11\bmod12$ on scales comparable to each large
convergent denominator $Q$. Under $C<15c$ there is a corresponding
family of exact fivefold returns.

[PACKING](sc/PACKING.md) gives multiplicity without a growth
envelope. For a convergent denominator $Q$ put $H=Q^2/m_n$.
If $H$ is large, at least $c\log H$ ninefold rises on the tail
have disjoint endpoints and duration at most $2Q+3$. Either there
is a sixteenfold rise within that duration or there are at least
$H/128-4$ disjoint exact $8X+1$ and $9X+2$ returns as above,
starting at $X\le512m_n$ for $n\ge1$.

**Next question.** Can the identities at *different* shifts hold on
the same orbit? A calculation on a single pair is insufficient.
Fast escape, and sufficiently irregular slow escape, remain possible
under this argument.

The separate [scale](sc/SCALES.md) and [edit](sc/EDITS.md)
arguments charge complexity along ordinary simple paths. They use
the quantitative Subspace Theorem and unit-equation inputs identified
there. The every-prefix bound in SCALES §8 is for overlapping
earlier copies and literals. Neither complexity input is needed for
the crossing proof.

## 2. Descent without a common future

A simple example rules out any infinite concatenation of $110$ and
$1110$ at a least failing start. First take the equivalent blocks
$110$ and $1101$, postponing the case of an initial extra one.
Every boundary value is $z=32u-5$. Send it to $17u-5$.
On $110$ the companion uses $110$, and on $1101$ it uses $0111$.
Both follow the same integer parameter, which increases strictly.
They escape on disjoint orbits, and the companion is smaller.
[DISJOINT](peers/DISJOINT.md) handles the possible leading bit,
runs of two or four, and larger families.

| Construction | What it permits |
|---|---|
| [LAGS](peers/LAGS.md) | Subtract a later iterate under a local rule on words. A second construction allows unbounded runs of both zeros and ones. |
| [GAPS](peers/GAPS.md) | A disjoint escape on a language whose finite prefixes can resist all-depth searches for smaller merging ancestors. See the [ancestor count](peers/README.md) for its precise conditioning. |
| [TWO-INSERTIONS](peers/TWO-INSERTIONS.md) | After any fixed prefix, insert one, two or three extra ones independently between sufficiently long runs of $110$. |
| [TEMPLATES](peers/TEMPLATES.md) | Elementary signed substitutions, an explicit finite test, and a proof of actual integrality at every boundary. [LIFT](peers/LIFT.md) and [GENERAL](peers/GENERAL.md) sharpen thresholds for $110$. |
| [BOOST](peers/BOOST.md) | Every ordering of a repeated word with fraction of ones in $(1/\gamma,7/8]$, with one fixed insertion word. Uses the finite cover in [STEERING](peers/STEERING.md) at the upper end. |
| [UNIFORM](peers/UNIFORM.md) | Both the initial prefix and the insertion may grow. Obtain exponentially many exponentially smaller starts, using [RESIDUES](peers/RESIDUES.md). |

In the last two results fix a template $U$. The stream after the
prefix is any infinite concatenation of $U$ and $U^kW$.
For example, take $U=110$ and $k$ sufficiently large. The prefix
can contain up to $k/2$ ones and arbitrarily many zeros.
Take **any** $W$ of length at most $k/40$ and use it throughout.
There are at least $2^{k/2}$ failing starts with that same prefix
and ratios to the original between
$(2/3)2^{-\lfloor k/8\rfloor}$ and $(5/6)2^{-\lfloor k/8\rfloor}$.
For escape the resulting components are pairwise disjoint. The
pointwise implication needs no assumption about typical parity bits.

### Allowing the inserted word to change

[BRIDGE](peers/BRIDGE.md) gives a different construction. Compare
$x$ with $y=\lfloor x/13\rfloor$. Restore $X=13Y+12$ and equal
odd counts at unboundedly many boundaries. This transfers failure
and gives disjoint escapes. Any pair of prescribed finite words
can be inserted at synchronized positions in such a block with
linear overhead. Even an arbitrary first prefix at any starting
residue modulo 13 extends to such a boundary in linear length.
These finite properties hold because one can **choose** the
connecting bits. They exhibit the limitation of factor tests.

**Missing step.** These implications neither produce a positive
integer with such a stream nor force a least failure to have one.
The open issue is to force the required joins along the stream
of one fixed ordinary start. Agreement for arbitrarily long *changing* finite inputs
would not suffice.

## 3. A cycle cannot stay near fourfold spread

Let $s$ be the least odd state of a nontrivial positive cycle, $X$
the greatest odd state, $p$ the number of distinct odd states, and
$z=\log_2 s$. The [gap argument](cycle/GAP.md) gives, for every
$s\ge64$ without a height ceiling,
$$
           |X-4s|>\max\{\sqrt{s},\ 2^{-157}s^{18/31}/z^{72/31}\}.
$$
The square-root term has a short elementary proof with no computation.
The stronger term uses the [fixed integer moment table](sorted/README.md)
and a [self-contained separation estimate](sorted/LOG.md).
The absolute value matters. Values below the forbidden interval
remain open at unbounded heights. The contribution here is effective
constants, and no claim of an asymptotic record is made.

The finite result is **one-sided**:
$$
            1<s\le 2^{119\,000\,000}
            \quad\Longrightarrow\quad X>(4+2^{-25})s .
$$
Here is the join and the stronger information on numbers of visits.
All visit counts are strict lower bounds and refer to distinct odd
states. Peaks beyond the displayed thresholds need no upper bound.

| Range of $z$ | States counted | More than | Proof |
|---|---|---:|---|
| $71\le z\le8192$ | $x_i>9s/2$ | $p/4096$ | [FINITE](cycle/FINITE.md) then [WIDE](cycle/WIDE.md) from 768 |
| $768\le z\le8192$ | $x_i>128s/27$ | $p/4096$ | [WIDE](cycle/WIDE.md) |
| $2048\le z\le4096$ | $x_i>5s$ | $p/32768$ | [WIDE](cycle/WIDE.md) |
| $4096\le z\le2^{21}$ | $x_i>81s/16$ | $p/131072$ | [WIDE](cycle/WIDE.md) then [energy](energy/README.md) from 65536 |
| $2048\le z\le2^{21}$ | $x_i>9s/2$ | $p/16384$ | [energy](energy/README.md) |
| $8192\le z\le2^{21}$ | $x_i>128s/27$ | $p/32768$ | [EXTEND](energy/EXTEND.md) |
| $2^{21}\le z\le68\,745\,201$ | $x_i>128s/27$ | $p/16384$ | [EXTEND](energy/EXTEND.md), prior list inputs |
| $2^{21}\le z\le68\,745\,201$ | $x_i>(19683/4096)s$ | $p/65536$ | [EXTEND](energy/EXTEND.md), prior list inputs |
| $65536\le z\le119\,000\,000$ | $x_i>(4+2^{-25})s$ | $0$ | [ARC](cycle/ARC.md) |

The main finite conclusion uses [Bařina's published verification](https://doi.org/10.1007/s11227-025-07337-0)
below $2^{71}$, then FINITE, WIDE and ARC. It does **not** require
the 171 prior rows. Those rows are needed for the two explicitly
marked visit bounds, which use the middle list sizes from
[PR 228 at its frozen head](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/occupation_lattice_receipts.txt).
The earlier [occupation result](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/PHYSICAL_OUTLIER_OCCUPATION.md)
also reaches $4.0001s$ through $z=77\,000\,000$.

The finite arguments use two different effects. For larger spreads,
[BLOCKS](energy/BLOCKS.md) controls the possible folded labels
in short groups, including visits at arbitrary height. For a narrow
range, ARC uses a mesh of actual visits to show that an exceptional
height can affect at most one date in a record. Counting the two
neighboring second differences then forces a small period, inconsistent
with the [continued-fraction bound](energy/README.md#1-the-clock-comparison).
Passing the final height requires a new all-denominator estimate
or a much stronger period bound.

[ONE_HIGH](sorted/ONE_HIGH.md) and the [higher differences](stencil/README.md)
give obstructions to purely local sign arguments. [FRAME](stencil/FRAME.md)
refutes a proposed general binary triple count. None of these examples
is a counterexample to Collatz.

## Replay and evidence

Run from this directory with assertions enabled. The numerical work
used Python 3.12, gmpy2 2.3.2, python-flint 0.9.0 and a C++17 compiler
supporting signed 128-bit integers.

~~~sh
set -e
for f in peers/check*.py sc/check*.py sorted/check.py stencil/check.py
do
  python -X utf8 -B "$f"
done
c++ -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all \
  peers/check_adaptive.cpp -o /tmp/collatz-adaptive
/tmp/collatz-adaptive
for f in cycle/check*.py energy/arithmetic.py energy/transfer.py \
         energy/slabs.py energy/extend.py
do
  python -X utf8 -B "$f"
done
python -X utf8 -B energy/slabs.py --lattices
python -X utf8 -B energy/clock_bound.py
~~~

The full lattice replay reproduced all 1,881 fresh rows.
The two full clock runs agreed on 29,203,239 common partial
quotients and maximum 35,381,579 for the larger enclosure.
The saved data in the older 171 rows were checked for provenance
and the joins repriced, without regenerating their lattices.
The low starting range was taken from the published source.
The scripts verify finite inequalities, identities and examples.
The general arguments are written proofs awaiting independent review.
From the checkout root the separate repository check is
~~~sh
python -X utf8 -B tools/validate.py --regressions
~~~
