# How far the sorted lifts must wander from a smooth curve

**Proposed written theorem.** Assume the strict fourfold cycle conditions
of [RANK_MASK](RANK_MASK.md). Use positive odd states with
$2^{a_i}x_{i+1}=3x_i+1$, least odd period $p$, minimum $s$, maximum
below $4s$, and the increasing list $Y_r$ of representatives $c_ix_i$
in $[2s,4s)$, $0\le r<p$. Here $c_i$ is 1 or 2. Assume
$$
                   p^{2.53}\le s\le p^{3+o(1)}.                    \tag{1}
$$
This range follows for large such cycles from
[AXES](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/AXES.md)
and the external preprint bound on the irrationality exponent of
$\log_2 3$ in [G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
The preprint's reported Lean verification has not been replayed here.
The proof below needs neither input if (1) is assumed directly.

The exponential approximation $Y_r=2s\,2^{r/p}+O(p)$ from RANK_MASK
leaves a real error. We give a lower bound on how widely it must
vary. Take
$$
  0\le\theta\le0.213,\qquad z=0.0508-0.238\theta>0 .
$$
For **every** real $C^4$ function F on $[0,1]$ with
$d s\le |F^{(4)}|\le D s$ for fixed $0<d<D$, and fixed $H>0$,
$$
 \boxed{\quad \#\{r:|Y_r-F(r/p)|\le H p^\theta\}
                  \ll_{d,D,H} p^{1-z}.\quad}                        \tag{2}
$$
The curve can depend on the cycle. In particular one may take
$F(t)=v 2^t+P(t)$ with $|v|\asymp s$ and **any cubic or lower
degree polynomial** P with arbitrary coefficients.

Consequently $Z_r=2^{-r/p}Y_r$ has at most $O_H(p^{1-z})$ values
in **any** interval of length $H p^\theta$. For an interval that
meets the range, take one of the observed Z as v and use (2)
with $P=0$. In particular for any fixed proportion of all ranks,
the corresponding normalized values require $\gg p^{0.0508}$
unit intervals, and their diameter exceeds $p^{0.213}$ by
a factor tending to infinity. Section 4 gives a chronological
consequence. The power gap to the upper bound $O(p)$ remains.

## 1. A comparison mask at adjustable resolution

All information costs and logs are binary. Put
$$
 \beta=0.1636+2.454\theta,\quad n=\lceil\beta\log_3 p\rceil,\quad
 Q=3^n,\quad R=\lceil p^\theta\rceil,\quad
 K=\lfloor Q/(100(H+4)R)\rfloor,\qquad e(x)=\exp(2\pi\mathrm i x).
$$
Let I be the ranks counted in (2), assumed nonempty. Select one
n-date winding calendar on windows **ending** at at least
$|I|/(n+1)$ of these ranks. By RANK_MASK §1, the corresponding
lifts are among the target residues
$$
 Y_r\equiv y_*+\sum_i d_i z_i\bmod Q,\qquad
 d_i=3^{n-i-l_i}2^{B_i-B_n}\bmod Q,\qquad
 z_i\in D_{l_i},\quad D_1=\{0,1\},\quad D_2=\{0,2,5\}.             \tag{3}
$$
Here $B_i$ is the sum of the first i windings, and i runs over
the starts of the singleton and paired letters of lengths $l_i$.
With $\gamma=\log_2 3$ their counts are $(2\gamma-3)n+O(1)$ and
$(2-\gamma)n+O(1)$.

There is a nonnegative mass m on the residue circle of length Q
giving mass at least one within $2R$ of each of at least
$|I|/(2n+2)$ of our lifts, with unnormalized Fourier transform
satisfying
$$
 \widehat m(0)\le Q^{0.68933},\qquad
 \frac1K\sum_{1\le k<K}|\widehat m(k)|\ll_H Q^{0.12597}.          \tag{4}
$$
Here we vary the splitting table from [PairCoupling](PairCoupling.md).
No second moment is needed, so we can take larger atom alphabets.

Order each D independently and uniformly. Subtract its first symbol c
and call the others after subtraction A and, if present, B. At each
letter draw an ordered pair $(X,Y)$ of sum $Z=z_i-c$, with independent
draws at different letters. In the table an unequal pair is assigned
its two orders equiprobably. Each row lists unordered pairs with
probabilities in thousandths.

| letter | Z | pairs |
|---|---|---|
| single | 0 | $(0,0)$ 840, $(A,-A)$ 160 |
| single | A | $(0,A)$ 1000 |
| pair | 0 | $(0,0)$ 865, $(A-B,B-A)$ 25, $(A,-A)$ 55, $(B,-B)$ 55 |
| pair | A | $(0,A)$ 890, $(A-B,B)$ 110 |
| pair | B | $(0,B)$ 890, $(B-A,A)$ 110 |

For uniform Z in the listed roles let $h_l=H(X)=H(Y)$ and
$t_l=H(X\mid Z)=H(X,Y\mid Z)$ for the ordered draw on a letter of
length l. These entropies use the abstract roles of the symbols.
In the actual orientations the roles are distinct. For any
two costs put $[u]=((2\gamma-3)u_1+(2-\gamma)u_2)/\gamma$.
The exact inequalities checked by [check_deviation.py](check_deviation.py) are
$$
               [2h-t]<0.68933,\qquad [h-t]<0.12597 .              \tag{5}
$$

For clarity, retain atom words whose role counts are within $n^{3/4}$
of expectation in each alphabet. Give each retained word weight
$a=2^{-\sum_i t_{l_i}/2+n^{4/5}}$. Their number is at most
$2^{\sum_i h_{l_i}+o(n)}$ by their individual probabilities under
the product of the marginal laws. For each fixed target word, the
random orderings give independent uniform roles to its symbols.
By independence across letters and Chebyshev's inequality, both
drawn words are retained and the negative log of their conditional
probability given the orderings is within $n^{3/4}$ of
$\sum_i t_{l_i}$ with probability $1-o(1)$. Thus with probability
$1-o(1)$ over the orderings, the total conditional probability of
such ordered pairs is at least half. Since their individual
probabilities are at most $2^{-\sum_i t_{l_i}+n^{3/4}}$, their
total product weight is at least one. Fix orderings that work in
this sense for at least half of the selected ranks by averaging.

Map each retained atom word to $\sum_i d_i X_i\bmod Q$ and group
these values into bins of width R, shortening the last bin as needed.
At the left end of each bin C put $b_C$ equal to the square root
of the sum of squared word weights there. Each target's pairs are
a matching at the **word** level. By [COMPRESS §1](COMPRESS.md)
the convolution of b with itself, translated by $y_*+\sum_i d_i c_i$
using the chosen centers, gives a mass m with the promised coverage.
This does not require injective binning. We have
$\sum b_C\le\sum_{\rm words}a$, $\sum b_C^2=\sum_{\rm words}a^2$,
and $|\widehat m(k)|=|\widehat b(k)|^2$. As in PairCoupling (6),
the short average of the last square is $\ll_H\sum b_C^2$.
Indeed majorize the interval by a constant times a squared sinc
at scale K, whose periodized transform is supported within $Q/K$
of zero and bounded by $O(K)$. Each bin has $O_H(1)$ neighbors
in this range. The two word bounds and (5) give (4).

## 2. A fourth derivative estimate

For $1\le k<K$ put $\lambda=ks/(Qp^4)$ and
$f(u)=k F(u/p)/Q$ for $0\le u<p$. Then
$d\lambda\le |f^{(4)}|\le D\lambda$ with constant sign. We use
$$
 \frac1p\left|\sum_{0\le r<p} e(f(r))\right|
   \ll_{d,D}\lambda^{1/14}+p^{-1/4}\lambda^{-1/14}.                \tag{6}
$$
Here are details in the required range. For an interval of at most
p consecutive integers write S for an exponential sum divided by p.
Cauchy applied after averaging H translates, with zero extension
outside the interval, gives for $1\le H\le p$
$$
 |S|^2\ll H^{-1}+H^{-1}\sum_{1\le h<H}|S_h|,
$$
where $S_h$ uses the phase difference at spacing h on the overlap
and the same normalization. Indeed the translates have total
support length at most $2p$, and expanding the square counts each
spacing at most H times. With second derivative of absolute
size comparable to $a>0$, use the classical bound
$O(\sqrt a+1/(p\sqrt a))$ for S
([Graham–Kolesnik, Theorem 2.2](https://assets.cambridge.org/97805213/39278/excerpt/9780521339278_excerpt.pdf)).
With third derivative comparable in absolute value to b, the
differences have second derivative of size comparable to $hb$.
Using $H=\lfloor b^{-1/3}\rfloor$ gives
$O(b^{1/6}+p^{-1/2}b^{-1/6})$ after taking square roots.
With fourth derivative as in (6) take $H=\lfloor\lambda^{-1/7}\rfloor$
and apply this third derivative estimate at $b=h\lambda$. Summing
the two powers of h and taking square roots proves (6). All choices
are valid since $p^{-2.157}\ll\lambda\ll p^{-1-\theta+o(1)}$,
by (1) and $\beta<0.687$.

## 3. Summing over the entire grid

Let $F_K(u)=K^{-1}|\sum_{j=0}^{K-1}e(ju)|^2$. Form the nonnegative
test
$$
               g(v)=\frac2K\sum_{y\bmod Q}m(y)F_K((v-y)/Q).
$$
Each retained rank has at least one unit of mass within
$(H+2)R$ of $F(r/p)$ modulo Q. There $K(H+2)R/Q<1/8$, so the
real parts in the kernel give $g(F(r/p))\ge1$. The average
over the full rank grid is therefore at least $|I|/((2n+2)p)$.
Its constant term is $2\widehat m(0)/K$ and the other coefficients
are at most $2|\widehat m(k)|/K$ in absolute value for $0<|k|<K$.
Using (4) and (6) gives
$$
 \frac{|I|}{p(n+1)}\ll
 p^{\theta-0.31067\beta}
  +p^{0.12597\beta}\left(
    p^{-(1+\theta)/14+o(1)}
    +p^{-1/4+(4-2.53+\beta)/14}\right).
$$
Each exponent on the right is strictly below $-z$ by a uniform
margin. The three affine comparisons can be checked at $\theta=0$
and $0.213$. This absorbs the logarithm and proves (2).

## 4. Fluctuations in chronological order

Write $r_i$ for the rank at odd date i, $A=\sum_i a_i$ over a
period, $\rho=2^{A/p}$, $Z_i^*=2^{-r_i/p}Y_{r_i}$ and
$u_i=2^{-r_i/p}c_i$. The rank rotation gives
$\rho Z_{i+1}^*=3 Z_i^*+u_i$. Put $\bar u=p^{-1}\sum_{i<p}u_i$.
Then on **all but** $O_H(p^{2-z})$ ordered pairs $0\le i,j<p$,
$$
        \left|\sum_{t=i}^{j-1}(u_t-\bar u)\right|>H p^\theta ,
                                                                    \tag{7}
$$
where the sum is taken forward cyclically. Indeed
$u_t-(\rho-3)Z_{t+1}^*=3(Z_{t+1}^*-Z_t^*)$.
Replacing $(\rho-3) Z_{t+1}^*$ by $\bar u$ costs $O(p^2/s)=o(1)$
in any such sum, since $\rho-3=O(1/s)$ and $Z_i^*=2s+O(p)$.
The concentration consequence of (2) applies separately to
**every** fixed i, so there are only $O_H(p^{1-z})$ exceptions
even in that row. In particular one cannot have uniformly bounded
discrepancy for these weighted tags.

[Deviation.lean](Deviation.lean) checks the power comparisons,
differencing exponents and the finite telescoping and counting
steps with Lean 4.36.0 and Mathlib. Run with warnings as errors.
The exact table check uses
`python -OB check_deviation.py` next to
[test_pair_coupling.py](test_pair_coupling.py). The analytic
and probabilistic steps are written arguments. No contradiction
for the larger possible deviations has been obtained.
