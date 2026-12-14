# Two observations near the central descent time

**Proposed written theorem.** At all sufficiently large dates a
single escaping orbit forces a positive proportion of an exponentially
growing source interval to have already accumulated at least half
a specified amount of loss, then remain below the specified amount
for the entire future. At the same time one can ask for a particular
terminal parity pair, a narrow range of odd counts and one of only
$O(\sqrt n)$ possible terminal values. Conversely if all trajectories
are bounded, **even one instance** of the finite two-date test
below becomes impossible at large dates. No uniform stopping bound
is assumed.

This is different from [BANDS](BANDS.md): we keep a second date
to exclude all cycles, prescribe the shortcut date and work at
central source size. The positive fraction uses the joint strict
cone estimate as in [INTERVALS](INTERVALS.md). The converse and
the single-start equivalence are elementary.

## Statement

Let $T$ be the shortcut, $Q_n(x)$ the number of odd departures
through n steps and
$$
      B_n^*(x)=1-\frac{3^{Q_n(x)}x}{2^n T^n x}
              =1-\prod_{\substack{0\le j<n\\T^jx\ {\rm odd}}}
                         \frac{3T^jx}{3T^jx+1}.
$$
The star distinguishes a shortcut count from the odd count of
[BANDS](BANDS.md). Use $0<\epsilon<1/100$ and the finite test
$$
            B_n^*(x)\ge \frac{11}{20}\epsilon,\qquad
            B_{2n}^*(x)\le\epsilon .                               \tag{1}
$$
Either inequality can be checked by integer arithmetic for rational
$\epsilon$.

* If every orbit is bounded, then for **each fixed** $\epsilon$
  there is $n_0(\epsilon)$ such that no positive integer x passes
  (1) at any $n\ge n_0$.
* If an orbit escapes, then for every sufficiently small fixed
  $\epsilon$ (depending on that orbit) and all sufficiently large
  $n=2g$, put $X=(4/3)^g$. At least $c\epsilon X$ odd integers
  $X/2<x<3X$ pass (1), for an absolute $c>0$. In fact they all
  eventually meet the given orbit and can be chosen with
  $B^*_\infty(x)\le\epsilon$, satisfying
  $$
   y=T^{2g}x>\sqrt g/20,\qquad y,\ Ty\ \text{odd},\qquad
   Q_{2g}(x)=g+\lfloor\log_3 y\rfloor \le g+\sqrt g.              \tag{2}
  $$
  There are at least $c'\sqrt g$ distinct choices of y on the
  given orbit, each receiving at least $c'\epsilon X/\sqrt g$
  such starts.

