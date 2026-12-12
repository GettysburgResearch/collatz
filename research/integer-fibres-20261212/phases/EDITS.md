# Changing the periodic reference along an ordinary path

**Proposed elementary theorem.** The binary parity tape of a simple
positive Collatz path has edit distance at least a constant times
the **square of the logarithm** of its length from *every* periodic
reference of power-saving period. This includes insertions and
deletions. The reference may change with the length and its drift
may approach zero. More generally the reference can switch between
unrelated periods, provided its cumulative ones count stays near a
line in the sense below.

Use $T(2x)=x,\ T(2x+1)=3x+2$ and binary logarithms. Start at an
ordinary positive integer $x$, let $x_t=T^t x$, $e_t=x_t\bmod2$,
$Q(t)=\sum_{i<t} e_i$, $H(t)=\log(x_t+1)$, $\gamma=\log 3$.
Assume $x_0,\ldots,x_{N-1}$ are pairwise distinct. Fix $0<\theta<1$
and require $H(0)\le N^\theta$.

## 1. Statements

For all sufficiently large $N$ the following hold with constants
depending only on $\theta$.

1. Suppose some $p\in[0,1]$ satisfies
   $|Q(t)-pt|\le N^\theta$ at all $0\le t\le N$.
   Any partition of the tape into pieces, each a contiguous part
   of a periodic binary string of period at most $N^\theta$, has
   at least $c_\theta(\log N)^2$ pieces. There is no limit on
   the size of a dictionary and no requirement that any of the
   periods agree, even in their one densities.
2. The Levenshtein distance to any finite substring of any periodic
   sequence of period at most $N^\theta$ is at least
   $c_\theta(\log N)^2$. In addition the same lower bound holds
   on the number of pieces if each may use any periodic word of
   that length bound with a **common one density**, with free
   changes of phase, word and period.
3. For every fixed $0<\epsilon\le\theta$, at each integer lag
   $N^\epsilon\le l\le N^\theta$, there are at least
   $c_{\epsilon,\theta}(\log N)^2$ indices $0\le i<N-l$ with
   $e_i\ne e_{i+l}$. At a fixed lag the proof of this last claim
   would require additional control of the clock.

The power saving can be very small. Part 1 is useful when there are
few changes yet a genuinely moving choice of reference word. Part 2
in particular gives a lower bound for deviations from the fastest
growing word $111\ldots$, but also from any sequence of choices of
longer words.

This extends the sampling in [PR 233, SAMPLES](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/horizon/SAMPLES.md).
[RUNS](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/section/RUNS.md)
handles completely changing periods without the near-line assumption
at a different rate by the quantitative Subspace Theorem. Here the
discrepancy hypothesis allows an integer change of scale at every
sampling date. It does not require the same number of odd steps
between successive samples.

## 2. One interval away from the start

We prove a uniform finite-scale assertion in asymptotic form.
Replace $N,\theta$ by $n,\lambda$ with $0<\lambda<1$. Require the
same height, simplicity and clock hypotheses through $n$ and put
$C=2^{20},\ s=\lfloor n/C\rfloor$. Suppose just the bits in
$[s,n)$ have a partition into $k$ periodic pieces of periods
at most $n^\lambda$. We claim
$$
        k>\kappa\log n,\qquad \kappa=(1-\lambda)/64,                \tag{1}
$$
for all sufficiently large $n$ depending only on $\lambda$.

Assume otherwise. Uniformly in $0\le t\le n$, with $\delta=\gamma p-1$,
$$
             H(t)=\delta t+O(n^\lambda+\log n).                    \tag{2}
$$
Indeed the log of $x_t$ has additive error
$\sum_{i<t:e_i=1}\log(1+1/(3x_i))=O(\log n)$ by distinctness,
and replacing the log by $H(t)$ costs at most one.

Each periodic piece has a rational phase at each of its dates.
For a period word of length $r$ and $q$ ones, its prescribed
affine iterate is $(3^q z+c)/2^r$ with $0\le c\le 3^r-2^r$
by comparison at zero with all ones. Its fixed point
$\rho=c/(2^r-3^q)$ has numerator and
denominator of absolute value at most $3^r$. The
denominator is odd. Rotating the word corresponds to
updating $\rho$ by the prescribed branch, by uniqueness of the
fixed point for the rotated affine map. Thus within a piece
the difference from its phase evolves homogeneously.

