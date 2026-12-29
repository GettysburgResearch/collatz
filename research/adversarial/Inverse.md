# An inverse theorem for moving slopes

**Explore · PROPOSED.** The setting is the ordinary positive
shortcut $T(2x)=x,\ T(2x+1)=3x+2$. We extend the arithmetic
argument of [Separation](../exclude-escape/Separation.md) to
slopes that may vary arbitrarily with sample size. If the
independent grade law fails, a whole power of the sample size
in accuracy is necessary even when the rational approximants
are restricted to **subpower height**. This is an intermediate
step in [Resonance](Resonance.md), where the allowed approximants
are narrowed to products of powers of two and three.

Use natural logs. Suppose $N\to\infty$ along any sequence,
$L=\log N$, and $\lambda_N$ lies in a fixed compact subinterval
of $(0,\infty)$. Let v be uniform over integers in $NI$ with
I a fixed bounded interval of positive length. Use arbitrary
translations $b_i$ depending on N and arbitrary bounded rounding
errors depending on v, with
$$
        x_1=v+b_1+O(1),\qquad x_2=\lambda_N v+b_2+O(1),
          \qquad x_i\asymp N.
$$
Let $\nu=\log 2-(\log 3)/2$, and use the conditional law
[Slopes (2)](../exclude-escape/Slopes.md) with its notation,
including its hypotheses on the cells.

**Claim.** That conditional law holds unless on a subsequence
there are positive rationals $p_N/q_N$ with
$$
       p_N+q_N=N^{o(1)},\qquad
       |\lambda_N-p_N/q_N|\le N^{-\delta}
                          \quad\text{for some fixed }\delta>0.   \tag{1}
$$
We assume all inputs of Slopes. We give the details of the
new arithmetic argument for its §3 edge graph. No argument
about independence of the whole pair of tapes is used.
This result is for the slope itself. In particular the rational
factor in Slopes may now be included in $\lambda_N$.

## 1. Scales supplied by continued fractions

Suppose (1) is impossible. Pass to any subsequence. For each N
list the numbers $\log Q/L$ for denominators Q of the continued
fraction convergents of $\lambda_N$, starting with 1 as a
denominator, and cap all these numbers at 1.
A terminal denominator for a rational counts as a convergent.
Take a further subsequence on which the sets converge in
Hausdorff distance on $[0,1]$, using compactness of the space
of nonempty closed subsets. The limit contains arbitrarily
small strictly positive points. Otherwise zero is isolated,
so all denominators below some fixed small power of N are
uniformly $N^{o(1)}$. Take the last such denominator. It
gives either the slope itself or an approximation with error
bounded by the reciprocal of the next denominator, yielding
(1).

For each fixed limit point $0<\theta<1$ there is thus a
reduced fraction $P/Q$ with
$$
         Q=N^{\theta+o(1)},\qquad
                     |\lambda_N-P/Q|\le Q^{-2}.
$$
In particular for integers p,q, not both zero, with
$|q|\le N^{\theta/2}$,
$$
                        |p+\lambda_N q|\ge 1/(2Q)                \tag{2}
$$
eventually, by clearing Q. We will use only finitely many
points at once, fixed **before** taking N large. There is
no requirement that their ratios be bounded.

## 2. One forced hit

Use [Spectral §§1–4](../exclude-escape/Spectral.md) and
[Separation §§1–4](../exclude-escape/Separation.md), retaining
their notation $s,T,w,D_i,e_i,K_i$. In particular the
spectral measure of a terminal threshold test has the lifted
probability bounds there. Suppose pairs satisfying Separation
(2)–(3), with $\lambda_N$ here replacing $\lambda$, can carry
a coupling of fixed positive mass dominated in each marginal
by its spectral measure. This means arbitrarily small meshes w
on which the edge witnesses exist along a further common
subsequence of N for each fixed mesh. These are the same
quantifiers as in Separation, with the preceding choice of
continued fraction limit fixed.

Choose the interior allowance $\epsilon$ as there.
Fix a large constant B with $\nu B/32>4$, also $B>100$.
Choose $0<r<1$ small and $J=\lceil r^{-1}\rceil$. Use
$$
 b_j=B\theta_j<\epsilon/4,\qquad b_{j+1}\le r^5 b_j,
                \qquad  a_j=rb_j
$$

with $\theta_j$ from §1. Spectral (4) applies with these
spacings since its variance proof uses only the upper ratio.
For all sufficiently small fixed w there is a common choice
$b=b_j,\ a=rb,\ \theta=\theta_j$ on mass $\gg\sqrt r$
with $K_1\cap[a,b]=\varnothing$. As in Separation impose
$|e_1-e_2|\le Cw^{1/4}$ and the cover bound (8) there on
$K_2$. These use no lower approximation bound, just the
compact slope range. Take w small enough for all following
requirements at the finitely many scales.

We need only one point of $K_2$ in
$$
                           [\xi b,b/16] ,                         \tag{3}
