# Conditional concentration at a near return

**Proposed written theorem with a finite Lean identity.** A persistent
angular coefficient forces a local concentration in *real* cells, even
for sums of arbitrarily many independent copies at each fixed order.
The width of the selected subinterval can be as small as a constant
times the square root of the cell width. The conclusion concerns a
positive portion of the mass. The argument applies at every diverging
distance from the floor in the sense specified below.

Use the setup of [COEFFICIENT](../waves/COEFFICIENT.md), in particular
its elementary angular discrepancy assertion. For fixed irrational
$\alpha$ and $b>1$ let
$$
 u_{i+1}=u_i+\alpha+e_i\pmod 1,\qquad
 0\le u_i<1,\quad y_i=b^{u_i},\quad |e_i|\le C/S
$$
for a list of N dates. All samples of a date are uniform on this list.
Write $e(t)=\exp(2\pi\mathrm i t)$. Assume $S,N\to\infty$ and
$V\to\infty$, $V=o(S)$. No polynomial rate is needed in this result.
For the odd Collatz clock the choices are $b=2$, $\alpha=\log_2 3$,
with all states at least S.

Fix $r\ge1$. For independent dates $i_1,\ldots,i_r$, intervals
$I_1,\ldots,I_r\subset[0,1)$ and $|a_j|\le1$, put
$$
 X=V\sum_{j=1}^r a_j y_{i_j},\qquad
 A=\{u_{i_j}\in I_j\text{ for all }j\} .
$$
The intervals and coefficients may vary. Suppose along the sequence
$$
   \big|\mathbb E 1_A e(X)\big|\ge\rho>0.                         \tag{1}
$$
For example if $D(V)\ge\epsilon$ in COEFFICIENT, this holds after
choosing a witnessing interval and $a_j\in\{1,-1\}$ arbitrarily,
with $\rho=(\epsilon/2)^r$. One takes r fixed before passing to the
limit. Let $\nu$ be the law of X **conditional on A**.

Take any positive integer return q, set
$$
 \zeta=q\alpha-\operatorname{nint}(q\alpha),\qquad
 \beta=b^\zeta-1,\qquad Q=1/|\beta|,
$$
and assume
$$
 Q\to\infty,\qquad q\sqrt Q=o(\min(S/V,N)).                        \tag{2}
$$
One may additionally require $Q=o(V)$ to get a nontrivial range.
These choices exist by irrationality, taking returns sufficiently
slowly. If $\|h\alpha\|\ge c h^{-B}$ for $B\ge1$, one can take
$Q\asymp R^2$ for every $R\to\infty$ with
$R^{2B+1}=o(\min(S/V,N))$. Indeed there is an integer $h\le R^2$
with $0<\|h\alpha\|\le 2/R^2$. Multiply h by the smallest positive
integer bringing the distance to at least $R^{-2}$. This gives a
return $q\ll R^{2B}$ with $\|q\alpha\|\asymp R^{-2}$. The finite type
bound for the Collatz rotation may be taken from the two-logarithm
input in [PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).

## 1. A local spectral conclusion

Partition the line into half-open intervals C of any common length
at most $Q/4$, with arbitrary grid origin. Let $p_C=\nu(C)$ and
$\nu_C$ be the law conditional on C when $p_C>0$. Use
$$
 L(s)^2=\sum_C p_C\left|\int e(sx)\,d\nu_C(x)\right|^2,
 \qquad J=\lfloor\sqrt{\rho Q}/100\rfloor .
$$
For every nonempty $D\subseteq\{0,\ldots,J-1\}$, for all sufficiently
large parameters,
$$
 \boxed{\qquad
   \frac1{|D|^2}\sum_{j,k\in D}L((j-k)\beta)^2\ \ge\ \rho^2/2 .
       \qquad}                                                        \tag{3}
$$
In particular every set of more than $4/\rho^2$ indices in this range
has two distinct members with $L((j-k)\beta)\ge\rho/2$. For r equal
to one, the frequencies on the original $y$ variable have gained a
factor $Q/|j-k|$ with only an absolute loss in the size of the
coefficient, measured in this **conditional root mean square**.
The localization is important. No global coefficient at such a
frequency follows by dropping the conditioning.

To prove (3), for $|d|<J$ translate every sampled date by $dq$.
The fraction lost at an end is $O_r(Jq/N)$. Each angle moves modulo
one by $d\zeta+O(Jq/S)$. The maximum absolute size of this displacement
before reduction tends to zero by (2). Uniformly distributed dates
therefore meet the seam or an interval endpoint in a vanishing
fraction of cases, uniformly in d. Here we use the elementary
interval discrepancy $o(1)$, valid also without a rate by first
using a fixed large block of an irrational rotation and then sending
that block length to infinity. On all remaining samples the new X
is $(1+\beta)^d X+O_r(VJq/S)$. Hence
$$
 \mathbb E[1_A e((1+\beta)^d X)]
               =\mathbb E[1_A e(X)]+o(1)                            \tag{4}
$$
uniformly in these signed d. Dividing by $\Pr(A)\ge\rho$ gives the
corresponding statement under $\nu$.

