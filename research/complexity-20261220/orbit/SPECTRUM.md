# A uniform bound for arbitrary lists of frequencies

**PROPOSED, source-qualified.** Take either class and clock convention
of [Phase](PHASE.md). In particular a fixed target means **first**
arrival, and the clocks against an escaping reference are differences.
Let $\lambda=\log_2 3$, $B=2-\lambda$, and let $\mu$ be the ordinary
limiting distribution of
$$
                  \theta(x)=l(x)-\lambda g(x)-\log_2 x
$$
with zero contribution outside the class. Use the **unnormalized**
measure, of mass at most one. The real-line limit is an input from
[PR 246, Order §1][order]. At a first target $y$, adding $\log_2 y$
gives the logarithm of the accumulated multiplicative correction.
The estimates below are unchanged by any fixed translation.

The same results hold along subsequences with a weak octave limit,
apart from the reliance on a corresponding Fourier estimate in §5.
The support is in an interval of absolutely bounded length by
the simple-path argument of [Phase §5](PHASE.md). The location
may depend on the target or reference.

## 1. Results

Write $\zeta=0.93647$ and $a_T=\sqrt{\log T}/T$ for $T\ge3$,
with $\log$ denoting natural log. On every translate of the
half-open grid of mesh $1/T$, for $1<p<1/\zeta=1.0678398\ldots$,
$$
                      \sum_J \mu(J)^p\ll_p a_T^{p-1}.           \tag{1}
$$
This includes the heaviest cells. Constants in (1) are uniform in
the target or component. In particular if positive escapes exist,
their correction laws must satisfy the same bound. The threshold
in this proof uses the ineffective Subspace Theorem estimate in
[XOR](../growth/XOR.md). The case $p=2$ remains open here.

For any $M$ distinct integers $k_i$, in any order, and any complex
coefficients $|c_i|\le1$, with $e(t)=\exp(2\pi i t)$,
$$
        \int\left|\frac1M\sum_{i=1}^M c_i e(k_i t)\right|^2
                         d\mu(t)\ll M^{-0.0597}.                 \tag{2}
$$
There is no upper limit on the frequencies. The exponent can be
any fixed number below $(1-\zeta)/(2-\zeta)=0.0597350\ldots$.
Consequently, for **every prescribed sequence** of distinct integers
$k_i$, the numbers $k_i t$ are uniformly distributed modulo one
for $\mu$-almost every $t$. The null set may depend on the sequence.
This remains true with any prescribed additive phases $b_i$, for
$k_i t+b_i$. The assertion concerns a limiting distribution. It gives
no such conclusion about a specified orbit's own real correction.

