# Exact-grade inverse counts on individual source classes

**PROPOSED written theorem.** We use [LINEAR](LINEAR.md),
[BRIDGE](BRIDGE.md), [TILTED](TILTED.md) and, for the
small-bias result, [TWO_LISTS](../renewal/TWO_LISTS.md).
The analytical inputs include those of [CLOCKS](CLOCKS.md).
Compare the fair marked estimate in
[PROGRESSIONS (4)](../local/PROGRESSIONS.md).
We work at a prescribed grade including grades exponentially
unlikely under the fair law. The main term in the expansion
is the density at that grade's bias.

## 1. Statement

Use the shortcut map T on positive integers and let $q_n$
count odd inputs in n steps. Fix an **odd** modulus R and
any class a modulo R, both allowed to vary with n. Define
$$
         N_{n,k,a}^R(y)
      =\#\{x>0:T^n x=y,\ q_n(x)=k,\ x\equiv a\bmod R\},
       \qquad F_{n,k,a}^R(y)=\frac{3^k R}{\binom n k}
                                                N_{n,k,a}^R(y).
$$
These are periodic in $y\ge1$ with period $3^kR$.
Indeed for a chronological word of length n with k ones
write the affine formula $2^n y=3^k x+d_w$. It gives
one inverse x as desired exactly when
$$
                 2^n y\equiv d_w+3^k a\pmod{3^k R}.              \tag{1}
$$
Divisibility by $3^k$ permits each odd inverse $(2y-1)/3$
in turn, and all steps preserve positivity. Distinct words
give distinct x by their actual parities. In particular F
is a density with normalized counting measure, and $F^1$
is $R_{n,k}$ of BRIDGE, the superscript 1 denoting modulus
one with a omitted. We use the same notation for the
lift of $F^1$ to the full period.

Fix $1<v\le2$ and a compact interval of $p=k/n\in(0,1)$
satisfying
$$
                          (1-p)^v+3^{v-1}p^v<1.
$$
For some $c,\delta>0$, with $J_0=1+\log R\le\delta n$,
$$
 \boxed{\displaystyle
      \|F_{n,k,a}^R-F_{n,k}^1\|_v
                  \ll \exp(-c(\log n)\log(n/J_0)).}              \tag{2}
$$
The norm is for uniform probability modulo the full period.
The estimate is uniform in a. Consequently (2) gives
any prescribed inverse power of n on taking $\delta$
small enough depending on that power. One also has
$$
 \boxed{\displaystyle
     \left\|\sum_{a\bmod R}
        \left|\frac{3^k N_{n,k,a}^R(y)}{\binom nk}
                               -\frac{F_{n,k}^1(y)}R\right|
              \right\|_{L^v(y\bmod 3^k)}
            \ll \exp(-c(\log n)\log(n/J_0)).}                    \tag{3}
$$
Indeed as a varies, the $F^R_{n,k,a}(y)$ run through the
values of $F^R_{n,k,0}$ on all R lifts of y by (1).
Use Jensen. This gives a simultaneous comparison of the
entire row of source classes at the target, with the
displayed weighting.

For every fixed integer $b\ge0$, after shrinking $\delta$
depending on b,
$$
     F_{n,k,a}^R
        =\sum_{j=0}^{2b}\frac{\delta_{n,k,j}}{j!}\,
                              \partial_p^j D_p
                                  +O_{L^v}(n^{-b-1})              \tag{4}
$$
by [BRIDGE (1)](BRIDGE.md), with exactly its coefficients.
Here and below write $R=3^e D$, $3\nmid D$. View the
functions on $\mathbb Z_3\times\mathbb Z/D$ with product
Haar probability, lifting the residue functions by reduction
modulo $3^{k+e}D$ and using the first coordinate alone for
$D_p$. In particular $F^1$ has its original $L^v$ norm.
For every compact subinterval of $0<p<0.6090897\ldots$,
where the upper endpoint solves $H(p)=p\log3$ for binary
entropy H, there exists such a v.

For compact subintervals of **$0<p<1/5$**, (2) and (4)
hold also in the sum of absolute Fourier coefficients
on this product group, with the coefficients weighted by
$(1+h)^B$ for any fixed $B\ge0$. Here h is the least
trit depth through which the first coordinate of the
character factors. The constants may depend on B.
In particular in this range
$$
 \boxed{\displaystyle
       N_{n,k,a}^R(y)=\frac{\binom n k}{3^k R}
                         (D_p(y)+O(1/n))}                        \tag{5}
$$
for **every** positive integer y. By TWO_LISTS (1)
the main factor $D_p(y)$ in parentheses is bounded below
on every unit, uniformly over the compact p interval.

