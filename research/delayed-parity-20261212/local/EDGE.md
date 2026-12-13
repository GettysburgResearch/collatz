# Squared Fourier mass at the critical width

**PROPOSED written theorem.** At the end of the arcsine
spectrum, the squared mass inside a low-frequency band is
of order $n^{-1/4}$. Its profile is a square-root integral
against a squared normal density. We also resolve the individual
grades in sum norm and bound the **sum of absolute values** of
the off-diagonal signed correlations over all grade pairs
for a smoothed band.

Use the shortcut $T(2u)=u,\ T(2u+1)=3u+2$ on binary Haar
integers, with $Q_n$ counting odd inputs through n steps.
All Fourier coefficients on finite cyclic groups use uniform
probability and exponential $e(-hx/N)$ for group order N,
$e(v)=\exp(2\pi i v)$. For the binary Haar group, frequencies
$\theta$ are dyadic rationals modulo one, and the character
uses a residue at the indicated precision. Write
$$
  \nu=\log 2-\tfrac12\log 3,\quad \gamma=\frac{\log3}{\nu},\quad
  \pi_n(q)=2^{-n}\binom nq,\qquad
  R=2^n3^{-n/2-w\sqrt n}
$$
for any fixed real w. Write $\|\theta\|$ for circle distance to
zero. For arbitrary complex functions $g_q$ on the binary integers
of squared Haar norm $\beta_q\le1$, put
$$
 F_q(x)=1_{Q_n(x)=q}g_q(T^n x),\qquad
 A_n(q,w)=\frac2{\sqrt\pi}\pi_n(q)^2
              \sqrt{\gamma(n/2+w\sqrt n-q)_+}.
$$
All test functions may vary with n. Then
$$
 \boxed{\displaystyle
  \sum_q\left|\sum_{\|\theta\|\le1/R}|\widehat F_q(\theta)|^2
                 -\beta_q A_n(q,w)\right|=o(n^{-1/4}).}          \tag{1}
$$
For the terminal sign take any $|b_q|\le1$ and put
$F(x)=b_{Q_n(x)}(-1)^{T^n x}$. We have
$$
 \boxed{\displaystyle
      \sum_{\|\theta\|\le1/R}|\widehat F(\theta)|^2
             =\sum_q |b_q|^2 A_n(q,w)+o(n^{-1/4}).}              \tag{2}
$$
Both errors are uniform over the functions in the statements.
In particular with all $b_q=1$ and $P_n(h)$ of
[TERMINAL](../trace/TERMINAL.md),
$$
 \boxed{\displaystyle
 n^{1/4}\sum_{|h|\le 3^{n/2+w\sqrt n}} |P_n(h)|^2
   \ \longrightarrow\
       \frac{4\sqrt\gamma}{\pi^{3/2}}
               \int_{-\infty}^w e^{-4u^2}\sqrt{w-u}\,du.}        \tag{3}
$$
The change by a factor two from (2) with
$\theta=h/2^{n+1}$ does not affect the limit. In physical
terms, the same right side gives the normalized mean square
of the terminal sign averaged over a randomly translated
interval of length $\lfloor R\rfloor$. This does not give the
upper bound for the specific interval in [UNWEIGHTED](UNWEIGHTED.md).

**Inputs.** We follow the two-shift method of
[PR 232, TERMINAL_ARCSINE](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TERMINAL_ARCSINE.md)
and
[TERMINAL_PROJECTIONS](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TERMINAL_PROJECTIONS.md).
We need a relative approximation in the end region. We use
[TAO](../harmonic/TAO.md) via
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7),
the pair law and tie estimate of [FUSION (6)](../probe/FUSION.md)
with its named inputs, and for (2)
[SEPARATION](../trace/SEPARATION.md) via the classical
Subspace Theorem as in [PROFILE_ENERGY §2](../trace/PROFILE_ENERGY.md).

## 1. The count law from one side

