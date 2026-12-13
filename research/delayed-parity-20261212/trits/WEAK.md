# Signed harmonic functions at the weak second moment

**PROPOSED written theorem.** This sharpens
[GRAM](GRAM.md) using the elementary weak first moment
argument of [GREEN §2](GREEN.md) and the split estimate
[MIXED §3](MIXED.md). It uses those notes' stated inputs,
including [PR 230, SPLIT][S] through MIXED.
Use the same fair operators K,P, the positive operators
$Q=P K-I$, $B_r=P^r QK^r$, and
$A=\lim_n P^n K^n$ on mean-zero trit functions. All
statements concern Haar equivalence classes.

## 1. Results

For f in a trit difference space $E_l$ of GRAM, $l\ge1$,
and $|\zeta|=1$, recall
$$
         H_\zeta(f)=\sum_{j\ge0}\zeta^j A K^j f,\qquad
         P H_\zeta(f)=\zeta H_\zeta(f)+P A f .
$$
Then
$$
 \boxed{\displaystyle
  \sum_{j\ge0}|K^j f|+
         \sum_{r,j\ge0}|B_r K^j f|\ \in\ L^{2,\infty}(m) .}      \tag{1}
$$
In fact the part of the double sum with $r\ge n$ has
weak norm $O_{f,N}((1+n)^{-N})$ for every N.
Consequently all the infinite-dimensional unit eigenspaces
constructed in GRAM can be taken in **weak** $L^2$,
including the stated projection rank bound. Whenever
$A f\ne0$,
$$
          \boxed{\displaystyle
              m\{|H_\zeta(f)|>x\}\asymp_{f} x^{-2}
                                  \qquad(x\to\infty) .}          \tag{2}
$$
For the centered solution H of [GRAM (1)](GRAM.md) we obtain
$$
  \|P^n D-J_n-H\|_{2,\infty}\ll_N(1+n)^{-N},\qquad
  m\{H<-x\}\ll_N x^{-N},\qquad
  m\{H>x\}\asymp x^{-2}\quad(x\ge1).                             \tag{3}
$$
Here $D=\lim K^n1$ and $J_n=\int(K^n1)^2$. We have not
classified arbitrary eigenfunctions at this weak endpoint.

## 2. An integrable source for a square majorant

Use $a_g=3\cdot2^{-g}$ and the affine notation of MIXED.
Write $a_w$ for the product on w. In this note L denotes
the transfer of [GREEN](GREEN.md) at bias $3/4$. In
particular
$$
        L h=\sum_g a_g^2 \mathbf1_{B_g} h(F_g^{-1}\cdot),
        \qquad R h=\sum_{j\ge0} L^j h .
$$
Write $W_j=K^j1$ as before, $Z_n=\sum_{i\ge n}|K^i f|$,
allowing any fixed mean-zero cylinder f for now.
By [MIXED (1)](MIXED.md), the 1-norm of $Z_n$ decays
rapidly. The same holds for
$$
                    \int Z_n Q Z_n\ll_{f,N}(1+n)^{-N} .          \tag{4}
$$
Indeed for the pair $i\le j$ use $|K^i f|\le\|f\|_\infty W_i$
and [MIXED (5)](MIXED.md) at index j, then sum. Interchange
the roles for $i>j$ by symmetry.

For a nonnegative function U put
$C(U)=\sum_{g\ne h} C_g U\, C_h U$ with the operators of
MIXED, so $(K U)^2=L(U^2)+C(U)$ and
$\int C(U)=\int U Q U$. Put
$$
          G=|f|^2+2|f|K Z_0+C(Z_0)\in L^1 .
$$
We have
$$
                 Z_0^2\le R G ,
        \qquad Z_{n+1}^2\le L Z_n^2+C(Z_n).                      \tag{5}
$$
Use $Z_{n+1}\le K Z_n$ for the second. For the first
apply the same estimate including the initial term $|f|$
to finite sums through i. Their squares are bounded by
G plus L applied to the preceding square, so iterate and
increase i. Hence $Z_0\in L^{2,\infty}$ by GREEN (1).

We need the weak first moment of the later squares on sets
where the fair density is moderate. Put $l_r=\lfloor r/2\rfloor$
and for $b\ge1$ let
$$
                  E=\{W_{l_r}\le b,\ QW_r\le b\}.
$$
This is a union of depth-r trit cells. Given any fixed
$M>0$, take $b=(1+r)^M$. Then
$$
                   \|\mathbf1_E Z_r^2\|_{1,\infty}
                                 \ll_{M,f,N}(1+r)^{-N}           \tag{6}
$$
for all N. We use $\|U\|_{1,\infty}=\sup_x x m\{|U|>x\}$.
Indeed iterating (5) through $l_r$ steps bounds $Z_r^2$
by $L^{l_r}Z_0^2$ plus an error of rapidly small 1-norm,
by (4). For the first term use the local estimate in the
proof of [GREEN (4)](GREEN.md). More explicitly, on a
union A of l-trit cells and for U of finite weak first
moment, it gives
$$
              \|\mathbf1_A L^l U\|_{1,\infty}
                  \le C\|U\|_{1,\infty}\mu(A)^\delta
