# First visits on a repeated binary block detect every ordinary failure

**Explore · PROPOSED, source-qualified.** The observation is finite
and uses only ordinary positive shortcuts. It detects a failure by
counting **successful** trajectories in a specified late window.
The proof needs the scalar path, arrival and angular estimates
used in [Routes](Routes.md), plus the uniform joining bound of
[PR 250, Ties (1)][ties]. These are proposed research inputs.
No distribution of late states on an escaping orbit is assumed.
Vanishing of the late mass remains open.

## 1. The experiment

Let $T(x)=(3^e x+e)/2$, $e=x\bmod 2$, let $Q_t$ count odd
departures through the first $t$ steps, and let $\tau_y$ be first
visit time to $y$ including zero, with infinity on misses. All
logs are binary. Write $\gamma=\log 3$ and $\mu=1-\gamma/2$.
Take positive integers $n,M$ with $M$ large and put
$$
 m=Mn,\qquad Z\ \text{uniform on }[2^n,2^{n+1})\cap\mathbb Z,
 \qquad X=(2^m+1)Z .
$$
Thus the binary expansion of $X$ uses two copies of $Z$
separated by zeroes. Write $p_y$ for the natural density of
visits to the fixed positive target $y$, and $p=p_1$.

All limits in this note are successive. A statement that
$r_{n,M}$ tends to $r$ means
$\lim_{M\to\infty}\limsup_{n\to\infty}|r_{n,M}-r|=0$.
Then
$$
 \boxed{\begin{aligned}
   \Pr(\tau_1(X)\le 5m)&\longrightarrow p^2,\\
   \Pr(5m<\tau_1(X)\le 9m)&\longrightarrow p(1-p),\\
   \Pr(9m<\tau_1(X)<\infty)&\longrightarrow0 .
 \end{aligned}}                                                   \tag{1}
$$

In particular ordinary Collatz is equivalent to zero limiting
mass in the **second** window. Indeed $p>0$ and any failure
implies $p<1$ by [Renewal §7][renew], as detailed below. A
failure would give positive lower limiting mass as $n$ grows
for every sufficiently large fixed $M$. In probability the late
window agrees with the event that $Z$ fails and $X$ succeeds.
The test never needs to classify failures to run.

### Strong form

Let $H=\lfloor n/2\rfloor$ and retain the full pair
$$
 \mathcal R=(Q_H(Z),T^H Z).
$$
This determines $J=Q_m(Z)$ and $e=T^m Z$. Write $L=n+\gamma J$.
On hits of a fixed positive target $y$ put
$$
   D=\left(\frac{\tau_y(X)-m-L/\mu}{\sqrt L},
            \frac{Q_{\tau_y(X)}(X)-J-L/(2\mu)}{\sqrt L}\right).
$$
For every fixed bounded Lipschitz function $f$ on $\mathbb R^2$
and $W\sim\mathcal N(0,1/(4\mu))$,
$$
 \boxed{\quad
 \mathbb E\left|
    \mathbb E[1_{\{\tau_y(X)<\infty\}} f(D)\mid\mathcal R]
      -p_y\,\mathbb E f(\gamma W/\mu,W/\mu)\right|
        \longrightarrow0 .
       \quad}                                                      \tag{2}
$$
The product is defined to be zero on misses. In particular,
the limiting visit probability still holds against any test of
the retained pair, including tests changing with $n,M$. The
time and grade centerings themselves still depend on that pair.
The order of limits does not assert uniformity for arbitrarily
fast growth of $M$ with $n$.

## 2. From (2) to the finite test

By parity alignment,
$$
 T^m X=3^J Z+e,\qquad Q_m(X)=J.                                 \tag{3}
$$
No earlier state of $X$ through date $m$ can equal $y$ for
large $n$, since $T^s X\ge X/2^s$.

If $Z$ reaches one, it does so by $O(n)$ outside vanishing
probability by Renewal §3. Thereafter it alternates on $1,2$,
so $J/m$ tends to $1/2$ on these successes. If it fails then
each odd departure has input at least three. Consequently
$$
   1\le T^m Z\le (10/3)^J 2^{-m} Z,\qquad
   \frac{J}{m}\ge\frac{1-(n+1)/m}{\log(10/3)} .
