# Two ways to separate the same pair of grades

**PROPOSED, source-qualified.** We extend [TRANSITION](TRANSITION.md) with its stated inputs and use the inactive-interval comparison of [PARITY §3](../landing/PARITY.md). The new experiment varies the factors 2 and 3 in the same additive displacement. A differential comparison cancels the contribution of independent colors with the same local mean. The remaining contribution comes solely from the choice of side at the critical crossing.

## 1. Arithmetic directions

Use [TRANSITION §1](TRANSITION.md) with $n=2d$. Draw $2^n\le m<2^{n+1}$ uniformly. For $0\le j\le d$, $i\ge0$ put
$$
             m'=m+2^i3^{d-j},\qquad
        \frac{m'}{3^d}=\frac m{3^d}+\frac{2^i}{3^j}.
$$
Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$ and use the coordinates
$$
       z=i/n,\qquad h=j/n,\qquad
       0<z<1,\qquad z+\gamma(1/2-h)<1.
$$
The last condition makes the perturbation small compared with the whole octave. For normalized time t the displacement is still invisible at two before $t=z$. After that date, a tie in the counts alone allows an ordinary small **integer** displacement only once two more tests pass. The odd count must reach j to clear the ternary denominator. The real contribution must also have faded. Their later end time is
$$
        l=\max\left(2h,\frac{z-\gamma h}{\mu}\right),\qquad
        l-z=\begin{cases}
                    2h-z & z\le 2h,\\
                    (1-\mu)(z-2h)/\mu & z>2h.
             \end{cases}                                         \tag{1}
$$
Here $z\le l\le1$. Define the two arcsine expressions
$$
        G=\frac2\pi\arcsin\sqrt{\frac{l-z}{1-z}},\qquad
        J=\frac2\pi\arcsin\sqrt{\frac{l-z}{2}}.                    \tag{2}
$$

**Theorem.** For the Boolean invariant mark F and the crossing indicator W of TRANSITION, the following are the limiting disagreements between m and $m'$:
$$
 \begin{array}{c|c}
   \text{test}&\Pr(\text{different})\\\hline
        W & J\\
        F & [p(1-p)+\beta(1-\beta)]G+(p-\beta)^2 J\\
        WF & p(1-p)G+p^2 J\\
        (1-W)F & \beta(1-\beta)G+\beta^2 J .
 \end{array}                                                      \tag{3}
$$
For each fixed $c>0$ restrict to $z\ge c$ and $z+\gamma(1/2-h)\le 1-c$. Errors in (3), summed in absolute value over i and divided by n, tend to zero **uniformly in j**. Exact evaluation along a specified sequence $i/n\to z$ is not asserted away from $z=2h$. On the line $z=2h$ and for **any** sequence tending to it within these margins the disagreements tend to zero. This includes exponentially large numerator shifts. For a quantitative bound there using only the mixed-family input, see [RECODING](RECODING.md).

For success or failure one may use the computable finite test [TRANSITION (7)](TRANSITION.md), or its complement, on both arms. The translated marginal differs in total variation from the first octave by at most $2^{-cn}$.

### A comparison with the same chance of meeting

Consider two pairs of scaled coordinates,
$$
       (z,h)=(1/5,3/10),\qquad (z,h)=(3/5,2/5).
$$
In both, $G=1/2$. However $J$ is respectively $2\arcsin(1/\sqrt5)/\pi$ and $2\arcsin(1/\sqrt{10})/\pi$. At any specified point in this comparison, use $j=\lfloor hn\rfloor$ and i uniform in $[(z-\delta)n,(z+\delta)n]$, sending n to infinity before $\delta$ decreases to zero. Subtract the second disagreement from the first. The limits for the last three rows of (3) are respectively
$$
            c_*(p-\beta)^2,\qquad c_*p^2,\qquad c_*\beta^2,
      \qquad c_*=\frac2\pi\left(\arcsin\frac1{\sqrt5}
                         -\arcsin\frac1{\sqrt{10}}\right)
                   =0.09033\ldots .                               \tag{4}
$$
If any ordinary counterexample exists, the last contrast for the finite miss test is strictly positive by the full support input for $\pi$ in [DEGREE §1](../landing/DEGREE.md). This uses no comparison between the means p and $\beta$ and no lower bound on a counterexample's size. A proof that this specific contrast is nonpositive would therefore suffice under the source inputs. We have no such upper bound.

## 2. Coupling up to the last short word

Put $B_*=\lfloor K\sqrt d\rfloor$, $u=n-B_*$ as in TRANSITION. For the first u shortcuts use a uniform binary tape with the fixed displacement $2^i/3^j$. Through these dates the scaled centered counts $(2Q_{\lfloor tn\rfloor}-\lfloor tn\rfloor)/\sqrt n$ have, in the same averaged sense as (3), the following coupling in the limit. Up to z they agree. From z to l they are independent Brownian motions from the common starting value. From l through time 1 they are coalescing Brownian motions. If $l<1$ the probability of an **actual counted merger by u**, meaning equality of state and odd count, converges to the atom of equality in this limit.

To prove the assertion, first take subsequences with limiting parameters, discarding $|z-2h|<\delta$ if necessary in the average, at cost $O(\delta)$. Both marginal parity tapes are exactly fair. Before i they are identical. At a tie at date k of common count Q the physical state difference has the form
$$
                 \Delta=2^{i-k}3^{Q-j}+O(n^{10})                 \tag{5}
$$
on the standard simultaneous good prefixes, using the two affine intercepts. After i, whenever $Q\ge j$ the difference is an integer. Indeed multiply the difference by $2^k$ and apply the affine formula. The result is an integer by $Q\ge j$, and $\Delta$ is a binary integer. It is also determined by the prefix at a tie.

On strict interior subintervals of $(z,l)$ use the following alternatives.

* For $z<2h$ one has $k-i\gg n$ and $j-Q\gg n$ on the good prefixes. Use [TRANSITION §2](TRANSITION.md) with the **displacement depth** j in place of d, $v=k-i$, $D_0=1$ and remaining depth $j-Q$. Equation (3) there is an identity for the difference, so the original denominator of either separate state need not equal the displacement denominator. The intercept bound remains the same. At fixed date k the band centers in its (5) have the same half-integer spacing in i, since j is fixed throughout the sum. That argument bounds the active tie fraction in spatial average by $o(1)$.
* For $z>2h$ one has $k-i\gg n$, $Q-j\gg n$ and $\gamma(Q-j)-k+i\gg n$ on the good prefixes. Apply the integer board proof of [FLIPS §5](../landing/FLIPS.md), in its single-tape version in [PARITY §3](../landing/PARITY.md), with row $Q-j$ and bit $k-i$. The two displayed board margins place its rectangles in the interior. Normality uses the same separated two-orders argument for the main term $3^{Q-j}2^{i-k}$. Subtracting the fixed j from the row preserves the band counting in i at each k. At a retained tie (5) is an integer, and the current first state on the fresh tape is uniform modulo all required powers of two. Thus the restart bound and sum of nonnegative drifts there again give negligible tie fraction.

Both bounds are uniform over j at fixed margins because the row ranges remain $O(n)$ and the Subspace Theorem exclusions apply to every sequence. Equivalently for any sequence of j use Markov's inequality with slowly shrinking tolerance on each rational interior interval and fixed rational margins, then discard $o(n)$ positions by diagonal choice. As in TRANSITION the off-tie bracket estimate gives the independent Brownian transition. One may take joint limits with the incoming path by applying the bracket comparison conditionally on typical prefixes. Marginal tightness removes the strips at the ends.

On a strict terminal interval after l, both $Q-j$ and $k-i-\gamma(Q-j)$ exceed positive multiples of n on good prefixes. Thus (5) is an integer of polynomial size. The first-tie coupling and subsequent counted merger argument of PARITY §§3–4 applies directly. Concretely the two unread affine arms have slopes $3^{Q_k-d},3^{Q'_k-d}$, so by changing their fresh Haar variable by a common odd unit one may use nonnegative exponents. The offsets can be represented by integers modulo the remaining binary precision. At equal counts their true displacement is the polynomially bounded integer itself. A finite counted joining test with that displacement transfers exactly to the true states since the equal final slopes cancel. The comparison before first tie gives independent Brownian increments up to contact, and the additional time to a counted join after contact is negligible on scale n. The probability of first contact at the final deterministic date is zero. This also proves convergence of the counted merger probability, as in PARITY §4.

If $z=2h$ in the limit, there is no positive-length active interval. Up to time $z-\epsilon$ the paths agree. Across the intervening strip of duration $2\epsilon$ each count changes on the centered scale by $O_{\Pr}(\sqrt\epsilon)$ by marginal tightness and the fair law. After $z+\epsilon$ use the same inactive comparison. By reflection the probability of failing to meet by the end tends to zero as $\epsilon\downarrow0$. This argument needs no spatial averaging or active tie estimate. If $l=1$ with $z<1$, the final gap instead has a continuous law and any exact ties at u have vanishing probability.

## 3. Colors at the crossing

At a counted merger the two rational states have the same mark by global invariance and W is the same on both. The limiting diagonal mass is therefore entirely agreeing. For distinct positions use [TRANSITION §3](TRANSITION.md), since $m'-m<2^{u-cn/2}$ for large n. On writing $m=2^u v+c'$ the event that this addition changes v has negligible probability and depends only on the prefix. Thus both arms still use a common fresh v. Restrict to grade ranges separated from zero and each other, and read the independent colors of means p or $\beta$ on the two arms. These restrictions lose arbitrarily little from the unmerged part by the continuous marginals and the absence of leftover near ties. The latter follows by subtracting the counted diagonal mass from the weak small-gap upper bound. The sign of the limiting centered count selects W since $n=2d$.

Write $Z_1,Z_2$ for the two positions at time 1. We need the probabilities of distinct positions and of opposite signs. For $z<l<1$ run the pair independently after z and absorb the difference at its first zero after l. The unabsorbed difference divided by $\sqrt2$ has variance $1-z$ at time 1. The sum divided by $\sqrt2$ is independent of this difference process after z, and has terminal variance $1+z$. Opposite signs on unmerged paths mean that the absolute difference coordinate exceeds the absolute sum coordinate.

Given the final difference $\sqrt{1-z}\,x$ on the **unabsorbed** process, the chance of no zero from l to 1 is
$$
       2\Phi(A|x|)-1,\qquad A=\sqrt{(l-z)/(1-l)}.
$$
Indeed reflect the segment after first meeting, or use that the conditional difference at l is Gaussian of mean $(l-z)x/\sqrt{1-z}$ and variance $(l-z)(1-l)/(1-z)$. The reflected density subtracts the paths starting this segment on the opposite side. The probability of the sign test given this x is $2\Phi(B|x|)-1$ with $B=\sqrt{(1-z)/(1+z)}$, independently of that survival. For X standard normal the average of the first factor is $G$ in (2). The average of the product is
$$
       \frac2\pi\arcsin\frac{AB}{\sqrt{(1+A^2)(1+B^2)}}=J.
$$
For example introduce two additional independent standard normals U and V and take the expected sign product of $AX+U,BX+V$. Conditioning on X gives the product above and the angular formula for two centered Gaussian signs gives the displayed result. Endpoints follow by continuity.

For a mark of means p on the positive side and $\beta$ on the negative side, on distinct positions the conditional disagreement is
$$
         m_1(1-m_1)+m_2(1-m_2)+(m_1-m_2)^2,
$$
where $m_1,m_2$ are the two selected means. By simultaneous sign symmetry each marginal contributes half of $[p(1-p)+\beta(1-\beta)]G$, and the last term contributes $(p-\beta)^2J$. This proves (3), using means $(1,0)$, $(p,0)$ and $(0,\beta)$ for the other three cases.

## 4. Finite check

Run `python3 -B check_shifts.py --depth 7` in this directory. This checks the exact affine identities and both tie denominators, permanence of counted mergers, and equality of both odd landings in a merger before the crossing. It tabulates fractional and integer tie incidence after i, counted mergers and the four finite disagreement rates. At $d=7,i=6,j=3$ the observed counted merger frequency by date 14 is only about $0.196$. No fast convergence at the balanced point is implied.
