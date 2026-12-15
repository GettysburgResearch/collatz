# Sharp Catalan counts at every trit target

**Proposed written theorem.** The incoming edge count in [ANCHORS](ANCHORS.md) has a uniform asymptotic at each target, with a continuous density bounded away from zero on the units. In particular there are predecessors of every sufficiently large duration at every positive unit target. The estimate holds also if one prescribes the predecessor in a polynomially growing trit modulus.

The input is [SWAPS](SWAPS.md), using the Fourier pairing estimate in [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c0/research/dual-trace-20261213/labels/WHITE_EPOCHS.md). This argument is independent of the coupling in [LADDER](LADDER.md). The trit cancellation here keeps an exact absorbing boundary at zero.

Write $\operatorname{Cat}_n=\binom{2n}n/(n+1)$. For $z=4v-1$ and each $k\ge0$ with $3^k\le n^B$, uniformly in v and b, the number of edges $w\to v$ of duration $n+1$ with $4w-1\equiv b\bmod 3^k$ is
$$
    \boxed{\qquad \frac{\operatorname{Cat}_n}{3^{n+1+k}}
                      \big(c(z)+O_B(n^{-1})\big).\qquad}             \tag{1}
$$
Here $c$ is a continuous function on the trits, of Haar integral one, bounded above and below by positive multiples of the unit indicator. It is unrelated to the integer exponent in BUFFER. Its oscillation on a cylinder of depth l is $O_A((1+l)^{-A})$ for every A.

## 1. Operators

Read inverse shortcut bits from $z\in\mathbf Z_3$ as in LADDER. A zero goes to $2z$, a one to $(2z-1)/3$ when legal. For a word w of t bits and $Q_t$ ones put $A_w=3^{Q_t}2^{-t}$ and write $z_w$ for its endpoint. Let $R_j=2Q_j-j$ on prefixes, including $R_0=0$. Use only legal words. Put
$$
     S_t(z)=\sum_{|w|=t} A_w\,{\bf1}_{\max_{j\le t}R_j\le0}.
$$
On continuous functions on the trits write
$$
   Dg(z)=\tfrac12 g(2z),\qquad
   Ug(z)=\tfrac32{\bf1}_{z\equiv2\bmod3}g((2z-1)/3).
$$
Let $K_t g(z)$ sum $A_w g(z_w)$ over first visits of R to $+1$ at t. Define
$$
                    K=\sum_{t\ge1}K_t,\qquad L=D(I+K).
$$
We prove
$$
 \begin{split}
          S_t(z)&=c(z)\sqrt{2/(\pi t)}+O(t^{-3/2}),\\
          K_{2n+1}1(z)&=\frac{\operatorname{Cat}_n}{2\cdot 4^n}
                                    (c(z)+O(n^{-1})),\\
          I-D-U&=(I-L)(I-K),\qquad Lc=c.                              \tag{2}
 \end{split}
$$
Since $K_{2n}=0$, the series for K converges in operator norm. This includes the slope exponent one where the elementary tail argument in ANCHORS stops. The identity $KH=H$ at positive targets in LADDER concerns a different, potentially unbounded function H.

## 2. An exact binomial recurrence with a rapidly decaying error

Let $P_t(d;z)$ be the mass counted by $S_t$ with $R_t=-d$, $d\ge0$. Write $P_0(d)={\bf1}_{d=0}$ and set $P_t(-1)=0$. Define
$$
       I_t(d;z)=\frac12\sum_{\substack{|w|=t,\ \max R\le0\\ R_t=-d}}
                         A_w\big(3{\bf1}_{z_w\equiv2\bmod3}-1\big).
$$
Appending each of the two bits gives
$$
 \begin{split}
   P_{t+1}(d)&=\tfrac12(P_t(d-1)+P_t(d+1))+I_t(d+1),\\
   K_{t+1}1&=\tfrac12P_t(0)+I_t(0).                                   \tag{3}
 \end{split}
$$
We claim for every A that
$$
                   \sum_{d\ge0}\|I_t(d)\|_\infty
                            \ll_A(1+t)^{-A}.                          \tag{4}