**Prior work and dependencies.** [PR 215's Fourier estimate][raj]
already proves the logarithmic decay used here. [PR 212][old212]
and [PR 215's moment proof][old215] obtain the critical logarithmic
order in (1) for a range up to about $1.05289$ in their respective
settings. We combine the record cut of [PR 246, Minima][min],
the uniform cone expansion of [Transfer][transfer], the two-grade
estimate in XOR and the elementary marked comparison of Phase.
Our proposed refinements are the larger range from **counting the
possible records** in place of all integers up to a cutoff, and
the resulting uniform estimate for arbitrary frequency lists.
Even the previous positive moment range would suffice for some
power in (2) on the classes it covers. The singularity assertions
of [Gauge][gauge] are compatible with these estimates.

## 2. Cut at a biased record, using shortcut time

Use
$$
        \sigma=\lambda+10^{-10},\qquad \beta=1/\sigma,
          \qquad Q_i=\sum_{j<i}(T^j x\bmod2).
$$
On a first arrival use the path through the target, and on an
escaping input use its whole trajectory. Take $d$ minimizing
$Q_i-\beta i$ and put $z=T^d x$. In the infinite case the
minimum exists since $\lambda Q_i-i\ge -\log_2 x-O(1)$ by
the simple-path bound. The minimum is unique by irrationality.
The two path segments have the following properties.

* Every nonempty **suffix** up to $z$ has odd proportion
  less than $\beta$.
* Every nonempty **prefix** from $z$ through the remaining path
  has odd proportion greater than $\beta$.

Call the second property the record test for $z$, including
the empty remainder at $y$. For every $Z\ge1$ there are
$O(Z^\zeta)$ possible record states in $[Z,2Z)$, uniformly
even in the first target. Indeed let
$L=\max(1,\lceil(\log_2(2Z))/2\rceil)$. When the remainder
lasts at least $3L$, apply [XOR (1)](../growth/XOR.md) at
$L$ and $3L$, using $\beta>1/\lambda-10^{-7}$. Otherwise
it is a path of some $t<3L$ steps with $q$ odd departures to
a fixed $y$. For these fixed clocks,
$$
           z=2^t3^{-q}y-R,\qquad 0\le R\le t2^{(1-\lambda\beta)t}.
$$
Indeed the forward intercept divided by the gain is the sum,
over odd departures, of one third the inverse preceding gain.
The prefix test yields the displayed bound. Thus the short
case gives only $O((L+1)^3 2^{3L(1-\lambda\beta)})$ possibilities,
absorbed by $O(Z^\zeta)$. In particular
$$
          \sum_{z\text{ record},\ z>Z}1/z\ll Z^{\zeta-1}.          \tag{3}
$$

## 3. A moment at one supplied cut

Let $x$ run uniformly over $[Y,2Y)$, $Y\ge2$. For each fixed
positive $z$ take the simple paths from $x$ to $z$ satisfying
the **suffix** condition of §2. Write $d$ for the shortcut
duration and $q$ for the odd count. Put $U=\log_2(Y/z)$ and
$U_+=\max(0,U)$. We need the following bound for every $A\ge0$,
with the indicator including the possibility of the empty path:
$$
  \mathbb E\left[\mathbf1_{\text{such a path}}
     \left(1+\frac{|q-U/B|}{\sqrt{1+U_+}}\right)^A\right]\ll_A 1/z .
                                                                    \tag{4}
$$
There is at most one simple path for each start and target.
On the counted paths
$$
                  d-\lambda q=U+O(1),\qquad d\ge\sigma q,
                                                                    \tag{5}
$$
the first by the simple-path product bound. In particular $U$ is
bounded below, and $q\ll1+U_+$, with a possibly large constant.

Remove $a$ initial even steps. In reverse order the remaining
path has $q$ positive gaps counting backward through each next
odd departure, with total $s=d-a$. Each gap consists of zero or
more reverse even steps followed by one reverse odd step. The
suffix condition implies every outward prefix of $j$ complete
gaps has total at least $\sigma j$. Let $U_q(s,z)$ be the row
$U_q(s,z,\mathbb R)$ of [Transfer §2][transfer], with this $\sigma$.
Thus the gaps have independent weights $2^{-g}$, total $s$,
the indicated cone constraint and offset congruent to $z$ modulo
$3^q$, with the total probability multiplied by $3^q$.
At fixed $q,s$ the number of such inverse words is
$2^s3^{-q}U_q(s,z)$. This bounds the number of starts for
each fixed $a$, since a word and $a$ determine the launch.
By (5), after dividing by the octave length the bound is
$$
                           O(2^{-a}U_q(s,z)/z).                  \tag{6}
$$
Use the unit mass at $s=0$ for $q=0$.

Here are the exact analytic inputs for summing (6).
[Transfer (6)][transfer] applies at our fixed $\sigma$ by moving
its two fixed proportional cuts sufficiently close to one, as
in [Minima §2][min]. Explicitly choose $0<\delta<1/4$ with
$(1-2\delta)\sigma>\lambda$ and use proportions $1-\delta$
and $1-2\delta$. The prefix real bound is still finite, the
two cuts are a positive fraction apart, and $2>\sigma$ still
gives an exponential geometric lower tail. For $q\ge1$, this
gives for every fixed $D>0$
$$
 U_q(s,z)\ll_D q^{-1/2}\exp(-c(s-2q)^2/q)+q^{-D}
                               \qquad(s\le8q).                   \tag{7}
$$
Indeed take arbitrarily large finite order in that expansion.
The coefficients are uniformly bounded and its differences are
finite combinations of bounded shifts of
$2^{-s}\binom{s-1}{q-1}$, zero below its support. The usual
binomial local bound, or Stirling in the central range and
the exponential tail outside it, gives (7) after adjusting
constants. For $s>8q$ instead use
$U_q(s,z)\le9^q(2/3)^s$ from the geometric generating function.

For each $q,a$ there are boundedly many possible $s$ by (5).
The weight in (4) is at most
$$
          C_A(1+a)^A\left(1+\frac{|s-2q|}{\sqrt{1+q}}\right)^A,
$$
again by (5). The polynomial in the standardized deviation is
absorbed by decreasing the Gaussian constant, increasing $D$
and using the exponential bound for $s>8q$. The remaining
Gaussian sum over $q\ge1$ is uniformly bounded since
$$
        \sum_{q\ge1} q^{-1/2}\exp(-c'(U-a-Bq)^2/q)\ll1.
$$
For $U-a\ge1$ the terms with $Bq$ between half and twice $U-a$
are bounded by a Gaussian sum of width $O(\sqrt{U-a})$ times
$O(1/\sqrt{U-a})$. Outside that range the exponent is at most
$-c''q$, as it is for large $q$ when $U-a<1$. The $q=0$ term
satisfies the same required sum bound since $U=a+O(1)$.
Finally $\sum_a2^{-a}(1+a)^A<\infty$. This proves (4).

## 4. Controlling the heavy cells

First note a comparison valid for any $|f|\le1$ with Lipschitz
constant $T\ge3$. Write $A_f(Y)$ for the average of
$\mathbf1_C(x) f(\theta(x))$ on $[Y,2Y)$. For $Y_0\ge4T$ and
any fixed $D>0$,
$$
       \int f\,d\mu\le
        \sup_{Y_0/2\le Y\le Y_0} A_f(Y)+
                         O_D((1+\log(Y_0/T))^{-D})              \tag{8}
$$
for real $f$. To see this, apply [Phase (1)](PHASE.md) on pieces
of $[Y,2Y)$ of length comparable to $H=\sqrt{Y/T}$, freezing
$\log_2 x$ at the corresponding left endpoint in each piece
and both images. The shifts of $l-\lambda g$ agree exactly with
the changes in the log under these dilations. The error from
freezing is $O(TH/Y)$, including the corresponding image costs.
The rounding of relative weights costs $O(1/H)$. Hence the
one-step difference between $A_f(Y)$ and the average of $A_f(Y/2)$
and $A_f(3Y/2)$ is $O_D((1+\log(Y/T))^{-D})$ for $Y\ge Y_0$.
Stop the comparison on crossing below $Y_0$, as in Phase §4.
The same expected visits bound sums the errors on increasing
$D$ by two. Let the initial scale tend to infinity. The use of
the supremum in (8) avoids any need for a rate of convergence
of the ordinary unsmoothed averages.

Let $K$ be sufficiently large and let $m$ be the mass of the
grid cells of $\mu$ heavier than $K a_T$. There are at most
$m/(K a_T)$ such cells. Choose a function between zero and one
equal to one there and decreasing linearly to zero within distance
$1/T$ of their union. Its support is covered by at most
$3m/(K a_T)$ closed grid intervals and it has Lipschitz constant
$T$. Use (8) with
$$
  0<\omega<1/4,\qquad Y_0=T^{2+K^\omega},\qquad
              Z=K^{(1-2\omega)/\zeta},\qquad W=K^\omega .
$$
For physical octaves in (8), the probability with a cut $z>Z$
is $O(Z^{\zeta-1})$ by (3) and (4) at $A=0$. Over all remaining
$z$, the probability with $|q-U/B|>W\sqrt{1+U_+}$ is
$O_A(W^{-A})$ by (4) and summability of the record reciprocals.

For each retained $z$ there are $O(W\sqrt{\log Y_0})$ clock pairs
by (5). The full label is $(d,q)+(l(z),g(z))$, a **fixed
translation per record**. No bound on the time from $z$ to a
target is needed. For each pair a single grid cell requires $x$
in an interval containing $O(Y/T+1)$ integers by the definition of
$\theta$. There are $O(Z^\zeta)$ records up to $Z$. Consequently
$$
 m\ll Z^{\zeta-1}+O_{A,D}(W^{-A}+K^{-\omega D})
          + \frac{m}{K a_T}\frac{Z^\zeta W\sqrt{\log Y_0}}T .
$$
The coefficient of $m$ on the right is $O(K^{-\omega/2})$.
Absorb it and take $A,D$ sufficiently large. Letting $\omega$
be sufficiently small gives
$$
        \sum_{J:\mu(J)>K a_T}\mu(J)\ll_c K^{-c}
                          \qquad(0<c<(1-\zeta)/\zeta).          \tag{9}
$$
The estimate for bounded $K\ge1$ follows by enlarging the
constant. Summing dyadic levels above $a_T$ and bounding the
rest by total mass proves (1).

## 5. Near and far frequencies

We use [PR 215, Local trit and Rajchman (1)][raj] at
$\tau=2\pi\xi/\log2$ with
$f(x)=\mathbf1_C(x)e(\xi(l(x)-\lambda g(x)))$. Its eigenvalue
at even inputs is $2^{-i\tau}$ and at odd inputs $(3/2)^{i\tau}$,
with at most one defective edge at the first target. Hence
$$
    \left|\int e(\xi t)\,d\mu(t)\right|
                   \ll_\epsilon (1+\log(2+|\xi|))^{-1/2+\epsilon}. \tag{10}
$$
We include a separate deduction with the inputs of PR 246 below.

Take $1<p<1/\zeta$, $\eta=1-1/p$. Partition the frequency axis
into consecutive half-open blocks of integer length $L\ge3$ with
endpoints in $L\mathbb Z$. In one block with $m$ frequencies let
$P$ denote the corresponding partial sum after subtracting the
left endpoint from each frequency. This leaves its absolute value
unchanged. On the grid of mesh $1/L$ meeting the bounded support
interval,
$$
                         \sum_J\sup_J |P|^2\ll Lm.
$$
Indeed on each cell the supremum is bounded by $L\int_J |P|^2$
plus the integral of $2|P'||P|$. Sum and use Cauchy–Schwarz
and Parseval on boundedly many periods, since $\|P'\|_2\le
2\pi L\|P\|_2$ and $\|P\|_2^2\le m$ on one period.
Also $|P|\le m$. Hölder's inequality and (1) give
$$
           \int |P|^2d\mu
             \ll_p (\sqrt{\log L}/L)^\eta
                        (Lm)^\eta m^{2(1-\eta)}
             =(\log L)^{\eta/2}O_p(m^{2-\eta}).
$$
In the full squared sum, interactions between equal or adjacent
blocks are at most three times the sum of these bounds by
Cauchy–Schwarz. Every other frequency pair has distance at least
$L$, so (10) applies term by term. Since $\sum m=M$, after
normalization the bound is
$$
        O_{p,\epsilon}\left[
             (\sqrt{\log L}/M)^\eta
                      +(\log L)^{-1/2+\epsilon}\right].
$$
Take $\log L\asymp M^{2\eta/(1+\eta)}$ and then fix $p$
sufficiently near $1/\zeta$ and $\epsilon$ small. This proves (2).

For the almost-everywhere conclusion, fix a nonzero integer $h$.
Apply (2) to $hk_i$ with coefficients $e(hb_i)$ at $M=j^{20}$.
The bounds are summable in $j$, so the averages converge to zero
almost everywhere along these indices. The ratios of successive
lengths tend to one and the summands are bounded. This proves the
same for all lengths. Now intersect over the countable choices of
$h$ and use Weyl's criterion.

## 6. Recovering the Fourier input from the paired dynamics

For an alternative to [PR 215][raj] use the same basic mechanism
with [PR 246, Order (4)][order]. We give the details because the
bound for a **single** offset below clarifies the square-root
exponent in this proof. Let $Y$ be large, and let $u\ge0$ be an
integer with $\log(2+u)=o(\log Y)$. For $x$ uniform in $[Y,2Y)$
we have
$$
     \Pr\big(\text{the marks }(\mathbf1_C,l,g)\text{ at }x,x+u
                  \text{ disagree}\big)
                      \ll \sqrt{\log(2+u)/\log Y}.               \tag{11}
$$
Count two absent marks as equal. Work with fair binary low digits
for $h=\lfloor (\log_2 Y)/4\rfloor$ steps. Fusion means equal
states and equal odd counts, and is determined by the first $h$
bits by cancellation of the unread coefficient at equality of
counts. The cost of using an ordinary octave is $O(2^h/Y)$ by
periods. An earlier visit to a defective target for either start
also costs $O(2^h/Y)$ by the predecessor bound.

First run $r=\lceil C_0\log(2+u)\rceil$ steps for a sufficiently
large absolute constant. The two counts $q_1,q_2$ have binomial
marginals, so $\mathbb E |q_1-q_2|\ll\sqrt r$. At date $r$
write each state as $3^{q_i}2^{-r}(x+u_i)+V_i$, with
$u_1=0,u_2=u$. For each marginal, $\mathbb E\sqrt{V_i}\ll1$
since the affine intercept updates by $V\mapsto(3^e V+e)/2$
with a fresh fair bit and $(1+\sqrt3)/(2\sqrt2)<1$.
Write $k=|q_1-q_2|$, and express the higher-grade state as
$3^k$ times the other plus $c$. Cancellation gives
$$
      \sqrt{|c|/3^k}\le
            \sqrt{u 3^{\min(q_1,q_2)}2^{-r}}+
                              \sqrt{V_1}+\sqrt{V_2}.
$$
The expectation is bounded by the same strict inequality on the
multiplier and the choice of $C_0$. Conditionally on the observed
digits apply Order (4) for $h-r$ more steps. Averaging gives
(11), since equal grades and states at a common time force equal
marks outside the defective-edge exception.

For $S=\log|\xi|$ large, fix $0<\epsilon<1/4$ and take
$Y_0=|\xi|\exp(S^{2\epsilon})$. In a band of (8) average shifts
$0\le u<\lceil\exp(2S^{2\epsilon})\rceil$. Moving the whole band
by $u$ costs $O(u/Y)$. In its exponential sum replace the labels
at $x+u$ by those at $x$, **keeping** the factor
$e(-\xi\log_2(x+u))$. The cost is $O(S^{-1/2+\epsilon})$ by (11).
The remaining average over shifts is $O(\exp(-S^{2\epsilon}))$:
linearize the logarithm with phase error $O(|\xi|u^2/Y^2)$
and use the geometric sum with step of magnitude
$|\xi|/(x\log 2)\asymp\exp(-S^{2\epsilon})$.
Apply (8) to a real part after arbitrary rotation, with
$T=2\pi|\xi|$, increasing $D$ sufficiently. This proves (10).

## 7. What is still missing

The exponent in (1) depends on the supply of distinct record
states. Even a subpower supply would only push **this proof**
toward all fixed moments if accompanied by the uniform estimates
for the corresponding cone. A sparse set of exceptional inputs
can still contain the reference of a genuine escape. Likewise (2)
does not identify the component containing a fixed positive integer
or control an exceptional correction lying outside the full-measure
set in Weyl's criterion.

[Replay](check_spectrum.py) tests the cut, the exact inverse-word
weights, and the near/adjacent/far partition on finite examples.
It does not test the asymptotic inputs.

[min]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/MINIMA.md
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[order]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/ORDER.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[old212]: https://github.com/GettysburgResearch/collatz/blob/e55fb7cac646013f143b563014ae97b105bc7547/research/astra-global-20261128/escape/ALL_SCALE_FIBRE_DENSITY.md
[old215]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase7/UNTRIMMED_RENYI_ENERGY.md
[raj]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md
