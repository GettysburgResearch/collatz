# Jumps in the least-ancestor count for the Collatz shortcut

**22 December 2026 · PROPOSED research for review.** Collatz remains
open. The jump calculation concerns a count of rare finite trajectories.
The link to ordinary integers uses the unreviewed profile and mixing
work of [PR 248][profile]. The [first tie at 34](TIES.md) is a
separate finite result with an exhaustive checker.

## The question

Use $T(2v)=v$, $T(2v+1)=3v+2$. Let $A_n$ consist of $0<x<2^n$
satisfying both conditions
$$
 T^i x>x\quad(1\le i\le n),\qquad
 T^j m\ne T^n x\quad(0<m<x,\ j\ge0).
$$
The second clock is unlimited. The starting integer must be the least
positive ancestor of its endpoint, even allowing different arrival times.

Write $p=\log_3 2$, $H=h_2(p)$, $x_n=\{pn\}$ and
$\rho=(1-p)/p$. [Profile §§1,5][profile] proposes
$$
          |A_n|=2^{Hn}n^{-3/2}(F_A(x_n)+o(1))
$$
with $F_A$ positive, bounded away from zero and right-continuous.
That note obtains dense jumps for the count **without** the ancestor
requirement. It leaves open whether the analogous jumps persist when
the smaller competitors are excluded.

**Proposed answer.** For one constant $\gamma>0$,
$$
       \lim_{n\to\infty}
       n^{3/2}\frac{F_A(x_n-)-F_A(x_n)}{F_A(x_n)}=\gamma .
$$
In particular every sufficiently large index gives a downward jump,
so the jumps are dense. All variation of $\rho^x F_A(x)$ on $[0,1)$
is a countable sum of jumps. This concerns the one-sided limits of the
profile. The difference between consecutive finite counts is a different
quantity, since the phase changes by an irrational rotation.

## Proof route

1. [Walk](WALK.md) constructs a measure $\nu$ on infinite parity pasts.
   Its finite restrictions describe the terminal blocks of positive
   words at a specified score. The same measure works for all ceilings.
2. [Matching](MATCH.md) shows that at the ternary endpoint a maximum
   incoming score $M$ is attained almost everywhere. Write $I$ for
   the maximizing length. The measure of interest at date $n$ is
   $J_n=\int_{I=n}\rho^M\,d\nu$. The first date when two aligned
   affine maps agree bounds the number of possible translations.
3. [Windows](WINDOWS.md) controls the unbounded inverse clock. A
   competitor far behind the observed word pays a summable cost from
   the earlier suffix height. A separate construction proves
   $\sum_{|m-n|\le D}J_m\gg n^{-3/2}$ for one fixed $D$.
4. [Jump sizes](SIZES.md) separates the initial and terminal tests
   on the maximizing word. Its terminal factor is the original
   distribution of $M$ again. This gives the asymptotic at every
   large date and the formula $\gamma=\kappa\mathcal B$ in that note.
5. [Ties](TIES.md) shows why a strict score test alone can miss a
   smaller integer, even when the tied score is maximal at the deadline.

### Identification with the proposed ordinary profile

In [Profile §5][profile] the terminal factor $\phi_L(s)$ is precisely
[Jump sizes (6)](SIZES.md). Its limit is $\Phi(s)=\nu\{M<s\}$.
The initial factor $c_L$ decreases to $c_\infty$ because the positive
prefix weights $P(a)U^-(\sigma(a))$ are consistent by [Walk §2](WALK.md)
and the independent uniform trit restrictions are nested. The initial
test rejects a smaller meeting with both clocks at most $L$, using
the limiting slope comparison and the intercept on a tie.
Thus the proposed profile is $F_A=c_\infty F$, with $F$ as in
[Jump sizes (1)](SIZES.md), by the summable bound $\Phi_L(s)\le U^+(s)$.
Strict positivity of $c_\infty$ here uses [Profile §6][profile].
The constant cancels in the relative jump. The theorem about $F$ itself,
including nonvanishing, does not require that ordinary lower bound.

**Dependency boundary.** The comparison above uses PR 248 at
[b352f7e78bb61331ebe6f831968a3d899f47403c][profile], especially
its finite-word to integer transfer and its least-ancestor lower
bound. The transfer uses an ineffective arithmetic input. No independent
verification of that entire branch is claimed. The ballot and alignment
arguments needed for the history law are included locally with sources.
The main-branch reference point is
[ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a][main].
No claim of priority or change to the integrated status is intended.

## Replay and scope

Run in this directory with standard-library Python 3.11+.

~~~sh
python -B check_jumps.py
python -B check_ties.py
~~~

The first script checks positive ballot coefficients through length 10,
4,218 compatible equal-length matches, and a finite model with eight
letters and one uniform older endpoint modulo $3^8$. It compares the
winning word at every ternary class against independent inverse
division and tests the strict jump indexing by actual count. The
1,679,616 word/lift pairs are grouped by identical endpoint.
The second script exhausts the first ties and replays the five pairs.
Neither script proves an asymptotic.

**Open.** The infinite past here defines a ternary endpoint. It does
not supply one positive ordinary launch surviving all dates. In
particular the count of least ancestors has no automatic implication
for the mass of all trajectories staying above a fixed floor.

[profile]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/PROFILE.md
[main]: https://github.com/GettysburgResearch/collatz/tree/ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a