$$
The same bound holds for any mean-zero mark of absolute value at most one on the last state $z_w\bmod 3^k$, with $k\le C\log(2+t)$ and constants also depending on C.

Fix a cell t,d with $q=(t-d)/2$ integral. Use a positive integer representative y of z modulo $3^{t+k}$, which preserves every constraint and last-state residue. Each positive source x has weight $1/R$ with $R=2^t/3^q\ge(2/\sqrt3)^t$. On every surviving prefix of length j the affine multiplier is at most $(\sqrt3/2)^j$. Hence the intercept $\beta_w$ in $y=\beta_w+x/R$ is at most $C_0=1/(2(1-\sqrt3/2))$. All sources are contained in the positive part of the interval $[R(y-C_0),Ry]$.

Read such a path in the forward direction, with $q_i(x)$ counting its odd steps. The condition on inverse prefixes is exactly
$$
                   2q_i(x)-i\ge-d\qquad(0\le i\le t),
$$
since the total is $-d$. Take $\ell=\lfloor t/10\rfloor$. Beyond $\ell$ the rest of this test and the full endpoint and odd count are determined by $(q_\ell(x),T^\ell x)$. Partition the enclosing interval into pieces of length $2^\ell$ and a remainder shorter than that. Apply SWAPS (1) to each full piece. After division by R the remainder costs $O(2^\ell/R)$, exponentially small. Each physical source determines a unique path, so this proves the asserted estimate on the cell. Sum over d, increasing the power to absorb the factor $t+1$.

## 3. Survival and first arrival

Write $p_m(j)=2^{-m}\binom{m}{(m+j)/2}$, interpreted as zero outside the allowed indices. For a fair walk starting at deficit $d-1\ge0$ and killed on reaching deficit $-1$, its survival probability and its mass at zero at time m are respectively
$$
    s_m(d)=\sum_{-d<j\le d}p_m(j),\qquad
    b_m(d)=p_m(d-1)-p_m(d+1).
$$
These are the reflection principle. Iterating (3) gives
$$
 \begin{split}
    S_t&=s_t(1)+\sum_{u<t}\sum_{d\ge1} I_u(d)s_{t-u-1}(d),\\
    P_t(0)&=b_t(1)+\sum_{u<t}\sum_{d\ge1} I_u(d)b_{t-u-1}(d).
 \end{split}                                                         \tag{5}
$$
Set
$$
                   c(z)=1+\sum_{u\ge0}\sum_{d\ge1} d I_u(d;z).
$$
This series is uniformly convergent by (4) since $d\le u$. Each error at time u uses at most $u+1$ trits. Thus c has the oscillation bound stated above.

For $u\le t/2$ and $m=t-u-1$, the elementary estimates needed in the respective sums are
$$
 \begin{split}
    s_m(d)&=d\sqrt{2/(\pi t)}
           +O\!\left(d(1+u+d^2)t^{-3/2}\right),\\
    b_m(d)&=2d\sqrt{2/\pi}\ t^{-3/2}
           +O\!\left(d(1+u+d^2)t^{-5/2}\right).
 \end{split}                                                         \tag{6}
$$
For the second line take t even and $d\equiv u\bmod2$, as required by $I_u(d)$. Indeed the central binomial formula gives $p_m(j)=\sqrt{2/(\pi t)}+O((1+u+j^2)t^{-3/2})$ for $j\equiv m\bmod2$. One can use the central estimate and telescope the differences $p_m(j)-p_m(j+2)\ll (1+j)m^{-3/2}$ for $j\ge0$. The first line sums d terms. For the second use $b_m(d)=2d\,p_m(d-1)/(m+d+1)$. The initial terms in (5) have the corresponding estimates with $m=t$ and $d=1$.

By (4), the portion $u>t/2$ and the tails of the series for c cost arbitrarily small powers of t. All summed errors in (6) have the displayed orders without the polynomial factors. This proves the first line of (2) and, for $t=2n$,
$$
                        P_{2n}(0)=\frac{c}{\sqrt\pi\, n^{3/2}}
                                                +O(n^{-5/2}).
