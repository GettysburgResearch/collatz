# Counting ones under real conditioning and removing the moment cutoff

**Proposed written theorem.** Use the fair real stationary
endpoint R, reading the successive bits from the outside in.
Write $Q_N$ for their number of ones through N bits,
$p_N$ for the fair binomial law, and $A_k$ for the positive
length through the k-th one. For positive integer x and any
integer j put $I=(x,x+2^{-j})$. Uniformly in both x and j,
for every $\epsilon>0$,
$$
 \boxed{\displaystyle
  2^j \sum_q\left|
        \Pr(R\in I,Q_N=q)-\Pr(R\in I)p_N(q)\right|
                              \ll_\epsilon N^{-1/2+\epsilon}.}       \tag{1}
$$
The error is absolute after normalizing by the interval length.
There is no division by a small value of the density at a large
integer. For every fixed $r>0$ we also have
$$
 \boxed{\displaystyle
  2^j\mathbb E\mathbf1_{R\in I}
   \left[\left|\frac{Q_N-N/2}{\sqrt N}\right|^r+
         \left|\frac{A_k-2k}{\sqrt k}\right|^r\right]\ll_r1.}      \tag{2}
$$

For the full original upper-side test C of
[TRIT_MOMENTS (1)](TRIT_MOMENTS.md), now with **arbitrary**
$g,k\ge1$ and integer n, this gives the unconditional estimate
$$
      \boxed{\displaystyle
          \langle C^p\rangle\ll_p k^{(p-1)/2}
                            \quad(1<p<2).}                          \tag{3}
$$
In particular in both regimes of TRIT_MOMENTS the dichotomy
there in (4) holds with **no clipping** for each such p.
The averaging may be over all residues or just the units.

The inputs for (1)–(2) are
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md)
and the conditional Fourier estimate in
[PR 232, REAL_TILT §§1–2](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_TILT.md),
including the pressure inputs there. The first ingredient
below is a consequence of the proof before mixing over the
block counts. The second is a count-marked version of the
dyadic telescoping argument of DENSITY.

## 1. Translation after marking the count

Let $|v|\le1$ on the integers and let $f_{N,v}$ be the real
density of R weighted by $v(Q_N)$, using $Q_0=0$ as well.
We claim, for all fixed B and every $m\ge1$,
$$
     \sup_{N,v}\sup_{|t|\le2^{-m}}
       \| f_{N,v}(\cdot+t)-f_{N,v}\|_{L^1(\mathbb R)}
                                    \ll_B (1+m)^{-B}.              \tag{4}
$$

Here are the details of the conditional input. Take the
Bernoulli parameter $1/2$ in REAL_TILT. The entropy exceeds
the log drift since $\log2>\log2-\tfrac12\log3>0$.
Fix the sufficiently large block length L of its §1.
Given the entire sequence $\omega$ of counts on successive
L-bit blocks, denote the conditional real law by $\mu_\omega$.
Equation (3) and the pressure estimate used in §2 there give
some fixed $q\ge2$ such that
$$
    \mathbb E_\omega
        \left(\int_{e^i\le|\xi|\le e^{i+1}}
                  |\widehat\mu_\omega(\xi)|^2\,d\xi\right)^{1/q}
                          \ll_B(1+i)^{-B}                          \tag{5}
$$
for each B. In fact the bound there is first on positive
frequencies, and the modulus is even. The exponent $1/q$
is outside the integral and inside the expectation.

Suppose first $L\mid N$. The mark is measurable in $\omega$.
Take a Schwartz smoothing kernel $\phi$ with smooth compactly
supported transform equal to one near zero, and
$\phi_i(x)=e^i\phi(e^i x)$. The $L^1$ norm of
$\mu_\omega*(\phi_{i+1}-\phi_i)$ is bounded absolutely,
and its squared $L^2$ norm is bounded by the sum of a fixed
number of the bands in (5) times a constant. Interpolation
gives a bound for the expected $L^{q/(q-1)}$ norm of these
differences by $O_B((1+i)^{-B})$. Indeed the interpolation
weight on the $L^2$ norm is $2/q$. Inserting the bounded mark
in the average and summing in i gives, with $s=q/(q-1)$,
$$
    \| f_{N,v}-f_{N,v}*\phi_i\|_s\ll_B(1+i)^{-B}.
