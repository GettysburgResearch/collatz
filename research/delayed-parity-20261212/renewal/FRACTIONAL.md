# Fractional Fourier norms and strong moments above two

**PROPOSED written theorem.** This extends [TWO_LISTS](TWO_LISTS.md)
from absolute Fourier convergence to a continuum of Fourier
norms. We use the hypotheses and analytical inputs of
[LINEAR](../trits/LINEAR.md), including [CLOCKS](../trits/CLOCKS.md).
We give the corresponding [BRIDGE](../trits/BRIDGE.md) and
[SOURCES](../trits/SOURCES.md) statements as well. The latter
two also admit truncation at order proportional to $\log n$.

## 1. Statement

Let $D_p$ denote the ternary density of the Bernoulli-p affine
series of [TILTED](../trits/TILTED.md). Equivalently its
independent gaps have probabilities $p(1-p)^{g-1}$, $g\ge1$.
Write
$$
  1\le q\le2,\qquad v=q/(q-1),\qquad
               0<p<\frac{2}{1+3^{2/q}},                          \tag{1}
$$
with $v=\infty$ at one. Work on a compact interval of biases
in (1), at fixed q. For a character of $\mathbb Z_3$ let h
be its trit depth and define
$$
     \|f\|_{q,B}^{\mathcal F}=
           \left(\sum_{\chi}(1+h(\chi))^{qB}
                                |\widehat f(\chi)|^q\right)^{1/q}
                           \qquad(B\ge0).
$$
Use the same notation on $\mathbb Z_3\times\mathbb Z/D$ for
any integer D prime to 3, using just the first-coordinate
depth and summing over **all** characters. Measures are Haar
probability in the original variables and counting measure
in frequency. By Hausdorff–Young this norm controls $L^v$.

* The map $p\mapsto D_p$ is smooth in every such norm. If
  $W_{p,j}$ is its projection to the first j trits, then
  for each fixed nonnegative integer r,
  $$
       \|\partial_p^r(D_p-W_{p,j})\|_{q,B}^{\mathcal F}
                   \ll_{r,B} e^{-c\log^2(2+j)}                   \tag{2}
  $$
  for some $c>0$. In particular $D_p\in L^3$ throughout
  $0<p<2/(1+3^{4/3})=0.37546\ldots$. For each $p<1/2$ we
  obtain an explicit range of strong exponents above two.

* Take $p=k/n$ in this interval and $R_{n,k}=3^k N_n(k,\cdot)/
  \binom nk$ as in BRIDGE, the density from n bits at prescribed
  grade k. There is a fixed $\kappa>0$ such that with
  $b=\lfloor\kappa\log n\rfloor$,
  $$
      \left\|R_{n,k}
        -\sum_{i=0}^{2b}\frac{\delta_{n,k,i}}{i!}
                                    \partial_p^i D_p
                    \right\|_{q,B}^{\mathcal F}
                          \ll_B e^{-c\log^2 n}.                   \tag{3}
  $$
  Here $\delta_{n,k,i}$ is the expectation of the product of
  the first i bits centered at p, given the count, with empty
  product one. For any fixed b the error is $O_{B,b}(n^{-b-1})$.

* For an odd source modulus R and residue a, put
  $$
       F^R_{n,k,a}(y)=\frac{3^k R}{\binom nk}
            \#\{x>0:T^n x=y,\ q_n(x)=k,\ x\equiv a\bmod R\}.
  $$
  With $R=3^eD$, lift this periodic function of y to
  $\mathbb Z_3\times\mathbb Z/D$ as in SOURCES. For some
  $c,\delta>0$ and $J_0=1+\log R\le\delta n$,
  $$
      \|F^R_{n,k,a}-R_{n,k}\|_{q,B}^{\mathcal F}
                    \ll_B\exp(-c(\log n)\log(n/J_0)).            \tag{4}
  $$
  Thus (3) holds also for this row with the error increased
  by (4). The constants in (4) may depend on B. The entire
  row estimate SOURCES (3) in $L^v$ follows too, by the
  same Jensen argument. All assertions for counts also
  hold with x required odd and with $\binom{n-1}{k-1}$ in
  the normalization, using $n-1,k-1$ and their ratio in
  the expansion. For (4) this follows by comparing both
  odd-source variants to $R_{n-1,k-1}$ as in SOURCES §1.

