# A signed local limit on one octave and an integer count criterion

**PROPOSED written theorem, source-qualified.** We localize
[CLOCK_SLICE](CLOCK_SLICE.md) simultaneously to one exact odd count
and one octave of starts. No moving interval of octaves and no
irrational weights are needed in the sign test. The proof gives a
local transport identity for a signed comparison of two ordinary
trajectories. An essential error term is summable at its exact
three-arm exponent.

Use $T(2x)=x$, $T(2x+1)=3x+2$ on positive integers. Fix a finite
nonempty set B of odd positive integers prime to three. Put $q(x)$
equal to the number of odd departures before first visiting B, or
$\infty$ on a miss. Let d be the ordinary natural density of starts
visiting B. Compare clocks with $\infty$ last and zero sign on ties.
Write
$$
  J_h(x)=\operatorname{sgn}(q(2x+1)-q(x))
                     {\bf1}_{\min(q(x),q(2x+1))=h} .
$$
Set $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $v=1/(4\mu^3)$.
Use the marginal densities $f_L,f_U$ of the two ordered positions
with joint law
$$
    \sqrt{\pi/v}(u-l)\phi_v(l)\phi_v(u){\bf1}_{l<u}\,dl\,du ,
$$
where $\phi_v$ is the centered normal density with variance v. Let
$$
         D(z)=F_L(z)-(1-d)F_U(z),\qquad
         D'(z)=f_L(z)-(1-d)f_U(z)
$$
with $F_L,F_U$ the distribution functions. Thus $d D$ is $P_d$ in
CLOCK_SLICE.

## 1. Statement

On the circle $\mathbb T=\mathbb R/\mathbb Z$ let $\lambda$ be the
ordinary limiting measure, of mass d, of
$$
             \log_2 x+\gamma q(x)\pmod 1
$$
on hits. Its existence and absence of atoms are recalled in §2.
Take integers $K\to\infty$ and $h\ge0$ such that
$$
                   z_K=\frac{h-K/(2\mu)}{\sqrt K}\to z\in\mathbb R .
$$
Then the count on a **single complete binary octave** satisfies
$$
 \boxed{\displaystyle
  \frac{K}{2^K}\sum_{2^K\le x<2^{K+1}}J_h(x)
   =2\log 2\,\sqrt{\frac\mu\pi}\,D'(z)
              \int_{\mathbb T} 2^{\{u-\gamma h\}}\,d\lambda(u)+o(1).} \tag{1}
$$
The integral lies between d and $2d$. For the harmonic weights
$w_x=\log_2((2x+2)/(2x+1))$ the corresponding formula is
$$
         K\sum_{2^K\le x<2^{K+1}}w_x J_h(x)
                    \longrightarrow \sqrt{\frac\mu\pi}\,d D'(z).   \tag{2}
$$

**Consequence for $B=\{1\}$.** For each positive integer a choose
$h=h(K,a)$ within two of $K/(2\mu)+a\sqrt K$. This can use rational
approximations. Count two finite sets of integers in $[2^K,2^{K+1})$.

* In the first set $q(x)=h$ and $2x+1$ has not visited 1 by h odd
  departures, including any subsequent halvings before the next odd
  departure.
* In the second set $q(2x+1)=h$ and x has not made such a visit.

Use the initial visit at time zero if it occurs. Both tests only
need the first $h+1$ odd departures, stopping sooner on a visit.
The first count minus the second is exactly the sum in (1).

* If universal convergence holds, for every a the first count is
  strictly greater for all sufficiently large K.
* If even one positive integer fails, for every sufficiently large
  a the second count is strictly greater for all sufficiently large
  K depending on a.

Indeed d is positive and $d=1$ is equivalent to universal convergence
by [COCYCLE](COCYCLE.md). The density ratio $f_L/f_U$ tends to zero
at positive infinity by CLOCK_SLICE §1. In either strict-sign regime
the size of the difference is comparable to $2^K/K$ at fixed a.
It would suffice to prove that for arbitrarily large a there are
arbitrarily large K with first count at least the second. This
inequality is **open**. Finite data cannot establish the required
quantifiers.

