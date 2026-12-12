# Correlating an affine pair on an individual progression

**Proposed written theorem.** Fix a bounded complex label f on the
positive integers, invariant under the shortcut
$T(2x)=x,\ T(2x+1)=3x+2$ outside a fixed finite set. Assume that f
and $|f|^2$ have ordinary means p and q. Write $V_f=q-|p|^2$,
$\gamma=\log_2 3$ and $\mu=1-\gamma/2$. We use binary logs except
in source references.

Let $M\to\infty$ be integral and $L=\log_2 M$. Let a be an odd
positive integer at most $M^C$ with part outside a fixed finite
set of primes containing 2 and 3 at most $M^{o(1)}$.
Choose **any one** residue $0\le b<a$. Take
$$
      X=av+b,\qquad Y=3^d X+e,
             \quad v\text{ uniform on }[M,2M)\cap\mathbb Z ,
$$
with $0\le d\le C\sqrt L$ integral and $|e|\le3^d 2^{o(L)}$
integral. Then
$$
 \boxed{\quad
  \mathbb E (f(X)-p)\overline{(f(Y)-p)}
     =V_f\,\operatorname{erfc}
         \left(d\sqrt{\frac{\mu}{\log_2(aM)}}\right)+o(1).
       \quad}                                                     \tag{1}
$$
In particular $\mathbb E|f(X)-f(Y)|^2$ equals twice the variance
times the complementary erf, up to $o(1)$. Both means of $|f|^2$
tend to q by the single-row theorem below, moving at most
$2^{o(L)}$ endpoints to put the second offset in its usual range.

Here the nonvanishing spacing exponent matters. After exposing
a long prefix on an event of small probability, the two remaining
arms can have very large individual spacings. Two marginal
equidistribution results alone do not give their label correlation.

## Inputs

The main inputs are [FLOW](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md)
and its [PAIR](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md)
argument, [WALSH §1](WALSH.md), and their named inputs.
The pair in PAIR consists of the grade and terminal integer of
**one** trajectory. Here we compare two such pairs jointly, one
for each initial grade. We spell out why the limit laws needed in
the argument agree between populations. In particular we do not
apply an independent-increments conclusion to the two arms as
if they had independent starting bits.

## 1. A common grade limit

Pass to a sequence with $(\log_2 a)/L\to A$ and $d/\sqrt L\to D$.
Use $Q_j$ for the number of odd departures up to but excluding j.
The two grades at time j are $Q_j(X)$ and $d+Q_j(Y)$.
Consider also a translated population for X of cofactor length
$2^{(c+o(1))L}$ with spacing $a'$ as above and
$\log_2 a'=(B+o(1))L$, where $c>0$ and $B\ge0$ are fixed.
Use the same formula for Y. Require positive starts on this
population. On any fixed set of positive times
$$
                0<t\le t_*<(B+c)/\mu,\qquad j=\lfloor t L\rfloor ,
$$
center the grades by $j/2$ and divide by $\sqrt L$.
Their joint limiting law is the same across all such populations
observed at the same times and the same D. This includes full
integer intervals. Here and in the rest of the proof we can
compare along a common further subsequence. That weaker formulation
would suffice.

For clarity, the following details explain the use of the independent
maps in FLOW §§1–4. Its normalization by natural logs is changed by
a constant factor in time and its square root in space. After
the rescaling here each short transition of duration h has centered
variance $h/4$. For positive left endpoint s the prospective grade
maps use
$$
  g=\lfloor \lfloor sL\rfloor/2+z\sqrt L\rfloor,\qquad
                  \lfloor 3^g2^{-\lfloor sL\rfloor}X\rfloor .
