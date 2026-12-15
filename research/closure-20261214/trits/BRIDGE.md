# A single block of finite numerators at the moving phase

**PROPOSED written theorem, source-qualified.** We compare a
first-trit sum on one complete binary block, at an arbitrary
possibly very large offset, to the dyadic slopes from
[ENERGY](ENERGY.md). The error is bounded even after division
by the central binomial probability. This is for the eventual
mark. For a finite odd-step allowance there is a bounded-error
comparison to a truncated sum on the same physical scales.
[FINITE](FINITE.md) treats the effect of the truncation.

Use T, next-odd map S and odd part o as in
[SURVIVORS](SURVIVORS.md). For integer d let
$$
    h=2d,\quad b_d=2^{-h}\binom h d,\qquad
    \chi(m)=3\mathbf1_{3\mid m}-1.
$$
Take a positive integer a, draw v uniformly from
$0\le v<2^h$ and set $m=3a\,2^h+v$. For a mark G on odd
positive integers use
$$
 \begin{split}
 G_r(k)&=G(S^r(o(k/3^r))),\\
 Z_d(G,a)&=b_d^{-1}\mathbb E_v\,\chi(m)G_d(m).
 \end{split}                                                       \tag{1}
$$
Always retain the displayed number of odd steps even when
the denominator reduces. Take either a bounded invariant G
with $|G|\le1$ or one of the two finite marks
$$
               G(y)=\frac1d\sum_{j=d}^{2d-1}
                               \mathbf1_{\{S^j y=1\}},\qquad
               G(y)=\frac{Q_{d}(y)}{d} .                       \tag{2}
$$
For the first finite mark the total odd-step allowance starting
from $o(m/3^d)$ is thus averaged over $2d,\ldots,3d-1$. For the second, $Q_j$ counts odd
departures through j shortcut steps. For this count mark
**replace (1)'s statistic** by the following one, which uses
only the first $3d$ shortcut parities:
$$
          Z_d(G,a)=b_d^{-1}\mathbb E_v\,\chi(m)
             \frac{Q_{3d}(m/3^d)-Q_{2d}(m/3^d)}{d}.              \tag{2a}
$$
Retain $G_r$ of (1) as an auxiliary grid mark for this case.

Define $H_G(s)=2\sum_{y>0\ {\rm odd}} G(y)f(y-s)$ with the
density f of [WAVELETS](WAVELETS.md).
Uniformly for $2^n\le a<2^{n+1}$ and $d\ge n^3$,
$$
 \boxed{\displaystyle
 Z_d(G,a)=\frac12\sum_{i\ge0}\int_0^1
      \big[H_G(2^{-i}(a+t))-H_G(3\cdot2^{-i}(a+t))\big]dt+O(1).}  \tag{3}
$$
If G is invariant, writing P for its nominal profile and
$Q(x)=xP(\log_2(3x))$, this gives
$$
          \boxed{\displaystyle
               Z_d(G,a)=Q(a+1)-Q(a)+O(1).}                        \tag{4}
$$
The right side measures the physical slope over a
length-$2^{-n}$ cell. In particular the block length in
(1) may live far above the physical scale of this slope.
The $\sqrt{\pi d}(1+O(1/d))$ factor $b_d^{-1}$ amplifies
small trit effects.

The inputs are [FIBRES §2](../coordinator/FIBRES.md),
[SLIDING (2)][S], and the density, trit profile and integral
regularity estimates used in [ZYGMUND](ZYGMUND.md). The
distinction between the nominal and reduced tests follows
[PR 239, NOMINAL][N]. We allow the location of the input
block to move. A pointwise CDF expansion at fixed numerator
phase need not subtract accurately on such a short relative
interval.

## 1. A joint real and count estimate

Take independent fair shortcut bits in order from the outside
of the affine composition, with limiting real intercept R,
density f and count $U_j$ through j bits. Write $p_{j,k}$
for the density of $(R,U_j=k)$ in the real coordinate. With
$K_j(k)=2^{-j}\binom jk$ extended by zero, we have
$$
                  \sum_k\|p_{j,k}-K_j(k) f\|_1\ll j^{-1/2}.
                                                                    \tag{5}
$$
Here is a proof to specify the rate. The expected translation
modulus in [FIBRES (3)](../coordinator/FIBRES.md) applies to
observing the count of every consecutive pair, since its
entropy is $3/2<\log_2 3$. Thus
$$
   \sup_{|u|\le2^{-l}}\sum_k
       \|p_{j,k}(\cdot+u)-p_{j,k}\|_1\ll_A(1+l)^{-A}
$$
uniformly in j. For even j take the coarser observation
$U_j$. For odd j reveal the first bit then use pair counts
on the remaining tape, changing the modulus scale by a
bounded factor.