### Dependencies

We use the proposed [CLOCK_SLICE §§2–4](CLOCK_SLICE.md) with its
references as pinned in [COCYCLE, Inputs](COCYCLE.md#inputs).
Additional written inputs are the following, with the indicated
sources and their own dependencies.

* The whole-block three-arm bound is
  [POPULATION (1)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/POPULATION.md)
  at the exact exponent supplied by
  [VANDERMONDE (2)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/VANDERMONDE.md).
* The local trit comparison is [INVERSE_EXCESS (2)](../labels/INVERSE_EXCESS.md),
  including its specified white-point estimate.
* [MAXWELL (1)](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/fiber/MAXWELL.md)
  gives in particular absence of atoms of the individual first-hit
  residual laws. We use only this consequence. The simple-path
  reciprocal bound is for instance
  [COMPONENT §1](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/law/COMPONENT.md)
  and is also proved directly in §2 below.

## 2. A primitive with an angular test

Write $Y(t)=q(\lfloor 2^t\rfloor)$ for real $t\ge0$. For numerical
clocks use the antisymmetric edge $J(r,s)=\operatorname{sgn}(s-r)
e_{\min(r,s)}$, zero on ties, with the basis $e_j$ of
$\ell^1(\mathbb N_0)$. Let S shift the basis index up by one and
use $1+\infty=\infty$. Take a real periodic test f of bounded
variation with $\|f\|_\infty+\operatorname{Var}(f)\le1$. All bounds
are uniform in this class, so multiplication by any bounded fixed
constant is harmless. Put
$$
  j(t)=J(Y(t),Y(t+1)),\qquad
  g_f(s,h)=\int_s^{s+1} f(t+\gamma h)j(t)(h)\,dt,\qquad
  V_f(s,h)=\sum_{i\ge0}g_f(s+i,h).
$$
The sum is absolutely convergent for each fixed h by the low-count
tail in COCYCLE §2. We need the following weighted form of CLOCK_SLICE,
with $c=\sqrt 2\mu/\sqrt\pi$.
$$
 \begin{aligned}
 |V_f(s,h)|&\ll_B s^{-1/2}&& (s\ge 2,\ h\ge0),\\
 \sqrt h\,V_f(s,h)&=c\,D\!\left(\frac{h-s/(2\mu)}{\sqrt s}\right)
                \int f\,d\lambda+o(1)
 &&(s\to\infty,\ |h-s/(2\mu)|\le C\sqrt s).
 \end{aligned}                                                     \tag{3}
$$
Here s can be real and C is any fixed constant.

First, the phase used in the test is a first-hit residual modulo one.
If $x$ hits B at raw time l with odd count q and final target i,
$$
   \log_2 x+\gamma q-l=\log_2 i-
       \sum_{y\,\text{odd departure before the hit}}
                         \log_2(1+1/(3y)).                         \tag{4}
$$
For fixed large H, stop instead on first visiting $[1,H]$, assigning
the residual calculated from that landing state if it subsequently
hits B. The resulting mark takes finitely many values and is invariant
above H. It gives the correct hit status. On hits the residual error
is $O(H^{-\eta})$ for some absolute $\eta>0$. Indeed the path to
the first hit has no repeated departure state. For a direct bound
on $[R,2R)$ take $m=\lfloor(\log_2 R)/2\rfloor$ steps. The starts
with more than $.60m$ odd departures number $O(Re^{-c_0m})$ by the
parity bijection and binomial estimate. All other images lie below
$2R(3^{.60}/2)^m+(3/2)^m=O(R^{1-\eta})$. Except for the last m
states, the images along this path are distinct. Divide by R and
sum over dyadic R to bound the omitted reciprocal sum.

Ordinary convergence of the finite marks follows by COCYCLE's
density input. Uniform approximation on continuous tests now gives
$\lambda$. It is dominated by the sum of the individual first-hit
laws at the members of B, reduced modulo one, since the hit at the
first target is its first individual hit. Each of these measures is
atomless by MAXWELL, so $\lambda$ is atomless as well.

To check (3), repeat CLOCK_SLICE §2 with $t=s+u$, $u\in[0,1)$,
multiplying the coefficient at level h by $f(t+\gamma h)$.
Rotation takes u to $\{u+\gamma\}$ and shifts a clock by one,
so the horizontal edge in the rotated column has exactly the
required weight at its old clock. This proves the same identity (5)
there for $V_f(s,h)$, with the coefficient weights inserted. The
connector and the sum of the absolute square increments are each
$O_B(s^{-1/2})$ by the two- and three-arm bounds, giving the first
line of (3). All prefix estimates work for a real initial s by
bounding the sampling density against that on comparable binary
octaves. In the central range (6)–(7) of CLOCK_SLICE apply with
the same absolute bounds.

On the connector through level h, the weight on a nonzero edge is f
evaluated at the phase of the smaller finite clock up to a displacement
$O(2^{-s})$ modulo one. This follows by taking logarithms of the
floored inputs and using the one-clock rotation shift on the second
arm. In the signed entrance calculation, the target refinement
of CLOCK_SLICE applies unchanged to the first-$[1,H]$ landing mark
of this smaller clock. Indeed these colors are invariant above the
fixed H, and the finite clock test still uses B. The comparison
before all target visits and the coloring step in GRIDS therefore
give the same independent marks on surviving distinct particles.
For continuous f apply the finite-mark formula first and then
let H grow using (4). The replacement error is charged just on
prefix survival, of probability $O_B(s^{-1/2})$. A real shift of
the sampling octave does not change the mean initial gap in the
horizontal connector. Equivalently pass to a subsequence where
$\{s\}$ converges and use fixed proportional intervals in
CLOCK_SLICE §4. Vanishing end intervals cost $o(s^{-1/2})$ by the
same prefix survival bound on intervals of positive limiting width,
then letting that width decrease.

For uniformity over the indicated f, in the connector calculation
separate the two orientations. On any small fixed closed arc I of
the phase, the limsup of $\sqrt s$ times the probability of a
contributing connector with phase in I is at most $C_B\lambda(I)$.
To see this without assuming a rate for the color theorem, use
a fixed positive prefix fraction as in CLOCK_SLICE §3. On surviving
prefixes bound the test by the sum over the two arms of their
finite-hit marks in a continuous majorant of I. The marginal
color probabilities of each continuation are the ordinary ones
by GRIDS. Use the same finite marks and (4), multiply by the
survivor bound and then decrease the majorants to I. This also
bounds the cost of the $O(2^{-s})$ changes of phase. Partition
the circle into finitely many arcs of arbitrarily small
$\lambda$-mass. Approximation by a constant on each arc costs
at most the largest such scaled arc mass times the sum of their
variations. Interval tests themselves follow from continuous
majorants and minorants using atomlessness. Together with the
uniform square-increment error in (7) of CLOCK_SLICE this proves
(3), using subsequences for the bounded standardized threshold.

## 3. A transport identity at the three-arm scale

We use the unwrapped comparison
$$
       a(t)=J(Y(t),1+Y(t+\gamma)).
$$
For a function e on real s and integer h, set its values at negative
h to zero. Define the averaging operator
$$
  (P e)(s,h)=\tfrac12 e(s-1,h)+\tfrac12 e(s+\gamma-1,h-1).
$$
We claim that $E_f=g_f-Pg_f$ satisfies a local envelope bound.
For every sufficiently large integer r there are nonnegative numbers
$b_r(h)$ such that
$$
 \sup_{r\le s\le r+1}|E_f(s,h)|\le b_r(h)+e^{-c_1r},\qquad
                  \sum_{h\ge0}b_r(h)\ll_B r^{-3/2}.                \tag{5}
$$
The exponential remainder is allowed **per coefficient**. In the
use below only linearly many coefficients are sampled. The order of
the supremum and sum in (5) is important.

### The square

Around the square with vertices $Y(t),Y(t+1),1+Y(t+1+\gamma)$,
$1+Y(t+\gamma)$ the edge sum is
$$
     j(t)+a(t+1)-S j(t+\gamma)-a(t).
$$
Its norm integrates to $O_B(r^{-3/2})$ on $r-2\le t\le r+4$ by
the same fixed-family counted merger estimate as in COCYCLE §1.
It suffices to use the whole interval for the absolute value of each
coefficient. Thus if a can be replaced by $2j$ with an envelope as in
(5) on every subinterval of this range, after integrating against
$f(t+\gamma h)$, we obtain (5). Indeed $2j(t+1)=j(t)+S j(t+\gamma)$
up to these errors. The changes $t\mapsto t+1$ and
$(t,h)\mapsto(t+\gamma,h-1)$ leave the test unchanged modulo one.

### Removing an integer cell

Write $2^t=x+u$, $0\le u<1$. On the lower half of this cell j is
zero, and on the upper half it is $J(q(x),1+q(3x+2))$ for large r.
Meanwhile a uses $3x+\lfloor3u\rfloor$ in place of $3x+2$.
In integrating, replace $dt$ by $du/(x\log2)$ and freeze the test at
the left edge. The total error on the enlarged interval for each h
is $O(2^{-r})$ by the variation bound and $x\asymp2^r$.
Incomplete end cells cost the same. Thus the contribution to $2j-a$
per complete cell, apart from $f(\log_2 x+\gamma h)/(3x\log2)$,
is the coefficient at h of
$$
 \sum_{b=0,1}\big[J(q(x),1+q(3x+2))-J(q(x),1+q(3x+b))\big].
$$
By triangle cancellation we may replace this by
$$
              S\sum_{b=0,1} J(q(3x+b),q(3x+2)).                    \tag{6}
$$
The error vanishes unless the three involved labels in some triangle
are distinct. Its weighted absolute coefficient sums over the entire
enlarged interval therefore have total norm $O_B(r^{-3/2})$.

### A telescoping trit comparison

All that remains is to bound the contribution of (6) with (5).
Write $F_c(y)=J(c,q(y))$ for an anchor clock c and put
$$
   G_c(x)=2F_c(3x+2)-F_c(3x)-F_c(3x+1).
$$
Taking $c=q(3x+2)$ gives precisely the unshifted sum in (6).
For an interval I of $2^l$ consecutive x of size comparable to $2^r$,
$0\le l\le\sqrt r$, every fixed c satisfies
$$
           \left\|\sum_{x\in I} G_c(x)\right\|_1
                          \ll_A 2^l(1+l)^{-A}                     \tag{7}
$$
for every fixed A. In fact the sum is the trit test
$3{\bf1}_{y\equiv2\bmod3}-1$ on three consecutive intervals of
$2^l$ integers against $F_c(y)$. In l shortcut steps the target set
cannot yet be reached, so $q(y)=Q_l(y)+q(T^l y)$. Apply INVERSE_EXCESS
(2) to the bounded scalar tests obtained by applying any functional
of dual norm at most one to $F_c$. For $l=0$ use the trivial bound.

Partition the x-axis into aligned blocks of length $2^l$ for
$l=0,1,2,4,8,\ldots,l_*$, stopping at the largest power of two
$l_*\le c_2\sqrt r$ for a sufficiently small fixed $c_2>0$.
For each block take c from $q(3x+2)$ at its first x. Pass from one
partition to the next by subtracting the two corresponding expressions
$G_c$ on every smaller block. **The subtraction vanishes on the whole
smaller block unless the parent contains at least three clocks**
among its triples $q(3x+b)$, $b=0,1,2$. Indeed among two vertices
all edge comparisons are differences of potentials, independent
of the choice of anchor in those vertices.

The proportion of x in such bad parents of log length $l'$ is
$$
                         \ll_B(1+l')^3 r^{-3/2}.                    \tag{8}
$$
To verify this regard each x as a potential center and include the
entire family $3x+b$ for $|b|\le 4\cdot 2^{l'}$. Starting at a common
grade (one is convenient), this family contains all required points
in its parent. POPULATION has parameter $O(1+l')$ here. Use its
three-class bound with the sharp exponent at $\lfloor r/3\rfloor$
steps, decreasing $c_2$ if necessary. This needs no distribution
assumption on the low bits of a **block endpoint**. It counts all
x in the bad parents using a complete comparable interval and the
binary prefix comparison. All states start high enough for a counted
merger to force equality of the final clocks.

For each smaller block use (7) for both anchors. Freeze the smooth
factor $1/x$ and the bounded-variation test on that block. Over the
enlarged interval the freezing errors per coefficient total
$O(2^{l-r})$ up to an absolute constant, by summing the variations
and using the maximum block length. Incomplete blocks at either end
of an arbitrary subinterval have the same trivial cost. For the
remaining terms take the **absolute value of the sum in each complete
block** at each coefficient, with weight $O(2^{-r})$. Use the whole
enlarged list of blocks, including either end block if necessary, for
the envelope. Since the anchors were fixed by the aligned partition,
this envelope is simultaneous over the subintervals. By (7)–(8) its
sum norm is
$$
                O_A((1+l)^{-A}(1+l')^3 r^{-3/2}).
$$
Sum over the successive pairs $l,l'$ with $A=8$. The final partition
uses (7) alone at cost $O((1+l_*)^{-8})$. All discarded terms are
exponentially small per coefficient even after summing the levels.
This proves the asserted replacement and (5).

The telescoping is useful here. Taking the three-arm cost directly
at the largest block size and the trit gain separately would not
give the required exponent in (5).

## 4. Averaging the transport and taking a lattice difference

Let $s\to\infty$ be real, $h=s/(2\mu)+z_s\sqrt s$ integral with
$|z_s|\le C$. We prove
$$
       s g_f(s,h)=\sqrt{\mu/\pi}\,D'(z_s)\int f\,d\lambda+o(1).     \tag{9}
$$
Throughout this step f is the **same** at every intermediate scale,
although it can be chosen separately at each original pair $(s,h)$.
Write $p_m(q)=2^{-m}\binom mq$, zero outside the usual range, and
fix $0<\epsilon<1/10$. Take $N=\lfloor\epsilon s\rfloor$.

### Accumulated error

For every $m\le2N$ iteration gives
$$
 g_f(s,h)=\sum_q p_m(q)g_f(s-m+\gamma q,h-q)
                 +O_B(\sqrt{m+1}\,s^{-3/2}).                     \tag{10}
$$
Indeed the errors are $P^i E_f$, $0\le i<m$. Group i into dyadic
ranges $M\le i<2M$, treating i zero separately. In one such range
all binomial probabilities are $O(M^{-1/2})$. Group the terms also
by the integer part r of $s-i+\gamma q$. At fixed r and q there is
at most one i, and the indices $h-q$ are distinct as q varies.
Thus (5) bounds the absolute contribution at any r by
$O_B(M^{-1/2}s^{-3/2})$ plus an exponentially small error, since
$r\asymp s$. There are $O(M)$ values of r. The sum over ranges
proves (10). This gain allows m to be a small fixed proportion of s.

### The main term

Average (10) over $N\le m<2N$. For fixed q set
$$
      W_{m,q}=V_f(s-m+\gamma q,h-q),\qquad b=m-2q.
$$
The main-term coefficient in (10) is $W_{m,q}-W_{m-1,q}$, since
changing m by one moves the lower endpoint by one. Over
$N-1\le m<2N$, $0\le q\le2N$, subtract the affine approximation
$$
   B_{m,q}= \frac{c\sqrt{2\mu}}{\sqrt s}\int f\,d\lambda
           \left[D(z_s)+\frac{b}{2\mu\sqrt s}D'(z_s)\right].       \tag{11}
$$
By (3), uniformly in this range,
$$
  |W_{m,q}-B_{m,q}|\ll_C s^{-1/2}
                 \left(o(1)+\epsilon+\frac{b^2}{s}\right).         \tag{12}
$$
For $|b|\le\sqrt s$ the new standardized argument is exactly
$$
      \frac{z_s+b/(2\mu\sqrt s)}{\sqrt{1-(m-\gamma q)/s}}.
$$
The denominator differs from one by $O(\epsilon)$, and the change
in prefactor $1/\sqrt{h-q}$ from $\sqrt{2\mu/s}$ has relative
size $O_C(\epsilon+s^{-1/2})$. Taylor's theorem on a fixed compact
interval proves (12) there. For $|b|>\sqrt s$ use the first line of
(3) and $1+|b|/\sqrt s\le2b^2/s$.

For clarity, the variation bound needed in summation by parts is
$$
 \sum_q |p_{m+1}(q)-p_m(q)|
              \left(1+\frac{(m-2q)^2}{m}\right)\ll m^{-1/2}.
                                                                    \tag{13}
$$
For $q\le3m/4$ the difference is bounded by
$O((1+|m-2q|)/m)p_m(q)$ by the binomial ratio. Use the second
and fourth central moments. The remaining tail is exponentially
small by the binomial bound. At a single endpoint m, the same
weighted sum with just $p_m(q)$ is bounded absolutely.

Sum the error difference from (12) against $p_m(q)$ by parts in m
for each q. At the two ends use the single-probability estimate,
with $m$ or $m-1$ in (12) as required. In the interior use (13).
After division by N the cost is bounded by
$$
      O_C\!\left(\frac{o(1)+\epsilon}{\sqrt{sN}}
                    +\frac{1}{N\sqrt s}\right).
$$
The term $B_{m,q}-B_{m-1,q}$ is constant in m and q and equals
$c D'(z_s)\int f\,d\lambda/(\sqrt{2\mu}\,s)$. The probabilities
sum to one. By (10), after multiplication by s the total error has
limsup $O_C(\sqrt\epsilon)$. Send $\epsilon$ to zero and use
$c/\sqrt{2\mu}=\sqrt{\mu/\pi}$. This proves (9).

## 5. Exact unweighting

At integer $s=K$ the test $f=1$ gives exactly the left side of (2)
in (9). For (1) take the uniformly bounded-variation tests
$f(u)=2^{\{u-\gamma h\}}$. On $[K,K+1)$ the weight is now
$2^{t-K}$. For $X=\lfloor2^t\rfloor=x$, only the upper half of
$[x,x+1)$ in the variable $2^t$ contributes. Thus
$$
       g_f(K,h)=\frac{1}{2^{K+1}\log2}
                            \sum_{2^K\le x<2^{K+1}} J_h(x)
$$
exactly for large K. This proves (1).

The angular factor in (1) comes from the phase of the smaller clock.
It cannot simply be replaced in this derivation by an average over
uniform phase. The statement keeps the angular distribution even
at single-clock precision.

## 6. Finite checks and scope

[SignedHeat.lean](SignedHeat.lean) proves the two-vertex anchor
identity, the cell factors after division into sixths, the exact
binary iteration with defect and a summation-by-parts identity.
It uses integer values after clearing denominators. The analytical
bounds, the conditional limits and (1)–(2) are written arguments.
With Lean 4.36.0 and Std the six printed theorems use at most
`propext`, `Classical.choice` and `Quot.sound`.

[check_octave.py](check_octave.py) counts with two bounded procedures
and compares their labels. It checks unweighting on each of six
equal subcells in the ordinary variable. It also tests the heat
identity on a deterministic array through depth 100. For $B=\{1\}$,
$K=12$, $h=29$ the counts were 9 and 24. For $K=15$, $h=36$ they
were 111 and 105. This illustrates that the asserted eventual sign
need not hold on a small octave.

Replay from this directory with

```sh
lean -DwarningAsError=true SignedHeat.lean
python3 -OB check_octave.py
```