$$
Use a rational mesh of z values, and short time intervals inside
$(0,t_*]$, as in FLOW. For any one such interval choose the minimum
of the finitely many tested grades as baseline. Its integer grid
through the required binary depth and its fractional part through
the grade spread in trits are jointly uniform up to $o(1)$ in total
variation by FLOW (3). For that single interval this determines,
up to $o(1)$, **the same law** of the finite list of map evaluations
for all the populations. The integer indices and number of steps
use the common L. Take a common upper bound on the short lengths
allowed by FLOW in the finitely many populations being compared.
On a common subsequence the corresponding limit maps in each
population are nondecreasing, are independent on disjoint interiors
by FLOW §1, compose through subdivisions, and are almost surely
continuous at each deterministic input. Thus their finite evaluation
laws agree, including after composition. This only uses existence
on subsequences of common limits of the finite lists. Alternatively,
the coalescing input of [WALSH §2](WALSH.md) identifies the maps.

Both actual trajectories enter these **same** maps. At any fixed
positive s the offset in the second arm contributes
$3^{Q_j(Y)}2^{-j}e=o_{\Pr}(1)$ since the centered grade is tight
and $|e|=2^{o(L)}$. The additive part of each trajectory is bounded
by a polynomial in L with probability tending to one by FLOW (6)
and its partition argument, applied marginally. The second spacing
$a'3^d$ meets the same hypotheses. Consequently at the positive
cuts both trajectories are among the arms of FLOW (5) up to the
polynomial offset, on a bounded normalized grade window.

One can delete the initial interval $[0,\delta]$ to check the
joint assertion without making any assumption on joint initial
bits. At time $\delta$ the two grades have normalized distances
at most $\epsilon$ from $0,D$ except with upper probability
$O(\delta/\epsilon^2)$, by their one-arm limits (or fair initial
bits for sufficiently small $\delta$). Use rational brackets
at distances between $2\epsilon$ and $3\epsilon$ on either side
of each starting value. By the order estimate FLOW (7) on the
first short piece after $\delta$, the actual outputs are between
the bracket outputs up to $o_{\Pr}(1)$. Continue the bracket paths
through the partition. At a subsequent cut, one may bracket the
lower and upper limiting values again from outside by rationals
and let those rational margins decrease to zero. This is valid
since the next independent map is continuous at both limiting
values almost surely. At each observation the expected width
between the limiting outputs is at most $6\epsilon$, since the
maps preserve order and have conditional mean equal to their
input. These bounds are independent of the population.
Apply this comparison to bounded Lipschitz tests and send
$\delta\downarrow0$, then $\epsilon\downarrow0$. This proves
the common-law comparison. In particular, on the same subsequence,
any selected sequence of finer translated cells with the specified
exponents has the same limiting law. This is the uniformity used
below. The marginal laws are continuous at all positive times.

## 2. Removing the spacing

Compare our population to X uniform over **all** integers in
$[aM,2aM)$ with Y given by the same formula. Use a cut at
$$
         t=(A+1/2)/\mu,\qquad j=\lfloor t L\rfloor.
$$
Work on a fixed bounded normalized grade range tiled by rectangles
of side $\epsilon$ in the two grades, for $0<\epsilon<1$.
For one rectangle let $k_1,k_2$ be the minimum integral effective
grades in the two bins, and $k=\max(k_1,k_2)$. Use the cells
$$
    w=\lfloor3^k2^{-j} X\rfloor,\qquad
    w_i=\lfloor w/3^{k-k_i}\rfloor=\lfloor3^{k_i}2^{-j}X\rfloor .
$$
Both $w_i$ are determined by the **finer** cell w. The coarser
cell alone could leave an error exponential in $\sqrt L$.
On either population w has, up to $o(1)$ in total variation,
the uniform integer law on $[Y_0,2Y_0)$ with
$Y_0=3^k2^{-j}aM=2^{L/2+o(L)}$. Indeed each full cell has
$2^{L/2+o(L)}$ progression points, or $2^{(A+1/2)L+o(L)}$
ordinary integers, with rounding cost at most one. The same
uniform approximation holds marginally for each $w_i$ on its
own corresponding interval.

Given the grade rectangle R and any bounded test $|H|\le1$ of w,
$$
            \mathbb E[1_R H(w)]=p_R\mathbb E_{\rm unif}H+o(1),     \tag{2}
