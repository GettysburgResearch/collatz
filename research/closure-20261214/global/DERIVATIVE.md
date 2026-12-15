# A right derivative at one specified point

**Proposed written theorem with the stated analytic inputs.**
Use the primitive profile constants $G_r$ and define on the
circle
$$
   V(x)=\sum_{(r,6)=1}\frac{G_r}{2\pi i r} e^{2\pi i r x},
                  \qquad W(x)=V(x)+\tfrac12 V(2x).
$$
These are continuous real functions by [SYNTHESIS §1](SYNTHESIS.md).
Then
$$
 \boxed{\begin{aligned}
 &\text{Every positive integer reaches one}\\
 &\qquad\Longleftrightarrow\quad W'(0+)\ \text{exists finitely}\\
 &\qquad\Longleftrightarrow\quad W(x)-W(0)=o(x)
                                            \quad(x\downarrow0).
 \end{aligned}}                                                     \tag{1}
$$
In the convergence case the tangent of V itself is allowed
to alternate with the binary scale. In case of any failure,
even averaged tangents of W have a nonlinear term on **every**
right-hand open interval. These quotients stay bounded. This is
a different regularity question from [PR 237, SIGNED][S], where
the sum over powers of three accumulates logarithmic divergence.
We do not prove existence of the derivative.

The inputs are [SYNTHESIS §1](SYNTHESIS.md),
[RESPONSE](../trits/RESPONSE.md), the compact grid comparison
of [EXTRA §3][E], [NOMINAL (1)][N] in its invariant form
[HARMONICS][H], and [WAVELETS (1)](../trits/WAVELETS.md),
including their dependencies. The key point for (1) is
that the **unsigned** interval response has an exact bounded
description after a boundary term is kept. Discarding that term
would give an incorrect tangent even for a constant invariant
label.

## 1. A countably additive test for every interval slope

Use the shortcut T on positive rationals of denominator a power
of three, with parity at two. Write $g_i(x)=(-1)^{T^i x}$ for
the parity sign, $M_i=3\cdot2^{i+1}$, and for integers $a\ge0$
put
$$
             S_i(a)=M_i[V((a+1)/M_i)-V(a/M_i)].
$$
There exists a real signed measure $\mathcal S_a$ on these
positive rationals with
$$
   \boxed{\displaystyle
             S_i(a)=\mathcal S_a(g_i),\qquad
                \|\mathcal S_a\|\ll 1+\log(1+a)}                 \tag{2}
$$
for all $i\ge0$. The norm is sum of absolute masses. Its value
on any bounded invariant mark F, extended to the rational inputs
by first landing, is
$$
  \boxed{\displaystyle
      \mathcal S_a(F)=b_F+Q_F(a+1)-Q_F(a),\qquad
         Q_F(t)=tP_F(\log_2 t),\quad Q_F(0)=0.}                    \tag{3}
$$
Here $P_F$ is the one-periodic nominal trit profile of
[HARMONICS][H], $b_F=\pi(F)$ is the stationary mean on odd
integers with weights $2f(y)$, and f is the real stationary
density. In particular the total mass of $\mathcal S_a$ is one.

### The measure

Use $\chi,\chi_2,p_b$ and the density f from
[RESPONSE §1](../trits/RESPONSE.md). Put
$$
   u_{r,b}=\int_{(b-1)/3^r}^{b/3^r} f(t)\,dt
                       \quad(r\ge0,\ b\in\mathbb Z)
$$
so $u_{r,b}=0$ for $b\le0$. For any bounded g set
$$
 \begin{split}
 A_r(g)&=\sum_{m\ge1}u_{r,m-a}\,g(m/3^r),\\
 E_r(g)&=\sum_{m\ge1}(3u_{r,3m-a}-u_{r-1,m-a})\,g(m/3^{r-1})
                                                    \quad(r\ge1),\\
 D_l(g)&=\tfrac12\sum_{b\ge1}p_b\,2^{-l}
               \sum_{0\le j<2^l}\chi_2(y)\,g(T^l y),
           \qquad y=2^l a+b+j\quad(l\ge0),\\
 \mathcal S_a(g)&= A_0(g)+\sum_{r\ge1} E_r(g)+\sum_{l\ge0}D_l(g).
 \end{split}                                                       \tag{4}
