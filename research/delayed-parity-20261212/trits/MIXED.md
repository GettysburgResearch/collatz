# Two fair estimates for the limiting Gram form

**PROPOSED written lemmas.** These are the inputs to
[GRAM](GRAM.md). We work on $\mathbb Z_3$ with Haar
probability m and the fair gap operator
$$
 K=\sum_g C_g,\qquad
 C_g f(y)=a_g\mathbf1_{B_g}(y) f(F_g^{-1}y),\qquad
      a_g=3\cdot2^{-g},\quad F_g x=(3x+1)2^{-g},
 \qquad B_g=F_g\mathbb Z_3 .
$$
Let $W_n=K^n1$, and D be its Haar density limit.

We use [TAO](../harmonic/TAO.md), including the stated
Proposition 7.3 of Tao, [VARIATION](../harmonic/VARIATION.md),
[TAIL](../harmonic/TAIL.md), and the dyadic comparison
and summation of [PR 230, SPLIT][S]. We give the modification
that lets us use those summation arguments with an exponent
just larger than two in place of the cubic input there.

## 1. Logarithmically many extra trits

Fix any $C>0$. For any mean-zero function f depending on
$j\le C\log(n+1)$ trits,
$$
           \|K^n f\|_1\ll_{C,A}(n+1)^{-A}\|f\|_1
                                \qquad(A>0).                   \tag{1}
$$
This is the joint clock comparison from TAO §2 with j
unused gaps. We recall the changes. Write Z for the
outer-first intercept through n gaps with physical clock S.
Use any depth $h=n+i$, $1\le i\le C\log(n+1)$.
The primitive Fourier estimate (4) there applies at this
depth, with an arbitrary bounded mark of S. Indeed append
i unused gaps and reveal all pairs touching them. At most
$i+1$ white tests are lost. The multiplicative loss
$\exp(O(i+1))$ is polynomial and absorbed by taking the
arbitrary exponent in Proposition 7.3 larger.

In the sum norm proof of TAO §2 the stopping rule now uses
$h\log_2 3-L\log n$. The inequality
$1.9\lfloor0.9n\rfloor-O(\log n)>h\log_2 3$
still holds for large n. The retained prefix injections and
polynomial Plancherel bound are unchanged. In the independent
remaining part there are at least $n/10$ actual gaps and
at most $C\log(n+1)$ unused ones, so the primitive bound
just obtained applies with a fixed enlarged constant.
Thus the joint law of S and Z on h trits differs in sum
norm by $O_{C,A}(n^{-A})$ from the law with its last trit
uniformized. Telescope these estimates for the i's, refining
by uniform trits when necessary. This permits randomizing
all j extra trits with the same rapid error.

For any source trit cell of depth j, spread uniformly on
that cell. Its pushforward after n steps has on $n+j$
trits the law of $Z+3^n2^{-S}x$ for a representative x.
The shift depends only on S and leaves the randomized law
unchanged. The pushforward is uniform within its new cells.
Combining the estimates for each source cell with its
signed mass proves (1).

## 2. A small extra power for the distinct branches

We need
$$
              B=\sum_{g\ne h} C_gD\, C_hD\in L^{1+\epsilon}
                                  \quad\text{for some }\epsilon>0. \tag{2}
$$
By Fatou the uniform finite estimate (1) of
[PR 230, SPLIT][S] suffices. Here is a route to its cap
input directly from the arguments of TAIL.

Read gaps from the outside in and cap all initial real
slope products at $e^M$ for $M\ge0$. Write $W_n^M$ for
the n-gap density restricted to this event. We claim for
some $q>2$ that
$$
             \sup_n\int (W_n^M)^q\,dm\ll e^{(q-2)M}.             \tag{3}
$$
Use the root condition of TAIL, at least $11/20$ ones
through every chronological prefix. In contrast to its
raw word sums, let $R_j$ use **exactly j gaps**, which
in chronological order start with a one for $j>0$.
Keep only roots satisfying the cap, summing the real
slopes times the cylinder indicators. Put
$S_j=\sum_{i=0}^j R_i$, with $R_0=1$.

The inequalities
$$
 W_j^M\ll S_j,\qquad
      \mathbb E(R_{j+l}\mid\mathcal F_j)\ll e^{-cl} S_j
                          \quad(l\ge1)
$$
follow as in TAIL §1. For the first, maximize
$20i-11T_i$ through outer prefixes of i gaps and physical
length $T_i$, taking the last maximum. The inner remainder
has strictly fewer than $11/20$ ones in all nonempty
outer prefixes, including partial gaps since the outer
ones come last. Its uncapped sum at fixed grade is uniformly
bounded by [VARIATION §2](../harmonic/VARIATION.md),
on summing the strict rows over lengths. The outer part
is still capped. For the second inequality keep only the
root test on the first l chronological gaps and the cap
on the last j, then condition on j trits. The first test
costs exponentially small fair probability.