$$
Use (3) and Stirling to obtain the second line of (2).

More precisely for any g of supremum at most one depending on k trits with $k\le C\log(2+n)$, writing m for Haar probability,
$$
               K_{2n+1}g=\tfrac12 P_{2n}(0)\int g\,dm
                               +O_{A,C}((1+n)^{-A})                 \tag{7}
$$
for every A. Apply the marked version of (4) at $d=0$ with the centered last-state test $3{\bf1}_{x\equiv2\bmod3}g((2x-1)/3)-\int g\,dm$, divided by four. Its mean is zero by Haar substitution.

For $z=4v-1$ the first-passage words on $2n+1$ bits correspond exactly to the incoming edges of duration $n+1$ in ANCHORS. Indeed in forward order they have total surplus one and all nonempty prefixes have positive surplus. The source is odd with first gap one, and the endpoint is odd. Their common raw weight is $3^{n+1}/2^{2n+1}$. In (7) take g to be the indicator of a class modulo $3^k$ and use an arbitrarily large A to absorb its reciprocal density. This proves (1).

## 4. Positivity and the complementary operator

Haar integration gives each formal word weight $2^{-t}$ since its legal target set has measure $3^{-Q_t}$. Thus $\int S_t\,dm=s_t(1)$ and $\int c\,dm=1$. Also $c\ge0$ by the survival formula. At a trit nonunit only the all-zero word is legal, giving $S_t=2^{-t}$ and $c=0$.

A first passage either consists of one inverse odd step, or begins with an inverse even step followed by two successive first passages of one level each. This gives $K=U+DK^2$ with norm-convergent sums. Expansion now gives the factorization in (2).

A surviving history of positive length must begin with an inverse even step. Its remaining history either stays below level one relative to its new start, or visits that level for the first time and thereafter stays below the next level. Consequently
$$
                    S_{n+1}=D S_n+\sum_{t=1}^{n} D K_t S_{n-t}.
$$
Multiply by $\sqrt{\pi n/2}$. The terms at $t\le n/2$ pass to the limit by the norm bound $\|K_t\|_\infty\ll (1+t)^{-3/2}$ and (2). The rest costs $O(\sqrt n\, n^{-3/2}\sum_{j\le n/2}(1+j)^{-1/2})=O(n^{-1/2})$. This proves $Lc=c$, or equivalently
$$
                           Kc(z)=2c(z/2)-c(z).
$$
Division by two here takes place in the trits.

If c vanished at a unit z then $c(z)\ge c(2z)/2$ would force vanishing along the entire doubling orbit. Powers of two run through every unit class modulo every power of three, since $v_3(4^j-1)=1+v_3(j)$ by cubing. Continuity would give zero on all units, contradicting the integral. Compactness gives the claimed uniform lower bound.

## 5. The integer meaning

The operator L uses either a single inverse even step or such a step followed by an inverse first passage. In forward order the second type has total surplus zero and every nonempty proper prefix has positive surplus. Therefore L is the weighted inverse operator for the *first* nonpositive forward surplus, with multiplier $3^{Q_t}/2^t$. At even starts it goes directly to the half. At odd starts above one a return uses an equal positive number j of odd and even bits. If any step reaches one the final state after the last even step is one. Otherwise every odd departure is at least three and the output is at most $(5/6)^j$ times the input. At one the return is to one with multiplier $3/4$.

The missing starts have every positive-time surplus strictly positive. On odd starts the minimum surplus within each gap is attained at its endpoint, so the missing starts are precisely the true anchors of ANCHORS. These may occur even on convergent trajectories. For example 27 reaches one with surplus 12 and every nonempty prefix has positive surplus. Such a starting point has only finitely many anchors. A failure instead supplies an infinite path in the anchor graph as proved in ANCHORS.

Thus (2) supplies a bounded positive inverse density on the units for the descending relation. Its weights do not directly give a summable certificate on the anchor graph.

## Replay

Run [ballot.py](ballot.py) under Python 3.11 or later. It verifies paired-swap invariance, the split of the mark, the killed and reflection recurrences and the finite descending decomposition. The analytic estimates are separate.
