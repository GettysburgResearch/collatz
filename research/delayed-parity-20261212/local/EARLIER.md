# One bit earlier by a moderate deviation

**PROPOSED written theorem.** The one-bit criterion from
[UNWEIGHTED](UNWEIGHTED.md) persists with relative precision
when the date moves earlier by a multiple of
$\sqrt{(\log X)\log\log X}$. This uses the same input from
[Tao's Proposition 7.3](../harmonic/TAO.md). The comparison
needed to settle Collatz is still open.

Use the shortcut $T(2v)=v,\ T(2v+1)=3v+2$ and put
$$
 L=\log3,\quad a=L/2,\quad \nu=\log2-a,\quad
 s=\frac{\log X-\nu n}{a\sqrt n},\quad
              R=\Phi(-s).
$$
All logs without subscripts are natural. Here $\phi,\Phi$ are
the standard normal density and distribution function. Assume
$n\to\infty$ and $0\le s\le C\sqrt{\log n}$ with C fixed.
Choose x **uniformly** from the positive integers through X.
Let $P_n=\Pr(T^n x\text{ odd})$, and $d_E$ the logarithmic
density of starts never reaching one. Then
$$
 \boxed{\displaystyle
 d_E^{21} \ \ll\ \liminf_n\frac{P_n-1/2}{R}
     \ \le\ \limsup_n\frac{P_n-1/2}{R}\ \le\ d_E/2 .}             \tag{1}
$$
The stronger lower estimates in [GAP](GAP.md) also hold here.
Nonempty components have positive density. In particular at
**any** fixed $D>0$, set
$$
             X=\exp\{\nu n+a\sqrt{2D n\log n}\}.
$$
Here $R\sim n^{-D}/\sqrt{4\pi D\log n}$. If every start reaches
one then $P_n=1/2+o(n^{-D}/\sqrt{\log n})$. A single failure
forces $P_n-1/2\gg_D n^{-D}/\sqrt{\log n}$ eventually, with a
constant that may depend on the failure. Merely proving
$P_n\to1/2$ at these earlier dates would be insufficient.
That limit follows unconditionally from (1).

## 1. More general observations

Take a number of last bits l and a modulus M satisfying
$$
             l+\log M=o(\sqrt n/(1+s)).
$$
Test the l departure bits immediately preceding date n together
with the endpoint modulo M by any $|F|\le1$. Write $F_j(x)$
for this test at date $j\ge l$. Form the law $\omega_{M,l}$ by
the following independent choices.

* Take a tape of fair independent bits extending backwards from
  the last departure. Read the last l bits from it, and take the
  positions $S_i$ of the successive ones from the right, starting
  the positions at one. For $M=3^e m$, $3\nmid m$, use
  $\sum_{i=1}^e3^{i-1}2^{-S_i}$ as endpoint modulo $3^e$.
* Choose the endpoint independently uniformly modulo m.

Use the weights and phases
$$
 \begin{split}
 u&=\lceil2l+2n^{1/8}\rceil,\qquad
 K(j)=\frac{\nu}{a\sqrt n}\phi\left(s+\frac{\nu j}{a\sqrt n}\right),
       \qquad \theta_{n,j}=(n-j)\log_3 2-\log_3 X,\\
 s_{C,n,j}&=\theta_{n,j}+\log_3 H(m_C),\qquad
 h_C(v)=\int B(v+t)\,d\mu_C(t),\qquad
                    B(v)=\frac{3L}2\,3^{v-\lceil v\rceil}.
 \end{split}
$$
Here $m_C$ is the minimum of a component C of paths that meet.
The last line uses the corrected height H and correction phase
law $\mu_C$ of [UNWEIGHTED §§1–2](UNWEIGHTED.md) on an escape.
For a periodic component let $\pi_C(F)$ be the mean of F along
one period with its periodic history of l bits. Write $d_C$
for each component density. We have
$$
 \boxed{\begin{split}
 \mathbb E F_n(x)={}&(1-R)\omega_{M,l}(F)
                   +R\sum_{\rm periodic}d_C\pi_C(F)\\
   &+\sum_{\rm escapes}d_C\!
        \sum_{u\le j<n}K(j)h_C(s_{C,n,j}) F_j(m_C)+o(R).
 \end{split}}                                                      \tag{2}
$$
The error is uniform over the tests, so this is a sum-norm
estimate. The period term includes the standard pair.
With arbitrary bounded tests of l bits and the full positive
endpoint, the same formula holds with the first term replaced
by $B^0$ of [SAMPLING §2](SAMPLING.md).

The weights on $u\le j<n$ decrease, have total mass $R+o(R)$
and maximum $o(R)$. This follows by integration, since
$\phi(s)/R\ll1+s$ and $u=o(\sqrt n/(1+s))$. Consequently
(1) follows from (2) by applying [UNWEIGHTED §3](UNWEIGHTED.md)
and [GAP](GAP.md) with weights $K(j)/R$. In detail, these
weights give the same prefix lower bound $\alpha=\log_3 2$
for the odd proportion on each escape by partial summation.
They give uniform circle measure to the phases by the
rotation argument below. Thus the periodic contributions
to the normalized excess are $d_C(p_C-1/2)$ and each escape
gives lower limit $\gg d_C D_C$ with $D_C$ of GAP. Each
component contributes at most $d_C/2$ in upper limit,
and the standard component contributes zero. Use the bounds
in GAP §§2–3 for the lower estimate.

## 2. The binomial kernels at relative precision

Start from the exact uniform expansion [SAMPLING (4)](SAMPLING.md).
In that note write $W_j(y)$ for the kernels with $g=g_B$,
$D'_i=[2^i-1/2,2^{i+1}]$. For $0\le i\le n^{1/4}$ we claim
$$
  \sum_{u\le j<n}
    (\sup_{D'_i}|W_j|+\operatorname{Var}_{D'_i} W_j)\ll R,
 \qquad
 \sum_{u\le j<n}\big|
  \nu W_j(y)-K(j) B(\theta_{n,j}+\log_3 y)\big|=o(R)              \tag{3}
$$
uniformly for $y\in D'_i$ in the second assertion.
In particular no smoothing is used on the jump of B.

As in UNWEIGHTED (4), put
$w=\theta_{n,j}+\log_3 y$, $t=n-j-1$.
For $d\ge0$ the term in $W_j(y)$ has binomial
$\pi_t(q)=2^{-t}\binom tq$ at $q=\lceil w\rceil-1+d$
with coefficient $3^{w-\lceil w\rceil-d}$. On $D'_i$ the
ceiling has a bounded number of pieces. The coefficient
has size and variation $O(3^{-d})$ there. We may discard
$d>A\log n$ at cost $O(n^{1-A\log3})=o(R)$ on taking A
large enough in terms of C. Here and below $1/R$ grows
at most polynomially.

In the retained range
$$
       q-t/2=-s\sqrt n/2-\nu j/L+O(n^{1/4}+A\log n).
$$
For $j>n^{11/20}$ the binomial point bound gives
$O(e^{-c n^{1/10}})$, including off-range grades by zero.
For smaller j the standardized argument
$x=2(q-t/2)/\sqrt t$ satisfies
$$
                 x=-s-\frac{\nu j}{a\sqrt n}+O(n^{-1/4}).
$$
Indeed the effect of replacing $\sqrt t$ by $\sqrt n$ is
$O((1+s+n^{1/20})n^{-9/20})$. Stirling's formula gives
$\pi_t(q)=(2/\sqrt t)\phi(x)(1+o(1))$ uniformly here.
The log remainder is $O((1+x^4)/t)$ by expansion of the
binary entropy at its center. The displayed error in x
costs $o(1)$ in the exponent since $x=O(n^{1/20})$.
Thus the binomial may be replaced by $L K(j)/\nu$ with
uniformly vanishing relative error. The stated coefficient
and variation bounds, the sum of K and the geometric sum
over d prove (3).

For the signed forcing in SAMPLING (4), restriction to
$x\ge2^I$ now costs
$$
                 O_A(R I^{-A})+o(R)                              \tag{4}
$$
for any fixed positive integer I and any $A>0$.
For octaves $i>n^{1/4}$ use SAMPLING (7) with arbitrarily
large exponent at that cutoff. On the smaller octaves apply
the proof of SAMPLING §4 with the first bound of (3) in
place of its $O(1)$ bound. In particular the edge at
$x-1/2$ costs $O(2^{-i}R)$ per octave. The part
$j-l<\lfloor i/4\rfloor$ remains smaller than any inverse
power of n by $j-l\ge n^{1/8}$. The other part costs
$O_A(R(1+i)^{-A-1})$ per octave. These estimates give (4).

## 3. The terms from fixed starts

Truncate at $2^I$ in (4) and divide the forcing by R.
The second part of (3) allows the replacement by the B phases
at every fixed x and $x-1/2$. The weights $K/R$ have
bounded mass tending to one and vanishing maximum. Shifting
them by a fixed number of dates or deleting a fixed number
costs $o(1)$ in sum norm by monotonicity. Matching two fixed
paths after a time shift also matches their l-bit histories
at the tested dates, except possibly a bounded number of
terms, since $u-l\to\infty$.

For a periodic path, the eventual test takes a fixed finite
number of phase values, allowed to vary with n. On each
of its progressions the B phases have mean one under the
normalized weights of that progression, uniformly in the
starting phase. Indeed the unweighted block averages have
this property by irrational rotation as in UNWEIGHTED §2.
Partial summation proves the same for decreasing weights
with vanishing maximum and mass tending to one. Each residue
class of dates has asymptotic weight the reciprocal of the
period by the fixed-shift bound. The same rotation argument
applies to any fixed continuous periodic function.

For an escape use the exact phase match of UNWEIGHTED §2.
After aligning trajectories the signed coefficient in each
component acts on $v\mapsto B(s_{C,n,j}+\log_3 v)$ times
the common test. Its bounded variation on the correction
interval is uniform. [CORRECTION (1)](../bit/CORRECTION.md)
permits passage to the positive measure in sum over components
as I grows. For periodic components use the sum-norm
coefficient identity of [TERMINALS §5](TERMINALS.md).
The normalized tail (4) vanishes. This proves the second
and third terms in (2), and proves the version with $B^0$
for arbitrary endpoints.

## 4. The initial term

For the joint modular test, the complete-period mean
$P_u(F)$ at date u on a period $2^u M$ satisfies
$$
                 P_u(F)=\omega_{M,l}(F)+O_A((u-l)^{-A}).
$$
For fixed $M,l$ the limit follows by reading the reversed
fair bits as in [TERMINALS §6](TERMINALS.md). The last l
bits use the same tape as the trit law. For the uniform
error, the difference of successive means at date $j\ge u$
is one half of the period mean of
$(3\mathbf1_{x\equiv2\ (3)}-1)F_j(x)$. Use a common period
divisible also by three, and apply TAO (1) on pieces of length
$2^{j-l}$ since the test is readable from $T^{j-l}x$.
Sum the resulting rapid bounds.

For $Q$ fair binomial of length $n-u$ set
$Y=X3^Q2^{u-n}$ as in SAMPLING. Then
$$
 \Pr(Y<1)=R+o(R),\qquad
          \Pr(1\le Y<n^A2^u M)=o(R)
$$
for every fixed A. Indeed
$\log Y=a s\sqrt n+\nu u+L(Q-(n-u)/2)$.
The standardized thresholds are
$-s+O((1+u+\log M+A\log n)/\sqrt n)$, differing from
$-s$ by $o(1/(1+s))$. This changes the normal tail by
$o(R)$ using $\phi(s)/R\ll1+s$. For the binomial tail use
the same relative Stirling bound as in §2 through standardized
deviations of magnitude $n^{1/20}$ and discard the rest
by an exponential tail. The normal Riemann sum error is
$O(\phi(s)/\sqrt n)$ by monotonicity on the negative side,
with the same order near zero. Thus the two probability
estimates also hold at the discrete cutoffs.

At $Y\ge n^A 2^u M$ the average with normalization $1/Y$
differs from the period mean by $O(n^{-A})$. At $Y<1$
it vanishes. Since $u-l\ge n^{1/8}$ we may use arbitrarily
large exponents in both errors. This proves
$B^0=(1-R)\omega_{M,l}(F)+o(R)$ and finishes (2).

[Finite checks](check_sampling.py) retain the last-bit marks
and all terminal integers in the exact interval transport.
They do not test the relative asymptotic error.