$$
For all starts $J/m\le1$. On hits, (2) gives tight fluctuations
at scale $\sqrt L=o(m)$ in the unconditional exceptional-mass
sense, by bounded Lipschitz tail cutoffs. Now
$$
 \frac1\mu<5<
       1+\frac{\gamma}{\mu\log(10/3)}<1+\frac{\gamma}{\mu}<9.
$$
Thus the early and late windows on hits distinguish success
and failure of $Z$ up to vanishing probability. Success of $Z$
is itself determined by $\mathcal R$ since $T^s Z\ge Z/2^s$
through $H$. It has probability tending to $p$ by ordinary
density. Use (2) with $f=1,y=1$ to get (1).
Visits to $5$ give $p>0$. Any failure gives a failing unit
after an odd departure, since such departures occur at least
once and their outputs are units. This unit is at least three,
and its visit density is positive by Renewal §7. Hence any
failure gives $p<1$.

## 3. Coarse intervals and the remaining grades

Fix small $\delta>0$ and partition the octave into consecutive
cells of $2^{\lfloor\delta n\rfloor}$ integers. There is one
representative value of $\mathcal R$ per cell agreeing with
the actual value except on total probability
$$
                              O(\sqrt\delta)+o(1).               \tag{4}
$$

Indeed sample two points independently in a random cell.
At each fixed signed displacement shorter than the cell
length in absolute value, ignore the same-cell condition in
the sum over the first point. The first point over the whole
octave has uniform low $H$ bits. Apply the first line of Ties
(1) with zero grade gap. Agreement in grade and state by
$H$ is a low-bit test, since with equal grades the coefficients
of the unread common tail agree. The probability of disagreement
for the given displacement over the full octave is
$O((1+\sqrt{\delta n})/\sqrt n)$. Summing over displacements
with divisor the cell length costs at most a factor two.
The modal value in a cell has error probability at most its
two-sample disagreement, giving (4). We choose an actual
representative in that cell.

We need one more property for a finite grouping of these
cells. Given $\epsilon>0$, [Renewal §§3–3.1][renew] give a
finite set $F$ and $C$ such that except with upper limiting
probability $\epsilon$, the first visit of $Z$ to $F$, at
$v$, has time and grade $t,q$ satisfying
$$
             |t-n/\mu|+|q-n/(2\mu)|\le C\sqrt n .
$$
Indeed use the finite-set arrival and first-visit bounds
for the resulting finite menu. No such visit occurs before
$H$. This good event and its $v,t,q$ are determined by the
retained pair. On the good cells, meaning those whose chosen
representatives have this property, use the representative
$J,e$ throughout their cell. With $s_*=\lfloor n/\mu\rfloor$,
put
$$
         j_v=\lfloor s_*/2\rfloor+Q_{m-s_*}(v),\qquad
                     |J-j_v|\le C'\sqrt n .                     \tag{5}
$$
This follows from $J=q+Q_{m-t}(v)$ and the unit bound on
one-step count changes. Crucially $F,C,C'$ are independent
of $M$ and (5) requires no speed limit on $v$.

For any representative we have $e\le 2\cdot3^J$ for large $n$,
by the affine formula with correction at most $3^J$.
Also $J\ge(m-n-1)/2$ since $1\le T^m Z\le 2^{2J-m}Z$.
Thus $L$ is comparable to $m$ with absolute constants.

To prove (2), it suffices by duality to multiply the difference
inside the absolute value by any $\mathcal R$-measurable weight
in $[-1,1]$ and show the resulting expectation tends to zero,
uniformly in that weight. Work only in good cells and replace
the weight and $J,e$ by those of the cell representative.
Use as the post-$m$ start
$$
                              U=3^J Z+e
$$
with the actual variable $Z$ in the cell. By (3)–(4) these
changes cost $O_f(\epsilon+\sqrt\delta)+o(1)$ overall.
In particular no independence after conditioning on an
actual retained pair is presumed.