Take an interval of length $M=\lfloor R\rfloor$ translated
by a binary Haar integer X. Thus our two starts are
$$
                x_1=X+i_1,\qquad x_2=X+i_2
$$
with $i_1,i_2$ uniform independent on $0,\ldots,M-1$,
independent of X. For $0\le s\le n$ and any grade r, suppose
$$
                     \log(M3^r2^{-s})\ge n^\epsilon               \tag{4}
$$
for a fixed $\epsilon>0$. Write $p_{s,r}(X)$ for the probability
of $Q_s(x_1)=r$ conditional on X. Then for all A,
$$
          \mathbb E_X|p_{s,r}(X)-\pi_s(r)|\ll_{A,\epsilon}n^{-A}.
                                                                    \tag{5}
$$
Crucially, the width in (4) uses the **prescribed grade**
rather than the central grade.

Here are the details. On any deterministic translate use the
fair interval evolution from PROFILE_ENERGY §1, stopping as soon
as the log width drops below $n^\epsilon/2$. The width after l
steps with grade v is $M3^v2^{-l}$. Each step replaces the
uniform law on an integer interval by a fair choice of uniform
laws on the two real affine images with integer rounding.
The odd image first has one trit prescribed. For any test of
the remaining grade the cost of dropping it is smaller than
every inverse power of n while the width is as stated.
Use TAO (1) when the remaining time is at least one quarter
of the binary log of the image length, and otherwise use the
power-of-two period of the grade and its coprimality to three.
Rounding costs $O(1/\text{width})$. A current binary translate
can be represented by an ordinary integer matching the needed
digits, or one may take a sufficiently large positive
representative at the outset.

For clarity, at a stopped node the exact remaining probability
is nonnegative, so replace it by zero for a **lower** bound.
At every continuing node the exact remaining probability is
the fair average at the two children up to the indicated
absolute error. Induction bounds $p_{s,r}(X)$ below by the
fair probability of grade r and no stop, up to arbitrary
inverse powers of n. No trit comparison with a first-crossing
mark is required. Under the fair law a stopped path reaching
the width in (4) needs some suffix with log increment at
least $n^\epsilon/2$. The log increments have negative mean,
so summing exponential moment bounds over suffix lengths
costs $O(e^{-c n^\epsilon})$. This proves the uniform one-sided
bound. The average of $p_{s,r}$ over X is **exactly**
$\pi_s(r)$ by the parity bijection, proving (5).

Consequently any two such specified grades on the arms at
time s have joint probability
$\pi_s(r_1)\pi_s(r_2)+O_{A,\epsilon}(n^{-A})$. Use their
conditional independence given X and (5).

## 2. Distant grades do not correlate