$$
Each term uses the same a. For $E_r$, use
$u_{r-1,m-a}=\sum_{j=0}^2 u_{r,3m-3a-j}$ and disjointness of
the intervals to bound its norm by
$$
          3\sup_{|v|\le (2a+2)/3^r}
                           \|f(\cdot+v)-f\|_1 .
$$
Thus $r\le 2\log_3(2a+2)$ costs $O(1+\log(1+a))$ and the
remaining norms decrease faster than any inverse power of r by
[RESPONSE (5)](../trits/RESPONSE.md). The $D_l$ terms have
norm $O_A((1+l)^{-A})$ by [SLIDING (2)][L], uniformly in a.
For this bound combine atoms at equal endpoints before taking
absolute values. These estimates give the norm assertion.

### The interval limit

For $d\ge1$, $h=2d$, $H=2^h$ and $b_d=2^{-h}\binom hd$ consider
$$
       I_d(g,a)=\frac1{H b_d}\sum_{0\le v<H}
             \chi(m)g(T^h(m/3^d)),\qquad m=aH+v .
$$
Omit $m=0$ if it occurs. On $g_i$ this changes the Fourier
calculation by at most $2/(H b_d)$ if one extends $T(0)=0$.
The proof of [SYNTHESIS (3)](SYNTHESIS.md) replacing $\psi$
by $\mathbf1_{[0,1)}$ therefore gives
$$
                        I_d(g_i,a)\longrightarrow S_i(a)          \tag{5}
$$
for each fixed i and a. Indeed the finite weight still has
the $O_i(1/|r|)$ bound and the limiting multiplier is
$\int_0^1 e^{2\pi i r t/M_i}\,dt$.

We compute the limit on both $g_i$ and invariant F. For
$Q_h\ge d$ use [RESPONSE §4](../trits/RESPONSE.md) without
the binary sign. If the d-th odd step occurs at date $h-l$,
the same conditional j block gives exactly the unsigned test
of $D_l$ above. Its conditional norm has the same rapid bound
by SLIDING on the whole block. For fixed l the normalized
count probability tends to $1/2$ and the ceiling cell has
limiting density $f_+(t)=\tfrac23 f((2t-1)/3)$ as there.
Dominated convergence gives $\sum_l D_l(g)$ for every fixed g.

For $Q_h=d-r<d$ the calculation in [RESPONSE §3](../trits/RESPONSE.md)
replaces the finite intercept by R with exponentially small total
error. At $a=0$ the omitted all-zero word has probability
$2^{-h}$. The resulting contribution at r is the integral with
density $p^*_{h,d-r}(t)/b_d$ of
$$
       J_r(t)=\chi(a+\lceil 3^r t\rceil)
                   g((a+\lceil3^r t\rceil)/3^r),\quad t>0,
$$
where $p^*$ is the count-marked density in RESPONSE. At fixed
r the limit is
$$
      L_r(g)=\int J_r(t) f(t)\,dt
              =A_{r-1}(g)-A_r(g)+E_r(g).                          \tag{6}
$$
For the identity write out the divisible terms as
$3\sum_m u_{r,3m-a}g(m/3^{r-1})$.


### The boundary at large r

For all $|g|\le1$, uniformly for fixed a,
$$
        I_d(g,a)=\mathcal S_a(g)
                  -\sum_{r=1}^d (v_r-v_{r+1}) A_r(g)+o(1),
        \qquad v_r=2^{-h}\binom{h}{d-r}/b_d .                     \tag{7}