## 4. Conditional crossing on the cells

Put
$$
     B=\lfloor(1-\delta/2)n\rfloor,\qquad
     S_J=\frac{n+\gamma J-B}{\mu}.
$$
Use the predictor $3^{J+Q_s(U)}2^{-s}Z$ and cross strictly
below $2^{B+1}$. Write $s$ for the first crossing, $h=Q_s(U)$,
$k=J+h$, and $v_Z=\log(Z/2^n)$. The exact formulas are
$$
 s=\lfloor n+v_Z+\gamma k-B-1\rfloor+1,\qquad
 Y=2^{B+\{v_Z+\gamma k\}} .                                     \tag{6}
$$
The predicted magnitude at crossing is $Y$. The positive
linear term of the true state precludes earlier small states.
The effect of the shift $e$ at crossing is $O(2^{B-n})$ since
$e/3^J$ is bounded. The remaining correction is polynomial in
$n$ at arbitrarily small limiting error cost for fixed $M,\delta$.

Here are the details justifying the crossing comparison with
a different fixed shift and slope in each cell. We apply the
local one-arm form of [Separated §§2–3][sep] on the entire
cell. Its margin (3), on the scale $n$, at horizon $S_J/n$
is
$$
          \delta+\gamma J/n-\mu S_J/n
                                 =\delta/2+o(1).
$$
Thus the path theorem and polynomial residual estimate apply
even to a slightly longer horizon, uniformly at fixed $M,\delta$
by subsequences of the scaled $J$ and the other parameters.
Tightness locates the crossing at $S_J+O_{\Pr}(\sqrt n)$.
Substitution in (6) as in [Routes §3](Routes.md) gives the
Gaussian comparison for $k$ with mean and variance
$$
         c(J)=J+S_J/2,\qquad
         V(J)=\frac{n+\gamma J-B}{4\mu^3}.                      \tag{7}
$$
This means weak convergence after centering and scaling by
$\sqrt n$ on convergent parameter subsequences.

Partition each cell further into subcells of
$2^{\lfloor n-B-n^{2/3}\rfloor}$ integers. The same comparison
holds in mean conditional distance over these subcells.
Indeed their margin at $S_J/n$ is $o(1)$, so through any
fixed slightly earlier scaled horizon there is strict slack.
Freeze paths there. The mean conditional cost of the rest, in
bounded-Lipschitz distance for the centered paths, tends to
zero as that earlier horizon approaches $S_J/n$, by tightness
on the **whole corresponding cell** (see [Reference §6][ref]).
The crossing substitution error is already negligible in
probability on that cell and therefore in mean after truncation.
Thus probabilities of any fixed finite set of intervals at
$\sqrt n$ scale can be replaced in mean over subcells, with
moving endpoints by subsequences and continuity of the limit.
All these assertions are uniform over the good cells, with
$n\to\infty$ first.

For each $v\in F$, use a **common** comparison profile in
every good cell of that group, namely
$$
             k=\left\lfloor c(j_v)+\sqrt{V(j_v)}\,G\right\rfloor,
             \qquad G\sim\mathcal N(0,1)                        \tag{8}
