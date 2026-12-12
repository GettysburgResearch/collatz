# How often two ordinary starts belong to different components

**PROPOSED written theorem, source-qualified.** For every fixed
positive integer d, the fraction of pairs $x,x+d$ in different
components has an explicit leading term on **every** sufficiently
large octave. The factor depending on d is defined by a two-state
comparison using only low binary digits. The same comparison at
one specified deadline works with relative error for polynomially
growing shifts. It is important to pay for all errors relative
to the small probability of failing to merge.

Use the shortcut T, natural logs and $\mu=1-(\log_2 3)/2$.
Write $Q_j(x)$ for the odd count in the first j departures.
Two positive integers have the same component if their trajectories
ever meet, possibly at different dates. Put $m=\log_2 X$ and
take x uniform on the integers in $[X,2X)$.

On the separate space of Haar binary starts w, let $\sigma_d$
be the first j with equality of both
$(T^j w,Q_j(w))$ and $(T^j(w+d),Q_j(w+d))$. This is read on
finite binary prefixes: given equal counts, the output difference
does not depend on any higher digits. Write
$$
    A_d(n)=\Pr_{\rm Haar}(\sigma_d>n),\qquad
    H(d)=\lim_{j\to\infty}\mathbb E_{\rm Haar}
                                  |Q_j(w+d)-Q_j(w)| .
$$
For each fixed $0<\delta<\mu$, uniformly in
$1\le d\le X^{\mu-\delta}$, our claim is
$$
 \boxed{\quad
 \Pr_x(x,x+d\text{ in different components})=
       \left(1-\sum_C p_C^2+o(1)\right)A_d(\lfloor m/\mu\rfloor).
 \quad}                                                            \tag{1}
$$
Here $p_C$ are the natural component densities. At fixed d this gives
$$
 \lim_{X\to\infty}\sqrt m\,
    \Pr_x(x,x+d\text{ in different components})=
      \frac{2\sqrt\mu}{\sqrt\pi}\,H(d)\left(1-\sum_C p_C^2\right).
                                                                     \tag{2}
$$
We have $1\le H(d)\ll\sqrt{1+\log(1+d)}$. More generally, use
any fixed finite or countable coloring f invariant on all edges
above a fixed bound, with natural color probabilities of sum one.
For two **distinct** colors a,b the corresponding ordered pair
probability has the same formula with $p_a p_b$ replacing
$1-\sum_Cp_C^2$. This includes, for example, the indicator of
ever visiting 5. The component labels may be collapsed to the two
decisions about reaching 1.