$$
The limiting function is identified by weak convergence of
the smoothings. These densities have bounded $L^s$ norm and
$|f_{N,v}|\le f$ almost everywhere, for the ordinary real
density f. Take $i=\lfloor m\log(2)/2\rfloor$. The translated
smoothings change in $L^s$ by $O(e^i |t|)$ by the derivative
norm of the kernel in $L^1$. On $[-m^D,m^D]$ pass to $L^1$
by Hölder, increasing B in the preceding bound. Outside
that interval the original densities have tail $O(m^{-D})$
since $f(x)\ll(1+|x|)^{-2}$. Taking D sufficiently large
proves (4) when $L\mid N$.

For general N condition on the first $N\bmod L$ bits.
The residual count length is divisible by L. Each corresponding
affine copy changes the allowed translation length by a factor
at most $2^L$ after pullback, which is harmless in (4). Average
over the finitely many prefixes. All constants are independent
of N and the mark.

## 2. A summable estimate for the successive intervals

For $i\ge0$ set
$$
       P_i(v)=2^i\mathbb E\left[
                 v(Q_N)\mathbf1_{x<R<x+2^{-i}}\right].
$$
Uniformly in N, v and positive integer x we have
$$
                   |P_{i+1}(v)-P_i(v)|\ll_B(1+i)^{-B}
                                \qquad(B>0).                       \tag{6}