$$
for some $\delta>0$, where $\mu$ is the biased law at $3/4$.
Here there are no early terms, so the estimate holds for
the entire weak norm. Take $A=\{W_{l_r}\le b\}$. Under
$\mu$ the cylinder of the sampled word w through $l_r$
gaps has $W_{l_r}\ge a_w$. Since $\log a_w$ has strictly
positive mean per gap under this bias, the probability
of $a_w\le(1+r)^M$ is exponentially small for large r.
This proves (6).

## 3. Sending the estimates back through P

We claim for every N that
$$
           \|P^r Q Z_r\|_{2,\infty}
                        \ll_{f,N}(1+r)^{-N}.                    \tag{7}
$$
This will imply (1) since
$\sum_j |B_r K^j f|\le P^r Q Z_r$, and weak $L^2$ has
the equivalent norm $\sup_A m(A)^{-1/2}\int_A |h|$.

First, $Q$ is a positive sum of composition operators by
affine isometries of $\mathbb Z_3$. In the distinct-letter
part of $P K$, the pair g,h contributes only when g and h
have the same parity, and has weight $2^{-g}a_h$ on the
map $F_h^{-1}F_g$. Its total row and column sum is a fixed
constant. For a union B of depth-r cells,
$$
      T_B U=P^r Q(\mathbf1_B K^r U)
$$
is also a positive sum of affine **isometries** acting by
composition. In fact the two r-gap words have matching
trit depth. A given pair contributes only when its cylinders
match after the intervening isometry and the argument of
$K^r U$ is in B. These tests are constant on the full input.
The total coefficient is
$$
               T_B1=\int_B W_r QW_r\,dm.