$$
independent of the sample. By (5), (7), the shift of mean is
$O_{C'}(\sqrt n)$ and the relative change of variance is
$O_{C'}(\sqrt n/m)$. The two Gaussian laws thus have total
variation distance $O_{C'}(M^{-1/2})+o(1)$, by translation
and dilation of a normal density. This bound is incurred
once per sample over a partition into bins. We are replacing
**bin probabilities** and do not claim a local limit at
individual integers.

## 5. Rounding, visits and fluctuations

For each $v$, truncate (8) at a fixed large number of standard
deviations, then use integer $k$ bins of width at most
$\xi\sqrt n+1$. Their number is bounded for fixed $M,\xi$
and truncation. For each bin separately apply the simultaneous
merger of [Single §3][single] on the **entire original octave**
with the subcells of §4. Include every integer magnitude within
the chosen polynomial error of $Y$ and all rounded representatives
$\lfloor Y\rfloor$. As in [Routes §3](Routes.md), take the
anchor
$$
                     \lfloor3^{k_0}2^{-s_0}Z\rfloor
$$
at the smallest padded $k_0$ in the bin and the largest $s_0$
from (6) over the bin and octave. Its unrounded span is
$2^{B-O(\xi\sqrt n+1)}$ up to constants, and its variation
on a subcell is $O(2^{-n^{2/3}})$. Neither the anchor nor the
list of candidates now depends on the selected $J,e$.

Thus for each bin, outside bad subcells of total probability
$O(\xi)+o(1)$, all candidates agree on the visit and, on hits,
on the first-visit clock and grade including their respective
prefixes $m+s,k$. The common clock $m+s_0$ is obtained by
taking $s_0-s$ further steps on each candidate, followed by
the simultaneous join in $\lfloor B/3\rfloor$ more steps.
There is no intervening target hit by the halving bound. The
bad-subcell estimate is unconditional, including all subcells
of the octave regardless of which groups selected the bin.
Weight the estimate by each bin's probability in (8) using
the mean comparison of §4. The total bad cost is
$O(|F|\xi)+o(1)$ besides the already counted errors.
For good subcells the weight in the duality argument and the
centerings $J,L$ are fixed throughout the subcell. Thus the
visit and the centered test can now be evaluated with (8),
(6) and the ordinary continuation from $\lfloor Y\rfloor$.
The limiting error costs for tails and polynomial residuals
may be made arbitrarily small for each fixed $M,\delta,F$
before sending $\xi$ to zero.

For each single drawn $k$, under the **whole-octave** sample
of $Z$, $\lfloor Y\rfloor$ has bounded density relative to
the uniform $B$-octave. Use [Renewal §3.1][renew] on it.
The errors on visits in replacing remaining time and grade
by $B/\mu,B/(2\mu)$ are $O_{\Pr}(\sqrt B)$ uniformly in
$k$. This upper estimate survives restriction to any subcollection
of cells at the cost of summing over the finitely many $v$,
since (8) is common to each group. Hence these errors vanish
at scale $\sqrt L$ in the successive limits. From (6)–(8),
on hits the test argument $D$ can now be replaced by
$$
                    \left(\frac{\gamma}{2\mu^{3/2}}G,
                              \frac{1}{2\mu^{3/2}}G\right).
$$

Indeed the grade deviation before division by $\sqrt L$ is
$k-c(J)+O_{\Pr}(\sqrt B)$, the clock deviation is
$\gamma(k-c(J))+O_{\Pr}(\sqrt B+1)$, and
$V(j_v)/L\to1/(4\mu^3)$ while
$|c(j_v)-c(J)|/\sqrt L\to0$.

It remains to average the mark against the resulting fixed
bounded function of $G$. Truncate $G$ then approximate its
density times the test by interval steps in $L^1$. At each
step the mark from $\lfloor Y\rfloor$ is averaged over a
$k$ interval of length comparable to $\sqrt m$, up to
vanishing rounding error. By [Single (3)][single] these
averages tend to $p_y$ in circle $L^2$ in the successive
limits. Indeed $B/m\to0$ and the comparison length relative
to $\sqrt m$ is bounded below for each step. Equivalently
use the underlying bound on spectral energy for
$\|\ell\gamma\|\le1/(A\sqrt B)$ and the multiplier estimate
$O(A\sqrt{B/m})$ outside. The integer $Z$ sample has bounded
real phase density after interpolation, and the cost for the
integer version is $O(2^{B-n})$ by the jump count. The
resulting $L^1$ estimate on the whole octave permits **any**
bounded cell weights and restrictions to the $v$ groups by
the triangle inequality. This is where using the same centers
within each group is important.

Finally take $M\to\infty$ after $n\to\infty$ with the indicated
truncations and refinements, and then send $\epsilon,\delta$
to zero in (4) and the finite-set replacement. This proves
(2).

[sep]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SEPARATED.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/SINGLE.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
[ties]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