In particular if a piece beginning at $u$ has length $l>r$,
then $x_u\ne\rho$. Otherwise $x_u=x_{u+r}$ violates simplicity.
The integer $(2^r-3^q)(x_u-\rho)$ is divisible by $2^l$,
using homogeneity to the end of the piece with the **old**
continued phase, and coprimality with three. Consequently
$l\le H(u)+\gamma r+1$. Apply this to a longest piece, of
length at least $(n-s)/k$. By (2),
$$
                  0<n/(2k)\le \delta n,\qquad \delta<0.59 .        \tag{3}
$$
This allows drift tending to zero. We will use the actual
quantity $\delta n$ to choose the relation length.

## 3. An integer grid with room for the phase denominators

Put $W=n/(Ck)$. For the offsets $v$ of all piece boundaries from
$s$, use the fractional parts of $a v/W$ with
$0\le a\le256^k$. Pigeonholing into $256$ intervals in each of
at most $k$ coordinates gives, by subtraction, an integer
$1\le a\le256^k$ with $\|av/W\|\le1/256$ at all boundaries.
Set $L=\lfloor W/a\rfloor$. Then
$$
    \frac{n^{1-8\kappa}}{2Ck}\le L\le W,\quad
    \|v/L\|\le1/128,\quad
    k n^\lambda+n/L+\log n=o(L).                                  \tag{4}
$$
Here $n/L^2=o(1)$ bounds the rounding loss.
Take $h=\lceil L/128\rceil,\ w=2h+2,\ g=L-w$ and sample at
$t_j=s+h+1+jL$. For every full block contained in $[s,n)$,
no switch occurs in $(t_j,t_j+g]$. Therefore all the effects
of changing the phase occur in the last $w$ steps.

Use the common positive denominator
$D=\prod |2^r-3^q|$ over the $k$ selected periods, one per piece,
and set $Z_t=D(x_t-\rho_t)$ with the phase in force at $t$.
Then $\log D=O(kn^\lambda)=o(L)$ and $|D\rho_t|\le3^{kn^\lambda}$.
At a switch we have an additive jump of magnitude at most
$2\cdot3^{kn^\lambda}$ in $Z$ **after** the homogeneous update.
With $q_j=Q(t_{j+1})-Q(t_j)$, the first $g$ homogeneous steps
show $2^g\mid Z_{t_j}$. Unrolling the block gives
$$
        2^L Z_{t_{j+1}}=3^{q_j} Z_{t_j}+2^g E_j,\qquad
        |E_j|\le 2 k\,3^{kn^\lambda} 2^w3^w .                    \tag{5}
$$
Indeed a jump at offset $u>g$ contributes the jump times
$2^{u-g}$ times three to the number of remaining odd steps.

Choose $b=\lceil pL\rceil$, and a nonnegative integer $F$ such
that the **integer** exponents
$$
        a_j=F+jb-Q(t_j)+Q(t_0)
$$
are all nonnegative and $o(L)$ for all grid points before $n$.
One may take $F=\lceil 2n^\lambda\rceil$. This follows from the
clock hypothesis and (4). Put
$$
          y_j=3^{a_j} Z_{t_j}/2^g,\quad A=3^b,\quad B=2^L.
$$
For samples followed by a full block these are signed integers.
Since $q_j+a_{j+1}=b+a_j$, (5) gives
$$
                 |B y_{j+1}-A y_j|=3^{a_{j+1}}|E_j|
                         \le M=2^{\lceil L/10\rceil}.             \tag{6}
$$
Here $(1+\gamma)w/L\to(1+\gamma)/64<1/10$. The exponent
correction is what lets a single geometric progression work
despite changes to the word and to its odd count.

## 4. A short relation versus the height reached

Use the following integer lemma from
[SAMPLES §1](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/horizon/SAMPLES.md).
For $A\ge B>0$ coprime, suppose (6) holds for successive
entries of $y_0,\ldots,y_{m+d-1}$ with $d\ge1$. If
$$
 R\le B,\quad dRM<B,\quad 2d R Y+1<R^d,\qquad
                        |y_i|\le Y\quad(0\le i<d),
$$
then
$$
                       |y_m|\le d^2 R M A^d.                       \tag{7}
$$
Briefly, by pigeonhole the first $d$ entries satisfy a nonzero
linear relation with integer coefficients $|c_i|<R$. Moving its
window one step preserves the zero because the residual divided
by $B$ has magnitude below one and is integral. After $m$
shifts compare the last window to $(A/B)^i y_m$. The cleared
coefficient $\sum c_i A^i B^{d-1-i}$ is a nonzero integer
by reduction modulo $B$ at the last nonzero term after removing
the common power of $B$. Summing the geometric error bounds
gives (7). The slightly weaker bound displayed here also
follows from the Lean proof using $B^d$.