In each cell choose its left endpoint $x_C$. For large Q,
$$
   |(1+\beta)^d-1-d\beta|\le 4 J^2/Q^2.
$$
This follows, also for negative d, from the bound on the second
derivative of $t\mapsto(1+t)^d$ for $|t|\le1/Q$ and $J/Q\to0$.
In (4) one may thus replace $e((1+\beta)^d X)$ on C by
$$
 e\big(((1+\beta)^d-1-d\beta)x_C\big)\ e((1+d\beta)X)
$$
at cost at most $2\pi J^2/Q\le\rho/100$. Cauchy over C gives
$L(1+d\beta)^2\ge\rho^2/2$ for all large parameters.

For completeness, the following positivity inequality removes the
common carrier **after** summing over j and k. For each cell,
$$
 \begin{split}
 \sum_{j,k\in D}\left|\int e((1+(j-k)\beta)x)\,d\nu_C(x)\right|^2
 &=\iint e(x-y)\left|\sum_{j\in D}e(j\beta(x-y))\right|^2
                   \,d\nu_C(x)d\nu_C(y)\\
 &\le \sum_{j,k\in D}\left|\int e((j-k)\beta x)\,d\nu_C(x)\right|^2.
 \end{split}                                                       \tag{5}
$$
Take the real part on the first line. The average over cells now
proves (3). [LocalPackets.lean](LocalPackets.lean) proves the finite
complex exchange identity and the inequality for arbitrary sample
vectors. Use $z_{ij}=e(j\beta x_i)$ and weights equal to the conditional
sample masses times $e(x_i)$. The file passed Lean 4.36.0 with Mathlib
and warnings as errors. The printed dependencies of `exchange` and
`remove_phase` are `propext`, `Classical.choice` and `Quot.sound`.
The rotation, Taylor, asymptotic and concentration arguments are
written proofs.

## 2. Square-root concentration and additive energy

Take cells of length $Q/4$. In each occupied cell C one can choose
an interval $B_C$ of length at most $C_\rho\sqrt Q$ so that
$$
                    \sum_C\nu(C\cap B_C)\ge\rho^2/4 .              \tag{6}
$$
Indeed take D to be all J indices in (3). The left side is the
average, for two independent samples x and y *within* C, of
$$
 \left|J^{-1}\sum_{j<J}e(j\beta(x-y))\right|^2
     \le \min\left(1,\frac{Q^2}{4J^2|x-y|^2}\right),
$$
using $|x-y|\le Q/4$. Interpret the bound at zero as one. Distances
above $Q/(J\rho)$ contribute at most $\rho^2/4$. By averaging over y
choose a center in each cell capturing at least its conditional close
pair probability within this radius. This proves (6), for instance
with $C_\rho=400\rho^{-3/2}$ eventually.

With natural logarithms and entropy under $\nu$, (6) gives
$$
 H\left(\lfloor X/\sqrt Q\rfloor\mid\lfloor 4X/Q\rfloor\right)
     \le (1-\rho^2/4)\tfrac12\log Q+O_\rho(1).                    \tag{7}
$$
Use the grid based at zero, recording first whether $X\in B_C$.
On success there are $O_\rho(1)$ possible small cells within C,
and otherwise $O(\sqrt Q)$ possibilities. For $Q\asymp R^2$ the
same estimate with $\lfloor X/R\rfloor$ given $\lfloor X/R^2\rfloor$
and $\log R$ follows by bounded overlaps of the grids.
[Digit entropy](DIGIT_ENTROPY.md) gave conditional costs on each of
two adic grids, conditioning on the lower digits. Equation (7) uses
**coarser real cells** and includes convolution powers.

In particular, independently sample $X'$ with the same law as X.
For $Q\le V$, (6) and Cauchy on the $O_{b,r}(V/Q)$ occupied cells imply
$$
       \Pr_\nu\{|X-X'|\le C_\rho\sqrt Q\}\gg_{b,r}\rho^4 Q/V.     \tag{8}
$$
The same conclusion up to a factor $\rho^2$ holds without conditioning
either sample on A. For all $a_j=1$ put
$F(t)=N^{-1}\sum_{i<N}e(t y_i)$. Then
$$
 \int_{|t|\le V/\sqrt Q}|F(t)|^{2r}\,dt\gg_{b,r,\rho}\sqrt Q .      \tag{9}
$$
In fact with $B=V/(4C_\rho\sqrt Q)$ integrate against the triangular
weight $(1-|t|/B)_+$. Its transform at h is
$B(\sin(\pi Bh)/(\pi Bh))^2$, positive at zero by continuity and
bounded below by $B/2$ at $|h|\le C_\rho\sqrt Q/V$. Applying this to
$h=(X-X')/V$ in the unconditioned law proves (9).

An upper estimate $o(\sqrt Q)$ in (9) for even one fixed order r and
one admissible growing Q would thus rule out the original bias.
A sparse population can have strong conditional concentration and
large energy. There is no such upper bound here, and the result alone
does not establish descent or rule out cycles.