The inputs to (1) are [GRIDS](GRIDS.md) and the indicated prior
results there, the binary comparison below, and for components
the density and positivity inputs of
[PR 230, INDEPENDENCE §5](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
Thus the coefficient in (2) is zero exactly when every positive
integer reaches 1. Its value is open. At fixed shifts,
[PR 230, INTERFACE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/INTERFACE.md)
already gives this constant, even with simultaneous prefix
tests. We give another derivation below. Our extension is the
uniform comparison for moving shifts and
[moving tuples with proportional prefix tests](MOVING.md).

## 1. The binary comparison

Use [PR 231, PAIR](https://github.com/GettysburgResearch/collatz/blob/73608c4b33c5d8ff533a2395225033d3d37ba054/research/ordinary-descent-20261212/synchronization/PAIR.md)
and the proof of [growing shifts](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md).
For the pair at a given date, orient it with the smaller count first.
Write the two states as $z,3^s z+D$ with s the nonnegative count
difference. The integer D is known from the prefix and z is a
fresh Haar binary coordinate. At equal counts take either order.
Absorption is $(s,D)=(0,0)$. Use $Z=D/3^s$, with $Z_0=d$.
The level jumps at odd D, by a fair sign when positive, and to
one when zero. Otherwise it holds. For $0<r<1$ the two absolute offset
multipliers are bounded by $1/2,3/2$ respectively, with
translations bounded by one. Thus for
$\rho_r=(2^{-r}+(3/2)^r)/2<1$,
$$
 \mathbb E|Z_j|^r\le \rho_r^j d^r+(1-\rho_r)^{-1}.
$$
PAIR gives the remaining-time bound
$$
       \Pr_{s,D}(\sigma>n)\ll_r (1+s+|Z|^r)/\sqrt{1+n}.            \tag{3}
$$
The probability from positive s is at least a constant times
$\min(1,s/\sqrt{1+n})$ by allowing a fresh jump at **every**
date, counting failure even just to reach level zero. Indeed one
can pre-sample all fair jump signs and the absence of a hit of zero
in n such jumps suffices. The bound follows from the reflection
principle and the central binomial bounds. From $(0,d)$ the first
jump is at date $v_2(d)+1$: up to that jump the valuation drops by
one per step. Consequently $A_d(n)\gg1/\sqrt{1+n}$ for all $d>0$.

For the moving shifts of (1) set
$$
 J=\lfloor(1-\delta/(2\mu))m\rfloor,\qquad
 K=\lfloor(1-\delta/(4\mu))m\rfloor,\qquad n=\lfloor m/\mu\rfloor .
$$
Take r sufficiently small in terms of $\delta$. Since
$(\log_2\rho_r)'|_{r=0}=-\mu$, one has $\mathbb E |Z_J|^r\ll_\delta1$.
Apply (3) at J, capping by one. Since $K-J$ is proportional to m,
$$
 A_d(K)\ll_\delta m^{-1/2}+
        \mathbb E\min(1,s_J/\sqrt m)\ll_\delta A_d(n).              \tag{4}
$$
The last inequality uses the two lower bounds just proved.
In particular a conditional $o(1)$ error on the surviving K-bit
prefixes is enough. An unconditional $o(1)$ error need not suffice.

## 2. Looking only at the surviving prefixes

Write $x=2^K v+l$, $0\le l<2^K$. The total variation cost of
using a uniform l is $O(2^K/X)$. For each arm write the exact
affine expression at K as
$$
       y_i=3^{q_i}2^{-K}(x+d_i)+\beta_i,\qquad(d_1,d_2)=(0,d).
$$
On a uniform prefix each $q_i$ is binomial $(K,1/2)$ and
$\mathbb E\beta_i=K/4$, since the parity bits on one arm are
independent fair bits and the expected multiplier is one. Thus
we can discard
$$
       |q_i-K/2|>\sqrt m\log m\quad\text{or}\quad \beta_i>m^4
$$
at cost $o(m^{-1/2})$, before restricting to survivors.
Neither path can encounter a color defect up to date K because
$X2^{-K}$ grows as a positive power of X.

Order the two states with the smaller grade $q_*$ first. Conditional
on l they are exactly
$$
                z=3^{q_*}v+c,\qquad 3^s z+D,
             \qquad s=|q_1-q_2|.
$$
The offset has magnitude $O(3^s(1+m^4))$, since the initial
shift contributes at most
$3^{q_*}2^{-K} d=2^{-\delta m\,3/4+o(m)}$ in normalized units.
Write $M=m-K+\gamma q_*$ where $\gamma=\log_2 3$. Then
$z\asymp2^M$, $3^{q_*}\#\{v\}\asymp2^M$ and
$M=m-\mu K+O(\sqrt m\log m)$. The hypotheses of GRIDS apply,
with the quotient length a positive power of $2^M$.
On each counted survivor, for distinct colors a,b in the
original order, their conditional probability is
$$
     p_a p_b\,\operatorname{erf}(s/\sqrt{n-K})+o(1).               \tag{5}
$$
Changing $M/\mu$ to $n-K$ causes $o(1)$ uniformly, by their
ratio tending to one and boundedness of $x\operatorname{erf}'(x)$.
For unequal colors with no ordering specified use
$1-\sum p_a^2$. A prefix already absorbed has zero probability
of any color disagreement.

For the **same** prefix under Haar continuation the conditional
probability of counted nonmerger through n is
$$
                       \operatorname{erf}(s/\sqrt{n-K})+o(1).       \tag{6}
$$
For bounded $s/\sqrt m$ use the short-tape proof in
[PR 212](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md).
The initial offset is $\exp(o(m))$ in the sense
$\log(2+|D|)=o(m)$. In the Haar model accidental equal states
at unequal counts have probability zero by their distinct affine
slopes. Equivalently use the canonical absorption comparison in
[PR 214](https://github.com/GettysburgResearch/collatz/blob/1e0fb541d2439dcb2d7162cce6462405b66e1b47/research/astra-critical-rigidity-20261128/literature/ORDINARY_AFFINE_INTERVAL_PROFILE.md).
For $s/\sqrt m\to\infty$ even reaching level zero has probability
$o(1)$ by the maximal bound for the padded jump walk.
Both (5) and (6) are uniform by taking subsequences. Subtract
the two with the stated constant factor, multiply by prefix
probabilities, and sum. By (4) the error is $o(A_d(n))$,
including the two discarded sets. This proves (1).

For example [PR 231, DISPLACEMENT](https://github.com/GettysburgResearch/collatz/blob/73608c4b33c5d8ff533a2395225033d3d37ba054/research/ordinary-descent-20261212/synchronization/DISPLACEMENT.md)
gives the typical and maximal Haar tail at all dates. If
$D\to\infty$ and $2D\le X^{\mu-\delta}$, the probability of
different components, for all but $o(D)$ shifts in $[D,2D)$
and also at its maximum on those shifts including the exceptions,
is
$$
      \left(1-\sum_Cp_C^2+o(1)\right)
                 \frac2\pi\arcsin\sqrt{\frac{\log D}{\log X}} .
$$
The coefficient may vanish. Individual exceptional shifts can
have a different binary tail.

## 3. The fixed-offset constant

Write $s_i=|Q_i(w+d)-Q_i(w)|$. The drift of $s_i$ is the
indicator of a jump out of zero. Thus $\mathbb E s_i$ increases
weakly, eventually reaching at least one. Each step of its
second moment costs at most $\Pr(\sigma_d>i)$. The growing-shift
estimate gives, for $B_d=\sqrt{1+\log(1+d)}$,
$$
        \mathbb E s_i^2\ll B_d\sqrt i,\qquad
        \mathbb E s_i\le
          (\mathbb E s_i^2\Pr(\sigma_d>i))^{1/2}\ll B_d.          \tag{7}
$$
This proves existence and the stated bounds for H. It also
identifies H as the expected total number of jumps from zero.

For clarity, at fixed d the following argument identifies the
constant without requiring a relative Brownian approximation
at initial gap one. Start with total deadline n, and cut at
$j=\lfloor\epsilon n\rfloor$ for a fixed $0<\epsilon<1/2$.
For offsets with $|Z_j|\le n^4$ and $s_j\le\sqrt n\log n$,
(6) applies with j in place of K. The complement costs
$o_d(n^{-1/2})$ by the half-moment bound and the bounded martingale
increments of the signed gap. Multiply the uniform $o(1)$ error
by $A_d(j)=O_{d,\epsilon}(n^{-1/2})$. Since
$\operatorname{erf}(z)=2z/\sqrt\pi+O(z^2)$ for every $z\ge0$,
(7) gives
$$
 \sqrt n A_d(n)=\frac{2\mathbb E s_j}{\sqrt{\pi(1-j/n)}}
                          +O(B_d\sqrt\epsilon)+o_{d,\epsilon}(1).
$$
First send n to infinity and then $\epsilon$ to zero.
This proves (2).

For any fixed d a counted failure at the binary deadline
$\lfloor m\rfloor$ is necessary for different **components**.
The Haar fraction at that deadline is exactly the ordinary
fraction on a complete binary octave $X=2^m$ with m integral.
Thus the fraction of these binary failures which are genuine
distinct components tends to
$$
                         \sqrt\mu\,\left(1-\sum_Cp_C^2\right).
$$
Here counted merger allows no mismatch in the two clocks.
Different components forbid even an eventual meeting with
different clocks.