Thus, for example, the following estimate would exclude escape,
even allowing infinitely many unknown cycles. The estimate is
**open**:
$$
   \liminf_{\epsilon\downarrow0}\liminf_{g\to\infty}
     \frac{\#\{x\in(X/2,3X):x\ \mathrm{odd},\ (1),(2)\}}
          {\epsilon X}=0,\qquad n=2g.                             \tag{3}
$$
The limits can use any prescribed positive sequence of $\epsilon$
tending to zero in the outer limit. The order of the limits
matters.

## Why long transients followed by cycles cannot mimic (1) indefinitely

For each simple finite shortcut segment, the sum of
$\phi(u)=\log(1+1/(3u))$ over its odd departures $u>M$
is $O(M^{-\delta})$ for some absolute $\delta>0$.
For an elementary proof, in $[2^k,2^{k+1})$ discard the last k sites
of the whole segment. At most $3^k2^{-3k/5}$ sites have more than
$3k/5$ odds in the next k steps, by the parity bijection and summing
$2^{\#\mathrm{odd}}$ over all words. All other images after k steps
are at most $2\cdot3^{3k/5}+(3/2)^k$ by the affine formula and are
distinct. The exponential bases are less than two. Dyadic summation
proves the claim. The same bound holds on a single lap of a cycle
since $T^k$ is injective there. The argument also gives convergence
of the series on any escaping ray.

Write $L_n=-\log(1-B_n^*)$ for the sum of the tolls. Fix $\epsilon$
and take M so large that the bound on simple segments is at most
$\epsilon/100$. Suppose all orbits bounded. If there is a visit to
a value at most M at some date at most n, then $L_{2n}$ tends
uniformly to infinity with n on these paths. Each of the finitely
many small starts eventually follows a cycle of positive toll and
there are at least n remaining dates.

Otherwise all of the first n departures exceed M. If a cycle is
encountered, split these departures at the entry into the cycle,
and take as many complete laps as possible. Deleting those laps
leaves a simple list of departures with the same connections.
The first inequality in (1) gives $L_n\ge0.55\epsilon$, so the
complete laps must supply at least $0.54\epsilon$. In particular
there is at least one such lap. The next n steps contain at least
as many complete laps, possibly rotated. Therefore
$L_{2n}\ge1.09\epsilon>-\log(1-\epsilon)$, contradicting (1).
Without any repetition the bound on the simple list already
contradicts (1).

## How an escape supplies the simultaneous sample

Write $y_i=S^i y_0$ on the escaping ray and
$a_i=v_2(3y_i+1)$. Set $s_i=\sum_{j<i}a_j$ and $m=\lfloor\sqrt g\rfloor$.
The preceding packing estimate gives
$$
  s_i=i\log_2 3+\log_2(y_0/y_i)+O(1)
          \le i\log_2 3+O_{y_0}(1).
$$
Thus among the first m departures at least
$(2-\log_2 3)m-O_{y_0}(1)$ have $a_i=1$, since all others
cost at least two halvings. Discard $y_i\le\sqrt g/20$ and any
fixed initial segment. Distinctness leaves at least $\sqrt g/4$
choices for large g. At each such $y=y_i$ set
$$
 k=g+\lfloor\log_3 y\rfloor,\qquad
             X\le y\,2^{2g}/3^k<3X.
$$
Since $y_i+1\le (3/2)^i(y_0+1)$ we have $k\le g+\sqrt g$
for all sufficiently large g. The reverse of the prefix from
$y_0$ to $y_i$ has total $s_i=O(\sqrt g)$ and intercept
at least $y/(3y_0+1)$.

Fix $\epsilon$ so that $0.9\epsilon<1/(3y_0+1)$. Apply
[INTERVALS (2)](INTERVALS.md) at this y with k gaps, total $2g$,
$R=0.9\epsilon y$ and $\rho=11/18<2/3$. Both clock restrictions
there hold with $D=4$ for g sufficiently large, and $R\to\infty$.
This gives $\gg\epsilon X/\sqrt g$ odd inputs in the claimed
source interval, all with
$$
        0.55\epsilon\le B^*_{2g}(x)\le 0.9\epsilon .
$$
The tail on the ray from $y_i$ costs at most $\epsilon/10$ in
log toll by excluding a fixed initial segment. Thus
$B^*_\infty(x)\le\epsilon$ as well. Different y are disjoint
targets on the same date, so the counts add without overlap.
## One last balanced date per selected source

There is a variant in which all the prefixes are balanced in their
two parity counts. Assume the same escape and sufficiently small
fixed $\epsilon$. For every large g there are $\gg\epsilon X$
odd $X/2<x<2X$, with $X=(4/3)^g$, each with some
$g-2\sqrt g\le k\le g$ such that
$$
  Q_{2k}(x)=k,\quad T^{2k}x,\ T^{2k+1}x\ \text{odd},\quad
  B_{2k}^*(x)\ge 0.55\epsilon,\quad B^*_\infty(x)\le\epsilon .
$$
Moreover $2Q_j(x)>j$ for **every** $j>2k$. In particular each
x is used just once even without dividing by the number of k.
This last statement enables an additional finite test, for example
by demanding these strict inequalities through $4g$ and using
$B^*_{4g}\le\epsilon$ instead of the infinite loss. The bounded-orbit
argument for (1) still applies.

Indeed let $d_i=2i-s_i$ on the ray. This integer sequence starts
at zero, increases at each step by at most one, and
$d_i\ge(2-\log_2 3)i-O_{y_0}(1)$. For each level
$1\le d\le \lfloor\sqrt g/3\rfloor$ choose its last occurrence i.
It satisfies $i\le \lfloor\sqrt g\rfloor$ for large g,
$a_i=1$, and $d_j>d_i$ for every $j>i$. In shortcut steps the
excess of odd over even from $y_i$ stays strictly positive: it
first rises by one in each gap and then decreases to the level
at its end, which is still strictly positive.

After the same height and initial deletions there are
$\gg\sqrt g$ retained i. Use
$k=g-\lfloor\log_{4/3} y_i\rfloor$, so
$X\le y_i(4/3)^k<(4/3)X$ and $k\ge g-2\sqrt g$. Apply the
same marked estimate, now at k gaps and total $2k$. Each i gives
$\gg\epsilon X/\sqrt g$ inputs with the desired future since
they land on $y_i$ in perfect balance. If one x served twice, it
would have two last balanced dates or two values at the same date.
Both are impossible.
## Finite checks

Run `python -B check_intervals.py` from this directory. It checks the
strict final-bit subtraction and decoding on 10,263 strict words
of at most 14 bits including the empty word, 3,840 combinations
of a branch replacement and a strict tail, the loss identity
through 80 dates on starts 1 through 2,048, and the agreement of
two finite tests for excess after 1,573 occurrences of a balanced
prefix followed by 11. The script supplies no evidence for the
limiting upper bound.