This range is sufficient. It gives neither sharp strong
thresholds at $v>2$ nor a pointwise estimate at the fair bias.
At $q=1$ the uniform result is that of TWO_LISTS and SOURCES.

## 2. Overlapping groups of digit lists

We may prove the claims for rational $q=2r/J$ with
$1\le r\le J\le2r$. Indeed for any irrational q a smaller
such rational can be chosen preserving (1) on the compact set.
Its Fourier norm bounds the requested one.

Use $L=2+Km$ raw bits per block, $M=2^L$, and reveal the
same clock as in TWO_LISTS §3, with the independent coin
now uniform on J colors. Thus h counts ones in the first
pair, $u_i$ those in the successive K pieces of length m,
and $Q=3^{h+\sum_i u_i}$. Given the clock assign the pair
to the chosen color. Assign each m-bit piece in succession
to a color of currently least total
$\sum\log\binom m{u_i}$ over its m-bit pieces, with fixed
tie-breaking. The J totals always differ by at most
$m\log 2$.

For $1\le l\le J$ let $S_l$ be the r colors starting at l
in cyclic order. Its digit list consists of the
contributions to (5) of TWO_LISTS from these colors, keeping
the complete exponents of three. For the initial pair with
$h=1$ use the one second and include the independent swap
as a mask if the pair belongs to $S_l$. The choices within
the group are independent given the clock since preceding
piece counts are fixed. Every color is contained in
exactly r of the groups.

Let $d_l$ be the list size for this group excluding the
swap. Distinct choices are distinct modulo M by looking
at the last differing bit as in TWO_LISTS §3. Grade zero
gives just zero. Each group has a positive probability clock
with the dyadic test from its swap, and
$$
                 d_l\ge 2^{-rm}
                     \left(\prod_{i=1}^K\binom m{u_i}\right)^{r/J}.
$$
In particular using $r/(qJ)=1/2$ we have
$$
 \begin{aligned}
   \mathbb E(Q/d_l)^{1/q}
     &\le 2^{rm/q}(1-p+3^{1/q}p)^2
         \left(\sum_{u=0}^m\binom mu^{1/2}
                      (3^{1/q}p)^u(1-p)^{m-u}\right)^K\\
     &\le 2^{rm/q}(1-p+3^{1/q}p)^2
          \left(\sqrt{m+1}
             \big((1-p)^2+3^{2/q}p^2\big)^{m/2}\right)^K .
 \end{aligned}                                                    \tag{5}
$$
The base inside the m-th power is strictly below one by
(1). First choose m and then K sufficiently large to make
(5) strictly below one uniformly for all groups and p.
The clocks have strictly positive probabilities,
nonconstant grade and positive mean log drift
$L(\log2-p\log3)$. Thus LINEAR applies to each group
at **the same q**.

## 3. Fractional Fourier sum

Consider a fixed string of j clocks. Write U for the
density from these blocks with Haar input and V for
the one omitting the innermost block. On the band of
characters seen by U but above the depth of V, the modulus
of each coefficient of $U-V$ is the product of J moduli
$m_i(\chi)$ from the individual colors. This is exactly
the conditional independence in TWO_LISTS §4, with the
same multipliers for every color. In the notation of
LINEAR, for each l the sum of
$\prod_{i\in S_l}m_i(\chi)^2$ on this band equals
$Z_j^{(l)}(1)$ using the group list with the clocks in
chronological order. This follows from the lift bijection
in TWO_LISTS §4, which does not depend on how digits are
assigned. Outside the band $U-V$ vanishes in frequency.

Alternatively fix $R>1$, let U use the source class in
SOURCES §2 and take V to be the lift of the marginal
ignoring that class. The new band consists of characters
$\xi$ with $R\nmid\xi$ on the period
$3^{\sum{\rm grades}}R$. Here too the coefficient moduli
on the band factor into the same color moduli evaluated
at the new phases. The source phase contributes modulus
one. By SOURCES (6) the squared products again sum to
$Z_j^{(l)}(R)$, now starting at
$x_0=\xi M^{-(j+1)}/R\bmod1$ with M inverted modulo R.