$$
where $p_R$ is the common limiting rectangle probability on
the subsequence. To see it, first observe both grades at
$t-\sigma$ for a small fixed $\sigma>0$, centered at that date,
while retaining the **same** w. Inside any full cell the sum of
the two log exponents $B+c$ of §1 is $A+1/2$ for either population.
Thus the backed-off date is strictly before its threshold.
Apply §1 on the cell and the corresponding whole population,
uniformly as there. This gives (2) for the earlier test. On the
whole populations, the change of each centered normalized grade
has limiting law $N(0,\sigma/4)$ by FLOW. Trimming arbitrarily
small margins at the four boundaries restores (2) at t by
continuity as $\sigma\downarrow0$.

On R, except on events of probability $o(1)$, each true endpoint
belongs to the corresponding family
$$
             3^u w_i+z,\qquad
       0\le u\le\epsilon\sqrt L+1,\qquad
       |z|\le 3^{\epsilon\sqrt L+1}+L^K
$$
for some fixed K. This follows from the residual bounds in §1.
The labels at the cut equal the starting labels with probability
tending to one. Indeed the projected original heights at the
cuts of a sufficiently fine fixed partition through t are at
least $2^{L/2-o_{\Pr}(L)}$, and the halving bound between cuts
keeps both paths above the fixed exceptions.

For either i, outside $O(\epsilon)+o(1)$ of the cells under the
uniform w law, **all** labels in its family agree with $f(w_i)$.
Use [the mixed family estimate, (1)](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
with center zero, exponent $1/2$ and $\lfloor L/5\rfloor$ steps.
Both the grade span and log of the initial total weight are
$O(\epsilon\sqrt L+\log L)$, uniformly in the chosen bins.
The failure indicator is read through this many binary digits
of $w_i$, with negligible end cost, and the values stay high.
Apply (2) first to the union of these two failure indicators and
then to the test of the two replacement labels. For **any**
bounded test of the two labels, the conditional contribution
including the rectangle indicator is therefore the same in
the two populations up to $O(\epsilon)p_R+o(1)$, for test bound
one. Sum on the bounded range, let $\epsilon\downarrow0$ and
enlarge the range. This removes the spacing.

## 3. The full interval

The offset e may now be deleted at cost $o(1)$ in the probability
of distinct labels between $3^dX$ and $3^dX+e$. These two starts
have the same grade, so the mixed family estimate costs
$O(\sqrt{1+\log(2+|e|)}/\sqrt L)$ over $\lfloor L/5\rfloor$ steps.
The argument is unchanged if the continuous octave parametrization
$\lfloor aM y\rfloor,\lfloor3^d aM y\rfloor$, $1\le y<2$,
is used instead. Conditional on the fractional part of $aM y$,
the added displacement is a fixed integer below $3^d$, and X
is still uniform. The use of each fixed displacement here does
not require a simultaneous estimate over their entire range.

Now take the projection in [WALSH (3)](WALSH.md) with input
height $N=\log_2(aM)$, both log scaling ratios tending to one
except for the projection depth $\lfloor rN\rfloor$ with $r<1$,
and $d/\sqrt N\to z$. More explicitly the height parameter L
there equals one. Let $r\uparrow1$. The discarded squared norm
at each end tends to zero by the arcsine law in WALSH §1 and
the equivalence with ordinary bin projection there. Cauchy
therefore gives the unprojected covariance
$$
 V_f\int_0^1\frac{\exp(-\mu z^2/u)}{\pi\sqrt{u(1-u)}}\,du
                 = V_f\,\operatorname{erfc}(z\sqrt\mu).
$$
For the identity, substitute $u=1/(1+v^2)$ and differentiate
in $z\sqrt\mu>0$, using the Gaussian integral. At zero both
sides are one after division by the variance (or use the
integral alone when it vanishes). This proves (1).

The use of FLOW and the angular theorem is qualitative and
source-dependent. No uniform error rate is claimed when the
leading answer tends to zero. [The microscopic comparison](POTENTIAL.md)
treats that issue by first isolating surviving prefixes.