Put $E_{j,k}=p_{j,k}-(p_{j-1,k}+p_{j-1,k-1})/2$.
Then $\sum_k\|E_{j,k}\|_1\ll_A(1+j)^{-A}$. Indeed the two
laws in this difference admit a coupling with the same count:
resample the j-th bit only in the real series. The changed
intercept is within $2^{-\epsilon j}$ except with
exponentially small probability for a sufficiently small
$\epsilon>0$. This follows by taking the half moment of
the common prefix multiplier, whose expectation is
$((1+\sqrt3)/(2\sqrt2))^{j-1}$, and the finite half
moment of R. Smooth both laws in the real coordinate at
scale $2^{-\epsilon j/2}$ by a smooth probability kernel
of compact support. The coupling bounds their smoothed
difference exponentially, and the translation modulus
bounds the smoothing error by any inverse power.

Now $\sum_k E_{j,k}=0$ as a function of the real argument.
The difference at time H from $K_H f$ is the sum of
$K_{H-j}*E_j$ for $1\le j\le H$, convolving in count.
By the zero sum one may subtract $K_{H-j}$ from each
translate, at cost $O(j/\sqrt{1+H-j})$ in sum norm by
unimodality and the largest binomial atom. Sum with the
preceding bounds to get (5).

## 2. Which addresses retain the first trit?

On $m/3^d$ the h parity bits are exactly fair, since v is
a complete binary block and multiplication by an odd unit
preserves the dictionary at two. If the d-th odd departure
occurs at date $L\le h$ (date counts steps taken), condition on
the prefix through L. The resulting integer y is uniform over
a translate of a block of $2^{h-L}$ consecutive integers.
Indeed the slope in the unread integer is one. Moreover
$$
                  \chi(m)=3\mathbf1_{y\equiv2\bmod3}-1 .
$$
The affine numerator at this time gives
$2^L y\equiv m+2^{L-1}\pmod3$, proving the claim. The
remaining mark in (1) is exactly $G(o(y))$. For the first mark of (2) every test
in its average is a function of the endpoint and count
through $\lfloor(h-L)/2\rfloor$ steps, since at most d
odd steps will have occurred there and odd part removes
any unfinished run of halvings. Invariance suffices for
an invariant G. For (2a) use the test
$(Q_{3d-L}(y)-Q_{2d-L}(y))/d$, again a function of the
endpoint and count at that cut (only the endpoint is needed).
Thus [SLIDING (2)][S] gives the
conditional signed bound $O_A((1+h-L)^{-A})$, uniformly
in the translate. Every possible date has probability
$O(b_d)$ by the binomial formula for the d-th fair one.
The total normalized contribution is $O(1)$.

For $q<d$ odd departures put $r=d-q$. Read the h bits
in reverse order to get the outside-first word of §1.
Write $R_h=B_w/2^h$ for its finite real intercept.
At date h the terminal numerator at denominator $3^r$ is
$$
               m'=3a+v2^{-h}+3^r R_h
                         =3a+\lceil 3^r R_h\rceil .               \tag{6}
