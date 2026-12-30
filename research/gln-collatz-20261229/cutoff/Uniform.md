# Detecting the ordinary obstruction at every point of a growing grid

**Explore · PROPOSED · source-qualified.** We extend the denominator
range of [PR 239, Rational][rational] using [Lifts](Lifts.md).
Take the stationary real density f and next-odd function S of
[PR 239, Triadic][triadic]. For odd x, $L_j(x)$ counts shortcuts
to the j-th next odd state starting at x. Put
$$
 D_j(a)=\sum_{s\ge j}\sum_{\substack{z\ {\rm odd\ signed}\\Q_s(z)=j}}
                   f(z+2^s a),\qquad
 B_a(J)=\sum_{j=1}^J D_j(a),\quad B(J)=B_0(J)
          =\sum_{z>0\ {\rm odd}} f(z)L_J(z).
$$
Here $Q_s(z)$ counts odd departures on the signed shortcut.
$D_j$ is the specified pointwise density of $(R-Z)/3^j\bmod 1$
for the stationary real and trit series, by [Overlap (4)][over].
The functions are periodic in a with period one.

Use reduced denominators when writing $a=a_J$ of denominator
$2^b3^d$. Suppose, as $J\to\infty$,
$$
        b=o(J),\qquad d\le(1+o(1))\log_3 J .                      \tag{U1}
$$
Then $B_a(J)/J$ has **exactly the same accumulation set** as
$B(J)/J$. In particular, a single sequence satisfying (U1)
with $\limsup B_a(J)/J\ge1$ suffices to prove ordinary Collatz.
Indeed $2f(z)$ is a probability on positive odd z with full
support and finite log moment. For such z we have
$L_J(z)\le2J+\log_2 z$, with coefficient 2 replaced by
$\log_2(10/3)<2$ if z fails, by multiplying the odd recurrences.
Successful z have $L_J(z)/J\to2$. This argument gives the
dichotomy at zero. We do **not** establish the lower bound.

Previously $3^d=o(J)$ sufficed for the uniform comparison.
The new range includes e.g. $3^d$ of order
$J\exp((\log J)^{.99})$. A stronger statement without dyadic
factors is
$$
 B_{a}(J)=\tfrac12\sum_{y>0\ {\rm odd}}\pi_*(y)L_{J-d}(y)+o(J),
              \quad b=0,\ d>0,                                  \tag{U2}
$$
uniform in the sequential sense, with $\pi_*$ as in Rotation.
The difference on the right from $B(J-d)$ need not be
discarded in a pointwise assertion.

## 1. A law on any long segment

We prove (U2) first when $d\to\infty$. Write $Q=3^d$,
$a=A/Q$, and $p_s=[2^s A]_d$. Let $I$ be any interval of
consecutive integers of length $H\asymp J$. For the odd
numerators $p_s+jQ$, $j\ge0$, write $x_{s,j}=p_s/Q+j$ and
$Y_{s,j}=A_d(x_{s,j})$ as in Lifts. Then in sum norm,
$$
     \frac1H\sum_{s\in I}\sum_{j:\,p_s+jQ\ {\rm odd}}
             f(x_{s,j})\delta_{Y_{s,j}}
                          =\tfrac12\pi_*+o(1).                    \tag{U3}
$$
Indeed (U1) gives (L5). On this interval use h and m of
Lifts §4. Replace the label by
$$
                   Y_s=A_m([2^{-2h}p_s]_m/3^m)
$$
at vanishing cost by (L1), since the weights per position are
bounded and the tail $j>m$ contributes $O(1/m)$ per position.
These new labels have distribution approaching $\pi_*$ by
the lower-trit comparison. They also change on $o(H)$
neighbor pairs by the single-step estimate of
[Rotation §2](Rotation.md), since the lower residue approaches
uniform on $U_m$. Finally the total weight per position is
$1/2+\theta(p_{s+1})-\theta(p_s)$ for a bounded function
by the identity there at depth d. Summing by parts against
the point masses at $Y_s$ proves (U3).

## 2. Restoring the individual deadlines

By [Rational (3)][rational], exactly
$$
         B_a(J)=\sum_{s\ge1}\sum_{j:\,p_s+jQ\ {\rm odd}}
                   f(x_{s,j})\mathbf1_{s\le L_J(x_{s,j})}.
$$
To bound the tail write $x=x_{s,j}$, $Y=S^d x$. Through d
odd departures the odd values do not exceed $(3/2)^d(x+1)$
and have denominators dividing Q. Hence every one of the d
gaps is $O(d+\log(j+2))$ by clearing the odd denominator.
Since Y is integral,
$$
       L_J(x)\le 2J+O(d^2+(1+d)\log(j+2)).
$$
For each $j>m$ sum this bound on the number of possible s
times $O((j+1)^{-2})$. Their total contribution is $o(J)$.
For $j\le m$ the initial duration $L_d(x)$ is $O(d^2)$,
and $s\le3J$ for large J on all terms retained.

First restrict Y to a fixed finite list of odd integers.
For each such y, the test on s can be replaced by
$s\le L_{J-d}(y)$ at cost $O(d^2)$, by bounded weight per
position. Apply (U3) to that initial segment, whose length
is between $J-d$ and $2J+\log_2 y$. The contribution of
labels outside the list, divided by J, is bounded in limsup
using (U3) on $[1,3J]$. Their proposed main terms have
arbitrarily small total after normalization by the finite
log moment. Exhausting the labels proves (U2).

For bounded positive d the earlier comparison
[Rational (2), (5)][rational] proves (U2) with bounded
error, using
$\pi_*=\tfrac32\pi-\tfrac12 S_*\pi$, $\pi(y)=2 f(y)$.
These two regimes cover every sequence. In fact the right
side of (U2) before the error is
$$
 B(J-d)-\tfrac12 (D_{J-d+1}(0)-D_1(0)).
$$
In particular it is bounded above by $B(J-d)+O(1)$.

## 3. Extremes and intermediate values

Use the dyadic sandwich [Rational (6)][rational]
$$
          B_{2^b a}(J-b)\le B_a(J)\le B_{2^b a}(J)+O(b).
$$
For the lower comparison apply monotonicity and (U2) with
a possibly smaller argument between
$J-b-\lceil\sqrt J\rceil$ and $J-b$. Choose the argument
so that $D_{J'-d+1}(0)=O(\sqrt J)$ by averaging and
$B(J+1)=O(J)$. For $d=0$ no such choice is needed.
Thus with $e_J=b+d+\lceil\sqrt J\rceil$,
$$
                B(J-e_J)-o(J)\le B_a(J)\le B(J)+o(J).
$$
This is precisely the comparison used at the end of Rational.

For completeness, put $b_J=B(J)/J$. The bounds place the
new limits within $[\liminf b_J,\limsup b_J]$. The lower
endpoint is attained on the original subsequence attaining
the lower limit. For the upper one take indices J reaching
the original upper limit, then advance by
$\lceil\sup_{J\le j\le 2J}e_j\rceil=o(J)$ so the lower
comparison includes at least $B(J)$. For any intermediate
value take the first downward crossing after a value
exceeding it by a fixed positive amount. The downward steps
of $b_J$ are $O(1/J)$, so a positive fraction of the index
immediately preceding each crossing stayed above the
intermediate value. The two bounds coincide in the limit
along these crossings. This proves the claim.

[over]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/OVERLAP.md
[rational]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/RATIONAL.md
[triadic]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TRIADIC.md