$$
with $\xi>0$ a sufficiently small absolute constant depending
on B. Suppose there is none. Take $r<\xi$ and truncate each
sum at relative time $\xi b$. All terms retained lie in
$[e-\xi b,e+2\xi b]$, $e=s+e_1$. Extract a common factor
$2^{-h}3^k$ as in Separation (4). Each integer coefficient
has magnitude at most $N^{3\xi b\log 2+o(1)}$, and neither
is zero by disjoint binary orders on each arm. Choose $\xi$
so $3\xi B\log 2<1/2$ and $2\xi B\log 2<1$. By (2) the
combined sum then has magnitude at least
$N^{-\nu e-2\theta-o(1)}$. All omitted terms are at most
$N^{-\nu(e+b/32)+o(1)}$ and $e+b<s+T$. This contradicts
Separation (3), proving the hit.

## 3. A finer comparison of supports

We sharpen the proximity radius in Separation (10) to
$$
              \operatorname{dist}(d,K'_2)\le b r^{.95}
                 \qquad(d\in K_2\cap[0,b/8]).                    \tag{4}
$$
It applies in **both** directions to every two retained edges.
We may discard another $o(\sqrt r)$ of mass first.


Write $H=b r^{.95}$. Partition $[0,b]$ into bins of length
$H/8$ up to a shortened last bin. In each such bin the
100th moment of the number of mesh-a boxes meeting $K_2$
is at most $C(H/a)^{50}$, restricted to the interior lift.
This is the proof of Spectral §4 with the first gap measured
from the left endpoint of the bin, which can only increase
the bound in Spectral (2). Allow two extra end boxes.
The probability that some bin has more than $H/(10000a)$
occupied boxes therefore costs
$$
                  O((b/H)(a/H)^{50})=o(\sqrt r).
$$
Retain only edges satisfying this bound. Here and below r
may be taken arbitrarily small, without effective constants.

Use the determinant cutoff, product groups and (11) of
Separation §4. Those steps use the two gap restrictions
on the **first** supports, the cover bound on the second
supports and cancellation of the common slope. They hold for
$\lambda_N$ as well. A group is a connected component of the
union of intervals $[d-2a,d+3a]$ over truncated second
supports from both edges. Its length is now at most H.
Indeed an interval of length H in the union would require
covering an interior bin of length $H/8$. The three bins
consisting of this bin and its neighbors in the two supports
together supply at most $6H/(10000a)$ occupied boxes, each
covering length at most $6a$ after enlargement. This is
impossible. The cutoff lies in $[b/2,3b/4]$, and the same
argument holds at the ends as a length-H interval always
contains such a full interior bin.

If (4) fails the component at d has products of just one
sign in the determinant expansion, meaning from one of
the two products only. Its sum factors as a nonzero first
sum times a nonempty second subsum, up to sign, and is
nonzero by the valuation test. The total union length is
still $O(br^{2/5})$. Separation (5) contradicts (11) there
exactly as in that proof. This proves (4).


## 4. Either three hits or a hit after a gap

Fix one retained edge as a reference and put $h=b r^{.55}$.
If its $K_2\cap[0,b/8]$ has three points at distances at
least h from zero and from one another, every retained
second support hits the intervals of radius H about these
three points. Spectral (2) bounds this mass by
$$
                       O((H/h)^{3/2})=O(r^{.60}) .
$$
This is too small. Otherwise, beginning with zero and the
point in (3), take a maximal h-separated subset of
$K_2\cap[0,b/8]$. It has at most three points including zero.
On the way from zero to the specified point there are two
consecutive chosen points y,z with $z-y\ge \xi b/2$.
Maximality gives a gap in the reference support between
$y+h$ and $z-h$.

By **both** directions of (4), every retained second support
then avoids $[y+2h,z-2h]$ and hits $[z-H,z+H]$.
Under the auxiliary probability in Spectral §1, measured
from its lifted time t, it therefore avoids the whole cells
in $[y+3h,z-3h]$ but fails to avoid their extension through
$z+2h$. Take the last included cell ending before that
right endpoint. This absorbs all rounding since $w=o(H)$.
By subtracting the two avoidance probabilities in Spectral
(1), the cost is $O_\xi(h/b)$. In fact
$$
     \left|\partial_v \left(\frac2\pi\arcsin\sqrt{u/v}\right)\right|
                  =\frac{\sqrt u}{\pi v\sqrt{v-u}}\ll_\xi 1/b
$$
when the right endpoint v and the gap $v-u$ are both
$\gg_\xi b$. Interior domination gives the same order for
the spectral mass. This is again $o(\sqrt r)$, contradicting
the retained mass.

The application in Slopes §§3–5 now gives the claim. In its
Fourier expansion just take the slope to be $\lambda_N$,
without external integer multipliers. The estimates there
use only the compact bounds on its size outside the edge
argument. No statement of independence follows from this
note alone on subsequences admitting (1).