$$
The first equality follows from the affine formula, and the
second uses integrality with $0\le v2^{-h}<1$. Thus (6) also
covers an exact integer boundary. We have $\chi(m)=\chi(m')$
by the numerator identity modulo three, and the remaining
mark is $G_r(m')$ in (1), and $Q_d(m'/3^r)/d$ in (2a).

We may couple $R_h$ to R with the same first h bits and
replace the ceiling in (6) at exponentially small cost before
normalization. Indeed the half-moment bound from §1 controls
the error at $2^{-\epsilon h}$. We may discard $r>\delta h$
by the binomial tail, and $R>2^{\delta h}$ by its half
moment. For all $1\le r\le\delta h$ together the union of
the $2^{-\epsilon h}$ neighborhoods of the corresponding
grid points in this range has exponentially small probability
by boundedness of f, taking $\delta>0$ small enough relative
to $\epsilon$. Now apply (5) at $j=h$. Its total error over
all grades is $O(b_d)$ before normalization.

Consequently, with
$$
  w_d(r)=\frac{K_{2d}(d-r)}{b_d},\qquad
  C_r^G(x)=\frac1{3^r}\sum_{k\ge1}\chi(k)G_r(k)
                                     f((k-x)/3^r),
$$
we obtain under the size conditions of (3),
$$
                  Z_d(G,a)=\sum_{r\ge1} w_d(r) C_r^G(3a)+O(1).
                                                                    \tag{7}
$$
For (1), or for (2a) still using $Q_d(k/3^r)/d$
instead of $G_r(k)$ on the right, replace the probability of each ceiling
cell by its width times f at its right endpoint. The total
error at r after normalization is $O_A((1+r)^{-A})$
by the shifted-grid oscillation estimate of
[ZYGMUND §1](ZYGMUND.md), and $0\le w_d(r)\le1$.

### Returning to the grid mark in the count test

For (2a) it remains to replace $Q_d(k/3^r)/d$ by $G_r(k)$
in (7). Let $L_r^*(k)$ count shortcut steps to the odd
state after the first r odd departures from $k/3^r$,
including initial and final halvings. The cost is at most
$L_r^*(k)/d$ by shifting the counting window. Write
$D=3^r$. On $r\le n+3$ use
$$
               L_r^*(k)\ll 1+\log_2(1+k/D)+r^2 .
$$
Indeed the number of halvings from at least two is at most
$\log_2(1+k/D)+r$ and those below two cost at most
$1+\log_2 D$ per run. Against the translated grid density
the log term costs $O(1+n)$ by the quadratic tail. Thus
these r cost $O((1+n)^3/d)$ in total.

On $r>n+3$ we have $3a/D\le1$ and hence
$f((k-3a)/D)\ll f(k/D)$ by [DENSITY][D]. We claim
$$
           D^{-1}\sum_{k\ge1}f(k/D)L_r^*(k)\ll 1+r.              \tag{8}
$$
The initial halvings cost $O(1)$ by summing the probabilities
of $2^j\mid k$ against the inverse-square envelope.
The resulting odd numerator u has mass at most
$$
        D^{-1}\sum_{j\ge0} f(2^j u/D)
                \ll D^{-1} f(u/D)(1+\log_2^+(D/u)).
$$
This has bounded density in $L^2$ relative to the stationary
odd-grid law of weights $2f(u/D)/D$, by summability of the
squared log near zero. By [JOINT §1][J] the latter law moves
under S to the stationary law on the next lower odd grid.
Each odd step has cost $v_2(3u+3^i)$ on the grid of
denominator $3^i$, $i\ge1$, of uniformly bounded second
moment. In detail the tail at j is $O(2^{-j})$ by counting
the progression $u\equiv-3^{i-1}\bmod 2^j$ with the
inverse-square envelope. For $2^j\le2\cdot3^i$ this uses
$O(2^{-j}+3^{-i})$. For larger modulus the first positive
member is at least half the modulus and the tail costs
$O(3^i 2^{-2j})$. Cauchy–Schwarz now gives (8).
Finally $\sum_r r w_d(r)\ll d$ by the binomial first
absolute moment and $b_d\asymp d^{-1/2}$. This proves (7)
with the stated grid marks in all cases.

## 3. Removing the weights and passing to slopes

Write
$$
             L_r^G(x)=3^{-r}\sum_{k\ge1}G_r(k) f((k-x)/3^r).
$$
These functions are uniformly bounded by the density envelope.
The divisible part of the sum gives exactly
$$
        C_r^G(3x)=L_{r-1}^{G\circ S}(x)-L_r^G(3x).
$$
For invariant G and the averaged hitting test,
$\|G\circ S-G\|_\infty\le1/d$. For the count test the
pointwise cost at odd y is at most $(2+\log_2 y)/d$.
In the displayed grid at $x=a$, a point $z=k/3^{r-1}$
goes to an odd $y\le (1+z)2^{r-1}$ after the nominal
$r-1$ steps (each S gives $1+Sx\le2(1+x)$).
The integral against the sampled density of $\log_2(1+z)$
is $O(1+\log_2(1+a))$ by the quadratic tail.
Thus the grid cost for the count test is $O((1+n+r)/d)$.
Since $\sum_r w_d(r)\ll\sqrt d$ and $\sum_r r w_d(r)\ll d$,
replacing $G\circ S$ by G costs $O(1)$ in all cases. The part with
$L_{r-1}^G(x)-L_r^G(x)$ telescopes to a bounded contribution
by monotonicity of the weights in r. Hence (7) becomes
$$
       Z_d(G,a)=\sum_{r\ge1} w_d(r)
                 [L_r^G(a)-L_r^G(3a)]+O(1).
$$
For $r>3n+10$ the bracket is $O_A((1+r)^{-A})$ by the
integral estimate [RESIDUAL (4)][L], using the argument of
[ZYGMUND §1](ZYGMUND.md) with displacement at most
$(2a+1)/3^r\ll 2^{-c r}$ for a fixed $c>0$. For the
remaining r use $|1-w_d(r)|\ll r^2/d$ from the binomial
ratio product. The resulting error is $O(n^3/d+1)$.
We can include $r=0$ and replace a by $a+t$ throughout,
averaging $0\le t\le1$, at an additional bounded cost by
the same grid estimate for bounded shifts.

Identity [ZYGMUND (2)](ZYGMUND.md) now gives (3). Its
regrouping holds for any G on the odd integers when the
mark on the right is $G_r$ here, since its proof uses
exactly the odd terminal after r odd departures. Finally
for invariant G use [WAVELETS (3)](WAVELETS.md) in the
distributional version of its §2. The constant dropped
there has bounded contribution to an average of mass one.
The high terms $l>0$ have uniformly bounded integral
against $\mathbf1_{[0,1]}(t)$ by [ZYGMUND §2](ZYGMUND.md).
In that telescoping argument the far endpoint now tends
to the ordinary mean by the ordinary density on the fixed
relative window for each a, still bounded. One may smooth
the indicator first and pass to the limit using the uniform
bounds for the residual series (7) of [ENERGY](ENERGY.md)
and continuity of P. This proves (4).

[S]: https://github.com/GettysburgResearch/collatz/blob/4aa2f2c275852dd43417bb4ea2a76965d7a806ca/research/coordinates-20261212/backward/SLIDING.md
[N]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/NOMINAL.md
[L]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/RESIDUAL.md

[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[J]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/JOINT.md