Take
$$
 m=\left\lfloor\frac{7n}{10L}\right\rfloor,\quad
 d=\left\lfloor\frac{\delta n}{20L}\right\rfloor,\quad
 R=2^{\lfloor3L/4\rfloor}.
$$
By (3)–(4),
$$
       \delta n/L\ge C/2,\qquad d\ge 26000,\qquad
       t_{m+d}<n .
$$
All required samples are therefore available. Also $B\le A$ by
(3), $\log A\le1.59L$, and $dRM<B$ since $\log d=o(L)$.

For the first $d$ samples, (2) and (4) give
$$
       \log(1+|y_i|)\le\delta(s+h+1+dL)+o(L)
                                      \le0.61dL .
$$
For the last inequality use $\delta s\le\delta n/C$,
$\delta n<20(d+1)L$ and $\delta<0.59$.
Thus $Y=2^{\lceil0.62dL\rceil}$ meets the lemma's size test.
It follows from (7) that
$$
                \log(1+|y_m|)\le1.6dL\le0.08\,\delta n .
$$
But $H(t_m)\ge0.70\,\delta n-O(L)$ by (2). More precisely it
is at least $0.70\,\delta n-L-o(L)$. The phase numerator has
logarithmic size $o(L)$, so subtraction cannot halve $D x_{t_m}$
for large $n$. Dividing by $2^g$ gives
$\log(1+|y_m|)\ge0.70\,\delta n-2L-o(L)>0.6\,\delta n$.
This contradiction proves (1).

## 5. Many intervals and changing references

For part 1 choose $\theta<\zeta<1$ and
$\theta/\zeta<\lambda<1$. Apply (1) for $n=C^j$ between
$N^\zeta$ and $N$. The global error and period allowances fit
$n^\lambda$ and each interval $[n/C,n)$ needs at least
$\kappa\log n-1$ internal cuts. The intervals are disjoint and
there are $\gg_\theta\log N$ of them, proving part 1.

For part 2, $r$ edits split the original tape into at most
$2r+1$ periodic fragments including possible singletons.
Its prefix counts differ from $pt$, where $p$ is the one
density of the reference, by at most $N^\theta+2r$.
Indeed compare to the matched reference prefix, whose length
differs by at most $r$ and whose count differs by at most $r$.
If $r\le(\log N)^2$, part 1 with any slightly larger exponent
below one gives the claim. For separate common-density pieces,
the error is at most their number times $N^\theta$, so the
same argument applies.

For part 3, if $r$ comparisons at lag $l$ fail, cut immediately
before the later endpoint of each failed comparison. The resulting
at most $r+1$ pieces have period $l$, allowing pieces shorter
than the period. Each complete aligned block of length $l$
differs from the initial block in at most $r$ positions by
telescoping down each residue class. Thus for $p$ the fraction
of ones in the initial block,
$$
                        |Q(t)-pt|\le rN/l+l .
$$
If $r\le(\log N)^2$, take an exponent strictly between
$\max(1-\epsilon,\theta)$ and one for part 1. This proves
part 3.

## Scope

This argument precludes very cheap approximations to the parity
tape. An escaping path could have a much higher error count,
and a cycle of length comparable to $N$ need not have a period
saving a power of $N$. The estimate does not exclude either.
The switch normalization, integer obstruction and growth tests
are separated so that the first two may be replayed independently.

### Lean replay

[Variable.lean](Variable.lean) checks exact divisibility on clean
runs, a geometric error bound on an interval with jumps, the varying
exponent normalization and (7) for the normalized samples. The jump
lemma uses $6^w J$ if each raw $2Z'-3^e Z$ has magnitude at most
$J$. This also suffices in (6) by taking $J=4\cdot3^{kn^\lambda}$.
The actual phase choice, grid selection, quantitative sizes and
word conclusions are written arguments. With the exact
[Samples.lean](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/horizon/Samples.lean)
in a temporary import root on LEAN_PATH, use Lean 4.36.0 and
[Mathlib as in the replay](../RECOVERY.md). Run in that root after
copying Variable.lean there.

~~~sh
lean -DwarningAsError=true -o Samples.olean Samples.lean
lean -DwarningAsError=true Variable.lean
~~~

The four printed declarations use only propext, Classical.choice and
Quot.sound.
