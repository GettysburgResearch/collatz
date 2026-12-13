# A dilation test for extra cycles, independent of escape

**PROPOSED written theorem, source-qualified.** Use
[OCCUPATION](OCCUPATION.md) and its inputs. For arbitrary
positive cycles, write $p_C$ for the number of odd vertices on
one lap, $t_C$ for the shortcut period and
$$
     \delta_C=t_C\ln2-p_C\ln3
                    =\sum_{y\in C\ {\rm odd}}\ln(1+1/(3y))>0.
$$
Let $d_C$ be the ordinary density entering C,
$\lambda=\ln(4/3)=2\nu$ and $C_1$ the cycle of one.
The odd trit densities $H_q$ of OCCUPATION have period
$2\cdot 3^q$ and mean $1/2$. Fix $c_0>0$ as there, decreasing
it if necessary to be below one.

## 1. Cycle counting in the negative half

We prove the following assertions.

* For **any** nonnegative nonzero continuous compactly supported
  $h$ on $(0,\infty)$, boundedness along a subsequence of
  $\int h(s)H_q(-s)\,ds$ is equivalent to finiteness of the
  set of positive cycles.
* If that set is finite, the measure obtained from
  $\Lambda(ds)/s$ of [OCCUPATION (5)](OCCUPATION.md) by
  $u=-\ln s$, restricted to $u>-\ln c_0$, is the restriction
  of a measure on the line of the form
  $$
            \frac{w_E}2\,du+\sum_C \sigma_C .                      \tag{1}
  $$
  Each $\sigma_C$ is a **positive singular** atomless periodic
  measure of period $\delta_C$ with mass $\nu d_C p_C$ per
  period. Its mean intensity is at least $c p_C$ for some
  absolute $c>0$.
* Conditional on finiteness, **there is no positive cycle
  except $C_1$** if and only if, for all continuous test
  functions h compactly supported in $(0,c_0)$,
  $$
     \boxed{\displaystyle
       \lim_{q\to\infty}\int h(s)
                [H_q(-s)-H_q(-3s/4)]\,\frac{ds}s=0.}             \tag{2}
  $$
  No assumption of absence of escape is used here.
  Together with boundedness in the first test and
  $\liminf_q H_q(1)=0$ this gives an equivalence with full
  convergence. The latter condition follows from
  [OCCUPATION (3)](OCCUPATION.md) exactly when there is no
  escape, since f is positive at the positive integers.

None of these tests is proved to have the required value here.

## 2. Lower bounds and infinitely many cycles

We first record the absolute lower bound
$$
                              d_C\gg\delta_C .                    \tag{3}
$$
For each odd y on C choose an odd unit child
$x=(2^g y-1)/3$ outside the cycle, $1\le g\le12$, $x\ge3$.
The powers of two modulo nine run through all six units, so
there are four exponents in that range giving odd integer
children prime to three. At most one is on C and at most
one is 1. The chosen children over the different y have
disjoint entire predecessor sets. Each first enters C at
its own odd parent in odd time, and its state just before
entry is fixed. By [PR 237, TAO (2)][T] and existence of
ordinary densities each contributes $\gg1/x\gg1/y$.
Sum and use $\ln(1+1/(3y))\le1/(3y)$.

Use the corrected heights $R_k^*$ of OCCUPATION and the
law there. For each path destined for C, begin at the first
cycle vertex at or after its global minimum. The prefix to
this vertex followed by at most one more lap has survival
product at least $c_0$, after decreasing this absolute
constant to the square of the simple-segment bound if needed.
Indeed up to the global minimum the path is simple. If the
global minimum lies on the cycle, the following lap may repeat
part of that simple prefix. If it lies before the cycle the
whole pre-entry path is simple. The same assertions hold on
the limiting paths by fixed suffix approximation.
Write $z_i$ for the corrected height at each of the first
$p_C$ positions from this chosen entrance. Then
$$
                 z_i\ge c_0\min C,\qquad
         \text{all subsequent corresponding heights are }
                         z_i e^{-j\delta_C},\quad j\ge0 .        \tag{4}
$$
Every position before entrance, including the negative indices,
has corrected height at least $c_0$.