$$
In particular $v_{d+1}=0$. We give the norm estimate that
permits telescoping a moving count. Write $\Delta$ for the
adjacent difference in count k and $K_h(k)=2^{-h}\binom hk$
with zero extension. Then
$$
          \sum_k\|\Delta(p^*_{h,k}-K_h(k)f)\|_1\ll h^{-1}.        \tag{8}
$$
Indeed use the representation in [BRIDGE §1](../trits/BRIDGE.md)
of the un-differenced error as a sum of $K_{h-j}*E_j^*$
for $1\le j\le h$, convolving in count. The error $E_j^*$
there has count sum zero, is supported in $[0,j]$, and its
sum norm decreases faster than every inverse power of j.
A translate of $\Delta K_{h-j}$ by at most j differs from
the original in sum norm by $O(j/(1+h-j))$. To see this,
$\|\Delta^2 K_m\|_1\ll(1+m)^{-1}$ by splitting m in half
and convolving the two first differences, each of sum norm
twice the largest atom. Subtract the common translate and
sum to get (8).

Write $f_r=p^*_{h,d-r}/b_d$ for $1\le r\le d$ and
$f_{d+1}=0$. In (6) and (4) denote dependence on the
density by a superscript. The identity in (6) holds for
each $f_r$ in place of f. On summing, the part with A is
$$
               A_0^{f_1}(g)
                   -\sum_{r=1}^d A_r^{f_r-f_{r+1}}(g).
$$
The first term tends to $A_0^f(g)$ by [RESPONSE (4)](../trits/RESPONSE.md).
By (8) replacing the differences in this sum by
$(v_r-v_{r+1})f$ costs $O(1/(h b_d))$. For the $E_r$ part,
through $d^{1/8}$ use RESPONSE (4) to replace $f_r$ by
$v_r f$ with total cost $O(d^{-3/8})$. Beyond this point
the translation bound [RESPONSE (5)](../trits/RESPONSE.md)
in the norm estimate following (4) above costs less than
every inverse power of d, even after normalization.
Use $v_r\le1$ and $v_r\to1$ at each fixed r to sum the
$E_r$ series. Including the already computed $D_l$ proves (7).

The weights $v_r-v_{r+1}$ are nonnegative with sum tending
to one and each fixed weight tending to zero. For $g_i$
we have $A_r(g_i)\to0$. Indeed the sampled mark in $A_r$
as a function of $\lceil3^rt\rceil$ has mean zero over
its period $2^{i+1}$ by the parity dictionary. Average
over shifts by $j/3^r$ for $0\le j<2^{i+1}$ and use
translation continuity of f in $L^1$ with i fixed. Thus
(7) and (5) give (2).

For invariant F we have $A_r(F)\to b_F$. On a fixed positive
interval this follows from [EXTRA §3][E] by differences of
initial intervals, using its nominal compact comparison,
including initial even factors. In more detail, on odd
numerators with upper cutoff $3^r Y$ for any fixed $Y>0$,
the nominal odd terminal tends in sum norm to $\pi$.
The mark is unchanged by all odd steps. On the class with
exactly k initial halvings use $Y/2^k$ and sum by the
geometric tail. Shifting the numerator by a fixed a has
negligible cost in the unweighted interval average. This
proves the assertion for the integral with any step density
of bounded support, hence for f by $L^1$ approximation.
On the other hand [NOMINAL (1)][N] in its invariant form
[HARMONICS][H] gives
$$
       I_d(F,a)\longrightarrow Q_F(a+1)-Q_F(a)
$$
by subtracting the two initial intervals (using zero at zero)
as in [RESPONSE §5](../trits/RESPONSE.md). Invariance extends
through the rational steps by the definition of the extension.
Comparing with (7) proves (3).

## 2. Tangents on the positive side

Define the rescalings
$$
   V_i(t)=M_i[V(t/M_i)-V(0)],\qquad
   W_i(t)=M_i[W(t/M_i)-W(0)]=V_i(t)+V_{i-1}(t)\quad(i\ge1).