Write $f_q=1_{Q_n=q}(-1)^{T^n x}$. We need the following
bound for **each deterministic integer shift** $b$ and any
fixed $0<\epsilon<1/2$:
$$
  \sum_{|q-q'|\ge n^\epsilon}
         |\mathbb E_X f_q(X)f_{q'}(X+b)|\ll_{A,\epsilon} n^{-A}.
                                                                    \tag{6}
$$
We include it to separate this use of translation from the
interval average. It is the last-block argument of
PROFILE_ENERGY §2. Discard grades farther than
$\sqrt n\log n$ from the center at negligible cost by the
binomial tails of each arm. Fix a remaining pair with
$D_0=q'-q\ge n^\epsilon$, reversing the arms as necessary.
Put $m=\lfloor D_0/20\rfloor$ and expose $i=n-m$ digits of X.
If the required grades are possible, the prefix grades
$u,v$ have difference $D=v-u\in[D_0-m,D_0+m]$.
At this point
$$
          Y=T^i X,\qquad T^i(X+b)=3^D Y+c
$$
where Y is fresh binary Haar and c is an integer fixed by
the prefix. This follows from the affine formulas, since the
dyadic rational c is integral at two.

Use the affine intercepts $B_i(z)=T^i z-3^{Q_i(z)}2^{-i}z$
defined by the prefix on each arm. They are nonnegative real
dyadic rationals with uniformly bounded square-root moment,
by the fair affine recursion and
$(1+\sqrt3)/(2\sqrt2)<1$. Restrict both to $[0,n^K]$ at
cost $O(n^{-K/2})$. On fixed prefix grades and these
restrictions the subprobability of each c modulo $2^{m+1}$
is $\ll n^{2K}2^{-m}$. Indeed
$$
       c/3^D=3^u2^{-i}b+3^{-D} B_i(X+b)-B_i(X).
$$
Hence $B_i(X)$ is within $n^K3^{-D}$ of a specified translate
of a lattice of step $2^{m+1}3^{-D}$. At most
$O(1+n^K3^D2^{-m})$ such intervals meet $[0,n^K]$.
The intercepts at fixed grade are spaced by at least
$2^{-i}$ and each prefix has probability $2^{-i}$.
For the spacing, equality of intercepts gives equality
of the input modulo $2^i$ by the affine identity. Since
$2^{m+1}\le3^D\le2^i$ for large n, we get the asserted
subprobability bound.

Apply SEPARATION (2) on the last m digits. The average over
c of the absolute signed correlation at the required two
remaining grades is smaller than any power of $1/m$ by
Cauchy–Schwarz, uniformly with $D/m$ in this compact range.
Take K large, then the power large enough to cover the
subprobability bound and the polynomial number of choices of
initial and final grades, using $m\gg n^\epsilon$. This proves (6).

## 3. Splitting according to the low grade

For the translated average define
$$
    V_q=\mathbb E[F_q(x_1)\overline{F_q(x_2)}],\qquad
    C_{q,q'}=\mathbb E[f_q(x_1)f_{q'}(x_2)].
$$
We prove
$$
       \sum_q |V_q-\beta_q A_n(q,w)|
                   +\sum_{q\ne q'}|C_{q,q'}|=o(n^{-1/4}).        \tag{7}
$$
Here $V_q$ is nonnegative by conditioning on X. Conditional
on the shifts and the first n digits of X, the event of
any pair of grades is fixed. Each terminal state is
individually binary Haar by the common fresh tail and
odd multipliers. On equal grades q the conditional product
has absolute mean at most $\beta_q$ by Cauchy–Schwarz,
and equals $\beta_q$ at fusion, meaning the two states
also agree. That agreement on equal grades is already
decided by the shifts and prefix. These facts justify
all probability bounds for $V_q$, including for unbounded
$L^2$ tests. For $C_{q,q'}$ use the absolute bound one.

By (6) keep only $|q-q'|\le n^{1/16}$ in the second sum,
averaging that bound over the shifts. We use q for the
first arm's grade, with no ordering of the pair.
Keep $|q-n/2|\le\sqrt n\log n$ in both sums, by the
marginal binomial law. The omitted terms of the proposed
main term have negligible sum by the same tail bound.
Set
$$
                 H=n/2+w\sqrt n,\qquad
                 G=\lceil n^{1/4}(\log n)^2\rceil .
$$
The range $q\ge H+n^{3/8}$ contributes $o(n^{-1/4})$.
Indeed both final grades satisfy (4) at $s=n$, so their
joint probability is $O(1/n)$ by §1. The number of pairs
is $O(\sqrt n\log n\cdot n^{1/16})$.

Partition the remaining q into consecutive intervals I
of at most $\lceil n^{3/8}\rceil$ integers, using
$O(n^{1/8}\log n)$ intervals. For each let $q_0=\min I$ and
$$
        l=\lceil\gamma(H-q_0)_+ + n^{7/16}\rceil,\qquad s=n-l .
$$
Thus $n^{7/16}\le l\ll\sqrt n\log n$. We expose the two
shifts and the first s digits of X. Write $r_i=Q_s(x_i)$.
On either arm the last l bits have fair marginal law given
this information. For contributions to I retain only
$$
         \operatorname{dist}(r_i+l/2,I)\le 2G,\qquad
                          |r_1-r_2|\le 3G .                     \tag{8}
$$
Indeed except with probability smaller than every inverse
power of n the last l counts are within G of $l/2$ by
Hoeffding. This costs negligibly even after summing over
the intervals I. For any pair in (8),
$$
 \log(M3^{r_i}2^{-s})
       =(r_i+l/2-H)\log3+\nu l+o(1)\asymp n^{7/16}.
$$
The buffer dominates both the window width and G.
Hence the joint probabilities of these earlier counts
are $\pi_s(r_1)\pi_s(r_2)+O_A(n^{-A})$ by (5).
Their total at each interval I is $O((|I|+G)G/n)$,
so across all intervals it is $O(n^{-1/4}(\log n)^3)$.

Discard intervals with $H-q_0<n^{15/32}$. They have
total length $O(n^{15/32})$ and the last probability
bound summed over these intervals is $o(n^{-1/4})$.
Here and below the partition uses full lengths except
possibly one end interval. The same estimate applies
to their main terms by $\pi_n(q)\ll n^{-1/2}$ and
$\sqrt{(H-q)_+}\ll n^{15/64}$.

## 4. Fusion during the remaining dates

Orient the two arms at s by increasing prefix grade.
Their current states are binary Haar conditionally,
with the second equal to $3^D$ times the first plus
an integer c, where $D=|r_1-r_2|$. The shifts give
$$
       |c|/3^D\le M3^{\min(r_1,r_2)}2^{-s}
                            + B_s(x_1)+B_s(x_2).
$$
Restrict the last two terms to $[0,n^K]$ as in §2,
with K sufficiently large. These restrictions are
prefix-measurable. Thus $u=\log(2+|c|/3^D)\ll n^{7/16}$,
whereas $l\gg n^{15/32}$ on the retained intervals.
Also $D\le3G$ is polynomially bounded in l.

Use [FUSION §4](../probe/FUSION.md) at horizon l.
Its sum-norm error $O(l^{-\delta}+(u/l)^{1/3})$ is
$O(n^{-\delta'})$ for some $\delta'>0$. The reference
law away from the diagonal has independent fair next
bits, hence zero sign correlation at each pair of distinct
grades. On the diagonal with oriented initial grades
$0,D$ its mass at $(v,v)$ is
$$
    L_{l,D}(v)=\pi_l(v)
        -\sum_{b>v}[\pi_l(v)\pi_l(b-D)-\pi_l(b)\pi_l(v-D)] .
$$
This nonnegative expression includes $D=0$. The proof of
FUSION (6) also bounds, by $O(n^{-\delta'})$, the probability
of any tie by the horizon without fusion there. Thus for
the unrestricted $g_q$ in $V_q$, the approximation on
the diagonal uses this mass times $\beta_q$, by the
conditional calculation before (8). It includes an
already identical pair, when the formula is exact.

Specifically, given any prefix in (8), put $r=\min(r_1,r_2)$.
In sum norm over the final q, the diagonal contribution
to $V_q$ is
$$
                         \beta_q L_{l,D}(q-r)
$$
up to $O(n^{-\delta'})$. The off-diagonal contributions
to $C_{q,q'}$ have sum norm $O(n^{-\delta'})$.
Multiplying these errors by the total prefix probability
bound following (8) gives $o(n^{-1/4})$. The discarded
large intercepts can also be restored in the reference
law at negligible cost. We may now use the product of
binomial probabilities from §3 for each pair in (8),
with total error smaller than any fixed inverse power.

## 5. The diagonal kernel

For the mass at $(v,v)$ both marginal binomials bound it,
so
$$
       0\le L_{l,D}(v)\le\min(\pi_l(v),\pi_l(v-D)).
$$
The second bound also follows by expansion as
$\pi_l(v)\Pr(B\le v-D)+\pi_l(v-D)\Pr(B>v)$ for
$B\sim\operatorname{Bin}(l,1/2)$, together with the
binomial killing interpretation. More explicitly the
reflection formula gives the same diagonal mass on
completing the **second** marginal as on completing
the first. In that calculation the two terms are
$\pi_l(v-D)\Pr(B\ge v)+\pi_l(v)\Pr(B<v-D)$.
These agree because the endpoint products are equal.
Thus keeping $|v-l/2|,|v-D-l/2|\le G$ costs less than
any power of $1/n$ in total. Conversely these inequalities
already imply (8) for $q\in I$.

Uniformly in the retained range
$$
        \pi_s(r_1)\pi_s(r_2)=(1+o(1))\pi_n(q)^2 .
$$
Indeed $q-n/2=O(\sqrt n\log n)$ and
$r_i-s/2=q-n/2+O(G)$. Apply Stirling, with the change
in the quadratic exponent bounded by
$O(G\log n/\sqrt n+l(\log n)^2/n)=o(1)$.
Now sum first over r, equivalently over $v=q-r$, then
over D, using both orientations except at zero. The
restrictions on v can be dropped again by the binomial
tails. For $D>3G$ the sum is also negligible, by the
same tails and $0\le D\le l$ for any nonzero diagonal mass.
The multiplicity factor is exactly
$$
 \begin{split}
       \sum_{D\in\mathbb Z}\sum_v L_{l,|D|}(v)
            &=\mathbb E[2|B-B'|]+\Pr(B=B')\\
            &=(2/\sqrt\pi+o(1))\sqrt l ,
 \end{split}                                                       \tag{9}
$$
where $B'$ is an independent copy. Indeed the total mass
at gap $D\ge1$ is $1-\Pr(-D<B-B'\le D)$ by reflection.
For a nonzero absolute difference j the symmetrized sum
over all D counts $1+2(j-1)+1=2j$, and at zero it counts
one. The asymptotic uses the central limit theorem and
the second moment bound for uniform integrability.

Therefore the diagonal main term at q is
$(2/\sqrt\pi+o(1))\sqrt l\,\beta_q\pi_n(q)^2$.
Since $l\sim\gamma(H-q)$ uniformly on the retained intervals,
this gives (7). The total of the positive comparison terms
is $O(n^{-1/4})$ by Stirling and a Gaussian integral, so all
the uniform relative errors just used suffice. The same
calculation yields
$$
      n^{1/4}\sum_q A_n(q,w)\longrightarrow
         \frac{4\sqrt\gamma}{\pi^{3/2}}
               \int_{-\infty}^w e^{-4u^2}\sqrt{w-u}\,du .
$$
Use $u=(q-n/2)/\sqrt n$ and the local binomial estimate,
with Gaussian tails for the domination.

## 6. Sharp frequency cutoffs

Parseval identifies $V_q$ with the left energy in (1)
using weight
$$
      K_M(\theta)=\left|\frac1M\sum_{i=0}^{M-1}e(i\theta)\right|^2
$$
instead of the hard cutoff. For F in (2), multiplying
$C_{q,q'}$ by $b_q\overline b_{q'}$ and summing gives
the analogous identity. These statements apply to
$L^2$ functions by approximation. Hence (7) gives
the smoothed forms of (1) and (2).

For every fixed $\eta>0$, the weight with $w+\eta$
is $1+O(e^{-c_\eta\sqrt n})$ throughout $\|\theta\|\le1/R$.
The weight with $w-\eta$ is $O(e^{-c_\eta\sqrt n})$
outside that range. This follows from the geometric sum
and the rounding in M is harmless. The total Parseval
mass is at most one for (2), and at most one summed
over q for (1). The two smoothed bounds therefore sandwich
the sharp mass, with an exponentially small additive error.
For (1) bound each side of each grade error by the
corresponding smoothed absolute error and the difference
of the positive comparison terms. Those terms are
nondecreasing in w, and their summed difference after
multiplication by $n^{1/4}$ has limit tending to zero
with $\eta$ by the continuous integral in §5. The same
argument works for (2). This proves (1)–(3).