Now take an interval $[a,b]$ strictly inside the positive set
of h. In any infinite list of distinct cycles $\min C\to\infty$
by disjointness, and $\delta_C\to0$ by the dyadic reciprocal
tail on a simple lap in [CONJUGATES §3](../cauchy/CONJUGATES.md).
For all sufficiently late cycles every list in (4) contains
at least $\ln(b/a)/(2\delta_C)$ terms in $[a,b]$.
The lower-bound part of OCCUPATION §4 applied to finite
subcollections of the nonnegative terms thus gives a liminf
of the tested mass at least a positive constant depending on h
times $\sum_C d_C p_C/\delta_C$ over any finite sublist of
these cycles. More explicitly, take finite sets of pairs
$(m,k)$ there and then use monotone convergence of the
limiting expectation. Equation (3) proves divergence with
infinitely many cycles. With finitely many, (5) there gives
convergence to a finite number. This proves the first test.

## 3. The local spectrum

For $u>-\ln c_0$ only (4) contributes among the paths in
the second term of OCCUPATION (5). Indeed an escaping path
is simple throughout. For this range of u the progression
$j\ge0$ in (4) can be extended to $j\in\mathbb Z$ without
introducing any further points. Thus one may take
$$
       \sigma_C=\nu\,\mathbb E\left[
          1_{\{\text{destination }C\}}\sum_{i=1}^{p_C}
                 \sum_{j\in\mathbb Z}
                       \delta_{-\ln z_i+j\delta_C}\right].
$$
This is a countable combination of translates of restrictions
of the ordinary first-minimum log laws. Their singularity and
atomlessness were checked in OCCUPATION §4. Its mass on a
half-open period is exactly $\nu d_C p_C$, and (3) gives the
asserted intensity bound.

Under finiteness, (2) means the measure (1) is invariant by
translation by $\lambda$ on the indicated half-line. Certainly
this holds if the only cycle is $C_1$. Conversely a positive
cycle other than $C_1$ has $\delta_C/\lambda$ irrational.
Indeed rationality and independence of $\ln2,\ln3$ over the
rationals would give $t_C=2p_C$. Yet on any such cycle
$2^{t_C}\le(10/3)^{p_C}$ since all odd states are at least three.

Group cycles by rational ratios of $\delta_C$. Each group
has a common period P that is an integer multiple of all its
individual periods. Its sum of measures is positive and singular,
so at some nonzero frequency $\xi\in P^{-1}\mathbb Z$ its
Fourier coefficient is nonzero. Otherwise Fourier uniqueness
on a period would give constant density. The long-interval
mean against $e^{2\pi i\xi u}$ equals this coefficient divided
by P, with the sign convention of integration against that
exponential. Every other group contributes zero by geometric
summation, since their frequency sets are disjoint away from
zero. If the chosen group excludes $C_1$, translation invariance
on the half-line forces the same coefficient to be zero, because
$\xi\lambda\notin\mathbb Z$. This contradiction proves (2).

## 4. Two logarithmic intensity bounds

With finite cycles the following inner limits exist and the
first formula is exact:
$$
 \lim_{M\to\infty}\lim_{q\to\infty}
     \frac1M\int_{e^{-M}}^1 H_q(-s)\,\frac{ds}s
          =\frac{w_E}2+\nu\sum_C\frac{d_C p_C}{\delta_C}.        \tag{5}
$$
Use (1) and atomlessness at the endpoints. If escape is absent,
the right side is at least $1/2$, with equality exactly for
universal convergence. Indeed $\delta_{C_1}=2\nu$ and
$\delta_C/p_C<2\nu$ for every other cycle. With infinitely
many cycles the inner integrals diverge by §2.

At large real radii, writing $d_E$ for the ordinary escape
probability, we have
$$
 \liminf_{M\to\infty}\lim_{q\to\infty}
     \frac1M\int_1^{e^M} H_q(-s)\,\frac{ds}s
            \ \ge\ \frac12+\frac{w_E}2+
                             \frac{\nu d_E}{\ln(3/2)} .           \tag{6}
$$
Use OCCUPATION (5) and Fatou. On every positive-mass minimum
cell the negative indices satisfy
$\ln R_{-k}^*/k\to\ln(4/3)$ almost surely by (1) of
[PR 217, the ordinary inverse ray][I] in odd time,
using the transient suffix reduction of OCCUPATION §3 and
$c_0 Y_{-k}\le R_{-k}^*\le Y_{-k}$. They therefore contribute
$\nu/\ln(4/3)=1/2$ in the lower limit. Each escaping positive
tail has $R_k^*\to\infty$ and successive ratio at most $3/2$.
It supplies at least $M/\ln(3/2)-O_{\rm path}(1)$ indices in
the indicated log range. This proves (6). An upper bound of
$1/2$ in (6) would in particular exclude escape.

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[I]: https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-critical-rigidity-20261128/ordinary/NATURAL_INVERSE_RAY_EQUIDISTRIBUTION.md