$$
They form locally bounded equicontinuous families on $[0,\infty)$.
Indeed on every interval $[a/2^k,(a+1)/2^k]$ with $a,k\ge0$
integers, the secant slope of $V_i$ is $S_{i+k}(a)$.
On any fixed compact interval the bound in (2) is therefore
$O(1+k)$ with a constant depending on the compact interval.
The piecewise linear approximations at levels k and $k+1$
differ by $O((1+k)2^{-k})$, summable, and all functions
vanish at zero. This also gives a uniform local modulus
$O(\delta\log(2/\delta))$ for $0<\delta\le1$.

If every positive integer reaches one, the same holds at
all positive rationals in (2). Indeed a positive rational of
denominator $3^r$ has infinitely many odd departures, since
indefinite halving is impossible. Each odd departure lowers
a positive reduced denominator exponent by one. Consequently
$g_i+g_{i-1}\to0$ pointwise by alternation on $\{1,2\}$.
By the finite norm in (2) every fixed dyadic secant slope
of $W_i$ tends to zero. Hence $W_i\to0$ locally uniformly.
Taking $1\le M_i x\le2$ proves the last line of (1).

For the converse, let $N\to\infty$ along any sequence. By
countability extract a subsequence with
$$
                 \frac1N\sum_{i=1}^N g_i \to F
$$
on all positive rationals of the specified form. Then F is
invariant by shifting the sum, vanishes on the standard
component and is bounded above by a strictly negative
constant on every failing orbit. In fact all its ordinary
states are at least three, so with q odd steps among the
first k one has $3\le T^k x\le (10/3)^q2^{-k}x$ on a
failing integer x. Hence
$F(x)\le1-2/\log_2(10/3)<0$.

Along this subsequence, locally uniformly for $t\ge0$,
$$
       \boxed{\displaystyle
             \frac1N\sum_{i=1}^N W_i(t)
                       \longrightarrow 2(b_F t+Q_F(t)).}          \tag{9}
$$
Indeed for every fixed dyadic interval as above the limiting
secant slope on the left is $2\mathcal S_a(F)$ by (2),
since shifting the summation by any fixed integer has no
effect. This is the secant slope of the right side by (3)
and $Q_F(2t)=2Q_F(t)$. Use the common value at zero and
equicontinuity.

If there is any failure, F has positive ordinary variance by
the positive component densities in [WINDOW §3](../trits/WINDOW.md).
By [WAVELETS (1)–(2)](../trits/WAVELETS.md) its profile $P_F$
cannot be $C^1$ on any open arc. Thus the right side of
(9) cannot be affine on any nonempty open subinterval of
$(0,\infty)$. A finite right derivative of W at zero would
give a linear function on every such interval, a contradiction.
This proves (1). In fact on any fixed nondegenerate compact
interval of positive t the Cesàro means in (9) then stay at
positive distance in supremum norm from the space of affine
functions, by this same subsequence argument.

The sign of the logarithmic mean is also fixed. Writing $p_F$
for the ordinary mean, [HARMONICS][H] gives
$$
       \int_0^1 (b_F+P_F(u))\,du=(1-\mu)b_F+\mu p_F,
                       \quad \mu=1-\tfrac12\log_2 3 .
$$
Both means on the right are strictly negative in the failure
case, uniformly in the chosen subsequence by a single failing
component. Thus even a zero upper limit for the means of
$\int_0^1 W_i(2^u)2^{-u}\,du$ averaged through N would
suffice. This final scalar test does not require the local
recovery theorem.

See [check_derivative.py](check_derivative.py) for exact
finite tests of the boundary and finite-count identities.

[S]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/SIGNED.md
[E]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/EXTRA.md
[N]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/NOMINAL.md
[H]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/HARMONICS.md
[L]: https://github.com/GettysburgResearch/collatz/blob/4aa2f2c275852dd43417bb4ea2a76965d7a806ca/research/coordinates-20261212/backward/SLIDING.md