For q sufficiently close to two from above,
$$
                     \sum_j\int R_j^q\ll e^{(q-2)M}.             \tag{4}
$$
Group by $2^k\le1+V_w<2^{k+1}$, with the normalized
intercept V of TAIL §2. At fixed j and a given address
the sum A of slopes in this group satisfies
$A^q\ll 2^{k(q-1)}\sum a_w^q$ on the legal words of the
group, by the spacing and geometric ratio argument of
[ENDPOINT §3](ENDPOINT.md). Integration gives
$m(B_w)a_w^q=\Pr_*(w)a_w^{q-2}$, where the tilted gaps
have probabilities $3\cdot4^{-g}$. The occupancy bound
(6) of TAIL applies to these words up to an absolute
factor. Indeed for a chronological word starting with one
and ending at the end of a gap the tilted probability of
the raw word is exactly $3^j4^{-|w|}$, the product of
these gap probabilities. The cap implies $\log a_w\le M$.
Sum over unit intervals of $\log a_w$ below M and apply
that bound to get at most
$O_q(e^{(q-2)M}2^{k(q-2-\epsilon_0)})$ for the group in
(4), where $\epsilon_0$ is the extra exponent of TAIL.
Choose $2<q<2+\epsilon_0$ and sum in the norm on counting
measure in j times Haar in the address.

For clarity, the strict row bound used above follows from
the decomposition (7) and the estimates following (5) of
VARIATION. With a fixed grade, first sum the strict
recurrence over time or use its binomial convolution.
The sum over time of the binomial probability of any
fixed grade is two. The errors have summable total mass
over times and grades.

Stop at the first j with $S_j>x$, $x>1$. On the event that
all $R_i\le x/(2N+2)$, the sum through $j+N$ is at most
$3x/2$. Even if this event is dropped after date j, at
a crossing with $R_j\le x/(2N+2)$ we have $S_j\le2x$.
Using the conditional estimate gives
$$
 m\{S_n>2x\}\le\sum_i m\{R_i>x/(2N+2)\}
                                      +O(e^{-cN})m\{S_n>x\}.
$$
Integrate against $q x^{q-1}$, fix N large to absorb the
last term and use (4). This proves (3).

### Inserting the exponent into SPLIT

For the record shell $h_M$ of [SPLIT §2][S], use (3)
with cap $e^{M+1}$ and the same 1-norm estimate $e^{-M}$
as there. Interpolation gives
$$
                  \|h_M\|_b\ll e^{M(1-2/b)}
                                        \quad(1\le b\le q).
$$
Thus the bound at two and the $O(1+M)$ estimate for the
capped 2-norm both hold. At separated heights $M\ge m'$
use the conjugate pair $q/(q-1),q$ to obtain the loss
$\exp(-(1-2/q)(M-m'))$. At comparable heights the discarded
pieces have the same exponentially smaller 1-norm there.
Interpolating with the displayed bound at q gives an
exponentially small 2-norm, since at the ordinary shell
1-norm the interpolated exponent is zero.
The retained comparison uses just the capped 2-norm and
[SPLIT §§1,3][S] unchanged. Finally interpolate the resulting
exponentially small 1-norm for each shell pair with its
$q/2$ norm, which is at most exponential in M by Hölder.
Summation gives (2). Thus we use the cited single-comparison
proof and its shell decomposition, with the higher moment
input supplied by (3).

## 3. A uniform consequence

Write $P=K^*$ on Haar and $Q=P K-I$. The matching gap
terms give I exactly since $\sum_g a_g^2/3=1$. Thus Q
is positive and for nonnegative f,h
$$
                \int f Q h=\int\sum_{g\ne l} C_g f\, C_l h .
$$
For any $n\ge1,\ r\ge0$ and mean-zero test f of depth
$j\le C\log(n+1)$,
$$
        \boxed{\displaystyle
         \int W_r\, Q|K^n f|\ll_{A,C}(1+n)^{-A}\|f\|_\infty .}     \tag{5}
$$
Indeed normalize the supremum to one. The branch-product
integrand has uniformly bounded $L^{1+\epsilon}$ norm
by (2) and $W_l\ll D$ for $l\ge1$, from VARIATION.
For $r=0$, split off the bounded factor $K1$ after summing
both indices, and use $D\in L^{1+\epsilon}$ for small
$\epsilon$. The square root of the integrand has rapidly
small integral by Cauchy–Schwarz, using
$\int W_{r+1}=1$ and $\int K|K^n f|=\|K^n f\|_1$ from
(1). Interpolation proves (5).

[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/SPLIT.md