In either setting use Hölder on the band:
$$
  \begin{aligned}
    \sum_\chi |\widehat{U-V}(\chi)|^q
        &=\sum_{\chi\text{ in band}}
               \prod_{l=1}^J
                  \left(\prod_{i\in S_l}m_i(\chi)^2\right)^{1/J}\\
        &\le\prod_{l=1}^J Z_j^{(l)}(R)^{1/J}.
  \end{aligned}
$$
Take the q-th root, then Hölder over the clocks, to get
$$
       \mathbb E\|U-V\|_{q,0}^{\mathcal F}
          \le\prod_{l=1}^J
                \left(\mathbb E Z_j^{(l)}(R)^{1/q}\right)^{1/J}
          \ll \exp(-c(\log j)\log(j/J_0))                         \tag{6}
$$
for $J_0\le\delta j$ by LINEAR (1). The groups overlap,
so independence between group transforms would be false.
It is needed only between colors conditional on the clock.

For (4) use $j=\lfloor n/L\rfloor$ with R greater than
one and expose the remaining outer bits individually as
in SOURCES. An additional outer map of grade u has at
most $3^u$ preimages per character under pullback, hence
bounded cost since $u\le L$. The maximum trit depth is
$O(n)$ including e. Conditioning on total grade k costs
$O(\sqrt n)$ as in SOURCES §2. Absorb the two polynomial
costs, including the factor $(1+O(n))^B$, by decreasing
$\delta$ and c. For $R=1$ (4) holds identically.

For (2) sum (6) with $R=1$ over the successive blocks,
including any fixed number of p derivatives as in
TWO_LISTS §4. Derivatives of fixed order cost polynomial
factors, as does the trit weight since the depth through
j blocks is at most jL. The series yields the density
of the stated law by testing cylinders. For the error
beyond t trits only increments with $j>t/L$ matter.
Their sum gives (2), decreasing c again.

## 4. Growing truncation order

Use the decomposition of BRIDGE §3, first exposing the
$n\bmod L$ outer bits. For every increment F at total
prefix length t, including the initial outer term, (6)
with modulus one gives
$$
         \mathbb E_p\|F\|_{q,B}^{\mathcal F}
                              \ll e^{-c_0\log^2(2+t)} .
$$
This bound also holds for the continued infinite series.
An increment is a fixed function of the t bits and
independent auxiliary colors. Its iid expectation's
i-th derivative divided by $i!$ costs at most
$(C(1+t))^i$ times this bound by differentiating the
product probabilities. In particular for each i the
derivative series converges in norm.

For $t>n^{1/4}$ the fixed-count increments are negligible
at the error in (3) by the same conditioning cost as in
§3. The iid derivative tails there, even after summing
through $2b$ and bounding $|\delta_{n,k,i}|\le1$, are
also negligible if $\kappa>0$ is sufficiently small
compared with $c_0$. Indeed on this range
$(C(1+t))^{2b}\le e^{(c_0/2)\log^2(2+t)}$ for large n.

For the shorter increments use BRIDGE (3) exactly.
By its recursion $|\delta_{n,k,i}|\le (8t/n)^{\lceil i/2\rceil}$
for $1\le i\le t$. Pairing successive odd and even indices
as there, the total error beyond $2b$ is at most
$$
      C'\left(\frac{C'(1+t)^3}{n}\right)^{b+1}
                         \mathbb E_p\|F\|_{q,B}^{\mathcal F}
$$
for a fixed $C'$ and all sufficiently large n. The ratio
is $O(n^{-1/4})$, proving (3) on summing. For fixed b
instead sum the resulting fixed polynomial in t against
the increment bounds to get $O_{B,b}(n^{-b-1})$.
This last argument also applies to [TILTED](../trits/TILTED.md)
throughout its strict range $1<v\le2$ in the original
$L^v$ norm, by using LINEAR at $q=v/(v-1)$ in the
interpolation of TILTED (5).