$$
For this identity $T_B1$ is constant and integration uses
adjointness and symmetry of Q. By the distinct-branch
estimate (2) of MIXED, the integral above is
$O(m(B)^{\epsilon'})$ for some $\epsilon'>0$.
Here are details for this use on the original variable.
By adjointness and expansion on distinct indices,
$$
  \int_B W_r QW_r
    \le\int
       \sum_{g\ne h} (C_g W_r)(y)(C_h W_r)(y)
                                 \mathbf1_{F_g B}(y)\,dm(y).
$$
For $g\le G_0$ use the $L^{1+\epsilon}$ bound on the
whole sum on a set of measure at most $G_0 m(B)/3$.
For $g>G_0$, the square root of the restricted integrand
has integral $O(2^{-G_0/2})$, by Cauchy–Schwarz and
$\int\sum_{g>G_0} C_g W_r=2^{-G_0}$. Interpolate with
the full $L^{1+\epsilon}$ bound. Taking $G_0$ a sufficiently
large multiple of $1+\log(1/m(B))$ gives the asserted power.
The case $r=0$ is immediate.

Use $B=E^c$ from (6). Its measure is $O(1/b)$ by the
1-norm bounds on $W_{l_r},QW_r$. Since $Z_r\le K^r Z_0$,
nonnegativity and the weak $L^2$ norm on isometric copies
give
$$
               \|P^r Q(\mathbf1_{E^c} Z_r)\|_{2,\infty}
                                            \ll_f b^{-\epsilon'}.
$$
Choose M large for any prescribed decay in (7).
For $T=P^r Q\mathbf1_E$ (indicator meaning input restriction),
$T1\ll1$ and $\|T\|_{1\to1}\le b$ since its adjoint takes
one to $\mathbf1_E QW_r$. By Cauchy–Schwarz for this
positive kernel it suffices to bound
$\|T(\mathbf1_E Z_r^2)\|_{1,\infty}$. We include the
details since arbitrary positive averaging need not be
bounded on weak $L^1$.

Each of T's terms corresponds to an r-gap word w and
two gap letters g,h from Q, with nonnegative weight at
most $3\cdot 2^{-s}$ for $s=|w|_{\rm bits}+g+h$ and
an input indicator. Its argument has Haar distribution
conditioned on a depth-r cylinder. The number of terms
of a given s is at most $\binom{s-1}{r+1}$.
Discard $s>C_0(r+1)$ at a weak-$L^1$ operator cost
$O(e^{-r})$ by taking $C_0$ large. Indeed each term has
weak norm bound $3^r 3\cdot2^{-s}$ times the input norm.
The weak sum inequality of GREEN §3 at exponent $1/2$
bounds the square root of the loss by a constant times
$$
       3^{r/2}\sum_{s>C_0(r+1)}
                        \binom{s-1}{r+1}2^{-s/2}.
$$
Splitting off $2^{-s/4}$ and summing the geometric
generating function bounds this as claimed.

The remaining positive operator $T'$ has the same 1-norm
and supremum bounds as T and at most $e^{O(r+1)}$ terms.
For any U, the support of $T' U$ has measure at most
$D_r m\{U\ne0\}$ where $D_r\ge1$ is $3^r$ times an upper
bound on the number of terms, with $\log D_r=O(r+1)$.
At threshold x discard the part $|U|>D_r x$ at cost
at most $\|U\|_{1,\infty}/x$ in measure. The part
$|U|\le c x$ contributes at most $x/2$ pointwise for
fixed c small. For the middle part integrate its tail
and use the 1-norm bound. This gives
$$
         \|T' U\|_{1,\infty}
                      \ll b(r+1)\|U\|_{1,\infty}.
$$
Equation (6) now finishes the proof of (7).

## 4. A lower bound by stopping at real growth

We give details since a lower bound on the second moments
of finite projections alone does not force (2) at every
threshold. Sample x from Haar and independent chronological
gaps from bias $3/4$, writing w for the initial j-gap
word. Define
$$
        X_j(x,\omega)=a_w^{-1}(K^j f)(F_w x)
$$
with the empty word allowed. For any integrable U we have
$$
       \mathbb E[a_w^{-1}|U(F_w x)|]=\int W_j |U|\,dm              \tag{8}
$$
by the tilted probabilities $3^{-j}a_w^2$. In the next
step the matching contribution to $X_{j+1}$ is exactly
$X_j$. For the remaining gap terms the conditional
estimate and then (8) give
$$
       \mathbb E|X_{j+1}-X_j|
                  \le\int W_j Q|K^j f|\,dm .
$$
Indeed the probability of the new letter divided by its
slope is $2^{-g}$, exactly the P weight. The bound is
summable by MIXED (5). Thus $X_j\to X_\infty$ almost surely
and in 1-norm. If $A f\ne0$ then
$$
 \|f\|_\infty \,\mathbb E|X_j|
     \ge\int |K^j f|^2\,dm\longrightarrow\langle f,A f\rangle>0 .
$$
Replacing $K^j f$ by $A K^j f$ in $X_j$ gives the same
almost sure limit. In fact the 1-norm error is at most
$$
     \sum_{r\ge0}\int W_{j+r} Q |K^{j+r} f|\,dm
$$
by (8), the positive majorant $P^r Q |K^{j+r} f|$
and adjointness. This decreases rapidly in j.

Choose fixed $c>0$ so that $|X_\infty|>2c$ with positive
probability. Stop at the first j with $a_w\ge x_0$ for
a growing real $x_0>1$. This is almost surely finite
by positive drift and tends to infinity with $x_0$.
At this stopping time $a_w\le (3/2)x_0$. On a set of
probability bounded below independently of $x_0$ we have
$$
                       |(A K^j f)(F_w x)|>c x_0 .                \tag{9}
$$
We may restrict further to words whose chronological
prefix score $20q_i-11i$ achieves its minimum at a
bit time at most a fixed L, retaining a positive lower
bound. Here $q_i$ counts ones through bit i, with zero
score initially. Indeed the infinite concatenation of
tilted gaps has a positive limiting mean score per bit,
so its time of minimum is almost surely finite. For
all prefixes a minimum can be taken by this random time.

Let $\mathcal S$ be the list of retained possible crossing
words. By the root comparison of
[TAIL (4)](../harmonic/TAIL.md),
$$
       \sum_{w\in\mathcal S}a_w\mathbf1_{B_w}\ll_L D
                                       \quad\text{on units}.
$$
To see this, discard at most L initial bits through a
minimum. The remaining suffix is a root in the raw sense.
Its weight is comparable up to an L-dependent bound, its
legality is necessary, and each suffix has at most
$2^{L+1}$ possible discarded prefixes. The retained
cylinders are on units since their grade is positive.

Write $h=H_\zeta(f)$, $h^*=\sup_i|\mathcal E_i h|$.
Equation (9) implies $h^*(F_w x)>c x_0/2$ since
$\zeta^j A K^j f$ is the trit difference at level $l+j$.
The law of the stopped address on the retained words has
density $\sum_{w\in\mathcal S} a_w^2\mathbf1_{B_w}$ by
the crossing probabilities and the conditional Haar law.
It is bounded by $O_L(x_0 D)$. Integrating on the indicated
event and using $D\in L^{2,\infty}$ now shows
$$
                  m\{h^*>c x_0/2\}\gg_f x_0^{-2}.
$$
Finally stop the Haar martingale at the first crossing of
t in absolute value. Then
$t m\{h^*>t\}\le\int_{\{h^*>t\}}|h|\,dm$. Use bounded
stopping first and then increase the horizon. The part
$|h|\le t/2$ contributes at most half the left side.
By (1), the integral of $|h|$ over $|h|>C t$ is $O_f(1/(Ct))$,
arbitrarily small compared with the lower bound for the
left side for fixed C large. On the rest use $|h|\le C t$.
This gives $m\{|h|>t/2\}\gg_f t^{-2}$ and proves (2).

## 5. The centered Poisson solution

Apply (1) to $f=\Delta_0$ as in [GRAM §4](GRAM.md).
There $A f\ne0$ since $P A f=\kappa>0$. The same expansion
and (7) give the rapidly small weak error in (3).
Since $P^n D\ge0$ and $J_n\ll n+1$, at large x take n a
small fixed multiple of x rounded down, with $J_n<x/2$.
The negative tail bound follows from the weak error estimate
at $x/2$. The positive tail then follows from (2).

[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/SPLIT.md