$$
To see this, expand the first i bits w with count h and
numerator $C_w$, so $R=(C_w+3^h R')/2^i$. Write
$u_w=2^i x-C_w$. The contribution of this word to the
difference in (6) is the integral over the first half
of $[u_w/3^h,(u_w+1)/3^h]$ minus the integral over the
second half, with the residual marked density. For $i\le N$
this density has the same remaining length $N-i$ and mark
$v(h+\cdot)$ at each fixed h. For $i>N$ it is f multiplied
by a word-dependent constant of modulus at most one.
At fixed i,h the $u_w$ are distinct integers. Thus the
absolute sum of differences at this count is at most the
translation norm in (4) for a shift $1/(2\cdot 3^h)$,
also in the latter case by taking absolute values of the
constant multipliers. The part $h\ge\sqrt i/2$ therefore
costs less than every inverse power of i.

For the remaining h the integer anchor is important. The
numerator $C_w$ has at most $h^2$ binary ones by subadditivity
applied to its h terms, of the form $2^a3^b$, $0\le b<h$,
with each b occurring once. If $C_w\ne0$ its least set bit
is below position i since the exponents a are distinct and
each coefficient is odd. Thus $u_w=0$ is impossible, and
$u_w<0$ contributes nothing. If $1\le u_w<2^{\lfloor i/2\rfloor}$
then $2^i x-u_w$ has at least $i-\lfloor i/2\rfloor$ ones
in its low i bits, a contradiction for these small h.
Consequently the remaining intervals are all in the tail
beyond $2^{\lfloor i/2\rfloor}3^{-\sqrt i/2}$. They are disjoint
at each count and the tail of f gives an exponentially small
bound. This proves (6), enlarging constants for bounded i.

## 3. Removing a short real prefix

For (1) at $j\ge0$, put
$i=\min(j,\lfloor N^\eta\rfloor)$ with $0<\eta<\min(\epsilon,1/2)$.
Equation (6) allows replacing $P_j$ by $P_i$ at cost
$O_{B,\eta}(N^{-B})$ for any B. To estimate $P_i$ use the
real prefix $R_t$ obtained from zero in
$t=\lceil C(i+\log(2N))\rceil$ outer bits with C sufficiently
large. The uniform real half moment gives
$$
          \mathbb E |R-R_t|^{1/2}
                 \ll \left(\frac{1+\sqrt3}{2\sqrt2}\right)^t .
$$
Moving the real interval test to this prefix costs $O(N^{-2})$
after multiplication by $2^i$. Indeed exclude differences
above $2^{-2i}N^{-3}$ by Markov, and use the bounded density
of R in the corresponding neighborhoods of the two endpoints.
For all large N we have $t<N/2$.

Given the prefix the count is its observed total plus an
independent $\mathrm{Bin}(N-t,1/2)$. Its sum-norm distance
to $p_N$ is $O(t/\sqrt N)$ by the unit translation bound
for a unimodal binomial law, averaging also over an independent
replacement prefix. The normalized mass of the prefix test
is bounded absolutely by the preceding comparison. Therefore
$P_i(v)$ differs from $P_i(1)\sum_q p_N(q)v(q)$ by
$O_\eta(N^{-1/2+\epsilon})$. This proves (1) by duality.
For $j<0$ use the same argument directly with
$t=\lceil C\log(2N)\rceil$ and interval I, since $2^j\le1$.

## 4. All centered moments

For a direct uniform tail bound take $T\ge1$ and
$v(Q_N)=\mathbf1_{|Q_N-N/2|>T\sqrt N}$. If $j<0$ the
normalized mass is at most the ordinary binomial probability.
Otherwise use $i=\min(j,\lfloor T\rfloor)$ in (6), summing
the remaining differences to obtain $O_B((1+T)^{-B})$
for every B. Since $P_i(v)\le 2^T\Pr(|Q_N-N/2|>T\sqrt N)$,
the binomial tail gives
$$
              2^j\Pr\{R\in I,\, |Q_N-N/2|>T\sqrt N\}
                              \ll_B (1+T)^{-B}.                    \tag{7}
$$
This proves the first moment assertion for every fixed power.
For $A_k$ use $\{A_k>n\}=\{Q_n<k\}$ at
$n=\lfloor2k+T\sqrt k\rfloor$. In this event the count
deviation in units of $\sqrt n$ is at least a constant times
$\min(T,\sqrt T)$ for $T\ge2$. The lower tail similarly uses
$n=\lceil2k-T\sqrt k\rceil$ when positive and $Q_n\ge k$.
Apply (7) with a sufficiently large exponent and integrate
the tail. This gives (2).

## 5. The full trit moment bound

Use the first g ones in TRIT_MOMENTS §1. At a given positive
odd x put $j=n-L_g(x)$ and take the summand
$$
               C_x(c)= M2^j\Pr\{R\in I,\ 2^j(x-Z)\equiv c\bmod M\}.
$$
Write $C_{x,s}(c)$ for the restriction to $A_k=s$. Then
$C_{x,s}(c)\ll1$ absolutely. In fact the possible numerators
B of this stopped prefix are distinct at the fixed length
and count. The integers $l=2^s x-B$ satisfy
$2^{j-s}l\equiv c\bmod M$. The contribution at each l is
$$
                 \int_0^1 f((l+t2^{s-j})/M)\,dt .
$$
Negative l are allowed here. At fixed t the arguments are
spaced by at least one, giving the stated bound by the
integrable envelope of f. This spacing argument allows
the full interval, including a crossing from a negative
rational argument.

With $V_s=1+|s-2k|/\sqrt k$ use the same weighted Hölder
inequality as in TRIT_MOMENTS §3,
$$
       C_x(c)^p\ll_p k^{(p-1)/2}
                         \sum_s V_s^{2(p-1)} C_{x,s}(c).
$$
The whole-grid average of the last sum is exactly
$2^j\mathbb E[\mathbf1_{R\in I} V_{A_k}^{2(p-1)}]$.
By (2), Hölder and $2^j\Pr(R\in I)\ll(1+x)^{-2}$, this
is $O_{p,r}((1+x)^{-2+2/r})$ for every $r>1$.
Take $r>2/(2-p)$ and sum the p-norms in x. This proves
(3), also on units.

For either sequence of clocks in TRIT_MOMENTS, a nonempty
test set A gives the matching lower bound already by the
clipped result (4) there. When A is empty the means tend
to zero, so interpolate between the first norm and (3) at
any larger power still below two. This proves the unclipped
little-oh conclusion.