We can also restrict the count to **odd inputs x** if
we normalize using $\binom{n-1}{k-1}$, using $n-1,k-1$
for the expansion coefficients and p. Indeed the first
odd step identifies this variant exactly with
$F_{n-1,k-1,a'}^{3R}$ for
$a'\equiv(3a+1)2^{-1}\bmod 3R$ by (1). Thus (4) and (5)
hold with these changes. For (2) and (3) compare the two
odd-input variants via their common approximation by
$F_{n-1,k-1}^1$, with the same rate after adjusting constants.

## 2. Fourier lifts from the source

For a block of L raw bits with clock t use the conditional
digits of TILTED §2. We write $M=2^L$ and $Q_t=3^{r_t}$.
The random map from this block is $(Q_t z+d)/M$,
where the conditional squared Fourier transform of d
is $w_t$ as in LINEAR. First use n equal to l full blocks,
with independent clocks at bias p. Fix the clocks in
**chronological** order $t_0,\ldots,t_{l-1}$ and write
$k'=\sum_i r_{t_i}$, $N=3^{k'}R$. The conditional law
of the residue given by (1) with $k'$ in place of k
defines a density U modulo N. Denote by V the lift of
its marginal modulo $3^{k'}$.

The difference $U-V$ retains exactly the characters
$\xi\bmod N$ with $R\nmid\xi$. At such a character the
squared modulus of the Fourier coefficient is
$\prod_{i<l}w_{t_i}(x_{i+1})$, where
$$
          x_{i+1}\equiv
       \frac{\xi\, M^{-(l-i)}\prod_{a>i} Q_{t_a}}N\pmod1 .       \tag{6}
$$
Here negative powers of M in the numerator are taken
modulo N, and a in the product runs only over the block
indices. The affine formula proves this by independence
of conditional digits. The source shift has modulus one
as a phase. Taking $x_0=\xi M^{-(l+1)}/R\bmod1$, the phases
in (6) give the lifts of LINEAR with starting phase
nonzero. The correspondence with all such lifts is
bijective. Indeed $x_l$ recovers $\xi\bmod N$, and
there are $(R-1)3^{k'}$ lifts by counting forward.

For $R>1$, Parseval now gives
$$
                         \|U-V\|_2^2=Z_l(R).                      \tag{7}
$$
The trivial bound on the 1-norm is two. For
$q=v/(v-1)\ge2$, interpolation gives
$$
                  \|U-V\|_v\le2^{1-2/q} Z_l(R)^{1/q}.
$$
For a sufficiently large fixed block length the hypotheses
of LINEAR hold uniformly by [TILTED (4)](TILTED.md).
Thus the expected norm satisfies (2) with l in place
of n. The case $R=1$ of (2) is immediate.

If there are $n-lL<L$ remaining bits take them outermost
and expose individually. Their affine map sends the two
densities to the corresponding full densities, with
operator cost at most $3^L$ in each $L^v$, since an
extra grade u embeds the old group of residues into
the new group of $3^u$ times the size. The lift of the
coarse law is still the lift after this map. Thus the
expected norm has the same bound as for full blocks.
Conditioning on total grade k costs $O(\sqrt n)$ by
Stirling at $p=k/n$, since the event is measurable in
the exposed clocks and remaining bits. The conditional
word law is precisely uniform at grade k. Apply the
triangle inequality and shrink $\delta$ to absorb the
polynomial cost and the fixed change from l to n.
This proves (2) and hence (3) and (4).

## 3. Absolute Fourier convergence for the smaller biases

Use instead the clocks and two lists constructed in
[TWO_LISTS §3](../renewal/TWO_LISTS.md). Each list obeys
the clock hypotheses of LINEAR at $q=1$ by (6) there.
Conditional on the clocks, use independent choices on
the two lists. The multiplier of each block stays the
same, and its translation numerator is the sum of the two
independent list contributions. Thus on the high characters
$R\nmid\xi$, the modulus of the coefficient of U is the
product of the two individual moduli. By (6) here and
Cauchy–Schwarz on these characters and then on the clocks,
$$
 \mathbb E\sum_{\xi\bmod N}|\widehat{U-V}(\xi)|
       \le\mathbb E\sqrt{Z_l^{(1)}(R) Z_l^{(2)}(R)}
       \le \sqrt{\mathbb E Z_l^{(1)}(R)\,\mathbb E Z_l^{(2)}(R)} .
$$
Each $Z_l^{(i)}$ uses its own list masks and the full
multiplier sequence. The same argument works with the
remaining exposed bits by a bounded factor, since the
pullback on characters has at most $3^L$ preimages per
character. Apply LINEAR (1), absorb the trit weight
$O_B((1+n)^B)$ and condition on grade as above. This gives
(2) in the weighted Fourier norm. The expansion (4) now
uses the version of BRIDGE proved in TWO_LISTS §5.
This proves the claims including (5).

Neither the uniform bound at small p nor the mean norm at
the fair bias bounds the exceptional moving addresses of
[SQUARE](../harmonic/SQUARE.md).
