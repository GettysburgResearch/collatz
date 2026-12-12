# A full expansion at fixed grade and fixed clock

**PROPOSED written result.** This uses [TILTED §2](TILTED.md)
and all the inputs there. It applies to the finite row of
[SQUARE](../harmonic/SQUARE.md), before its division by the
integer address y. The approximation uses the entire trit
distribution of the fixed-grade row.

## 1. Statement

Take a uniformly random binary word of length n with k ones.
Read bits from the output backwards, using the affine maps
$z\mapsto(3^b z+b)/2$, outermost first. Spread the resulting
modulo-$3^k$ law uniformly on each trit cylinder. Its density is
$$
      R_{n,k}(y)=\frac{3^k N_n(k,y)}{\binom nk}.
$$
Write $C_{n,k}$ for the variant conditioned to have **innermost**
bit one. This gives the analogous density for a uniform
composition of n into k positive gaps. Indeed a gap consists
in this order of some zeros followed by a one.

Fix $1<v\le2$ and a compact interval of $0<p<1$ with
$(1-p)^v+3^{v-1}p^v<1$. Put $p=k/n$ in that interval.
Use the density $D_p$ and its strong $L^v$ derivatives from
[TILTED](TILTED.md). For each fixed integer $r\ge0$,
$$
 \boxed{\displaystyle
     R_{n,k}=\sum_{j=0}^{2r}\frac{\delta_{n,k,j}}{j!}
                    \,\partial_p^j D_p + O_{L^v}(n^{-r-1}),}      \tag{1}
$$
uniformly as $n\to\infty$. Here
$$
 \delta_{n,k,0}=1,\qquad \delta_{n,k,1}=0,\qquad
 \delta_{n,k,j+1}=-\frac{j}{n-j}
       [(1-2p)\delta_{n,k,j}+p(1-p)\delta_{n,k,j-1}].
$$
Thus for example the first correction is
$-p(1-p)\partial_p^2D_p/(2(n-1))$. The same result holds
for $C_{n,k}$ with n,k in the coefficients and the parameter p
replaced by $n-1,k-1$ and their ratio. The estimates include
the central window $k=n/2+O(\sqrt n)$ at every fixed $1<v<2$.

In particular for either modulo-$3^k$ law, its discrete
entropy in nats satisfies
$$
     H=k\log3-\int D_p\log D_p\,dm+O(n^{-1}\log n) .             \tag{2}
$$
This gives a constant term in the subcritical range of
[PR 232, CRITICAL_TRITS (3)][C], which estimates the rate also
at and above the threshold. For (2) the parameter v can
be chosen uniformly on any compact subinterval
$0<p<\theta_*=0.6090897\ldots$. To see (2), (1) and the strong
first derivative put either density within $O(n^{-1})$ of
$D_p$ in $L^v$. For nonnegative a,b the change in $x\log x$
is bounded by
$$
 |a-b|\,[C+\log(1+a+b)+\log_+(1/|a-b|)] .
$$
Use Hölder for the first two terms and bound the last by
$|a-b|\log n+1/n$. Subtracting the continuous entropy
integral from $k\log3$ gives the discrete entropy.

## 2. Extracting the fixed count

Let $\mathbb E_{n,k}$ denote the binary law of (1),
$\mathbb E_p$ the iid Bernoulli-p law. Write $X_i=b_i-p$.
Then
$$
             \delta_{n,k,j}=\mathbb E_{n,k}\prod_{i=1}^j X_i .
$$
Indeed multiply $\sum_{i=1}^n X_i=0$ by this product and use
exchangeability and $X_i^2=(1-2p)X_i+p(1-p)$. For a test F
on the first t bits, possibly function-valued, we have exactly
$$
  \mathbb E_{n,k} F=
       \sum_{j=0}^t\frac{\delta_{n,k,j}}{j!}
                   \partial_p^j\mathbb E_p F                     \tag{3}
$$
where F is held fixed in the derivatives. Expand F in the basis
of square-free products of the $X_i$. For the expectation
at parameter $p+h$ the product of j such factors contributes
$h^j$, which proves the identity.

For $t\le n^{1/4}$ the sum starting at $j=2r+1$ is
$$
       O_{L^v,r}\left(
             n^{-r-1}(1+t)^{3r+3}\mathbb E_p\|F\|_v\right).      \tag{4}
$$
Indeed for $j\le t$ the recursion gives
$|\delta_{n,k,j}|\le (8t/n)^{\lceil j/2\rceil}$ by induction
for large n. The norm of the derivative divided by $j!$ is at
most $(C t)^j\mathbb E_p\|F\|_v$, by differentiating the
product weights on the compact interval. Pair consecutive
odd and even indices. The bounds then sum geometrically
with ratio $O(t^3/n)$.

## 3. A summable decomposition of the trit row

Use the length L and the clock decomposition from
[TILTED §2](TILTED.md). Fix the first $b=n\bmod L$ bits
individually and divide the remaining bits into L-blocks.
In each block reveal its clock. For $i=0,\ldots,(n-b)/L$
let $G_i$ be the trit density obtained by using the b bits
and the first i clocks with their conditional digit laws,
with Haar input for everything still to be read. For iid
bits this is precisely the conditional construction of
TILTED with b extra outer maps. For the fixed-count law the
conditional digit lists have the same independent uniform
choices when the clocks are given. In particular
$$
         R_{n,k}=\mathbb E_{n,k}
             \left[G_0+\sum_{i=1}^{(n-b)/L}(G_i-G_{i-1})\right].
$$
These functions of bits are independent of the parameter p.
On an infinite iid string put $F_i=G_i-G_{i-1}$ for $i>0$
and $F_0=G_0$. Each uses $t=b+iL$ bits, and uniformly in b
$$
  \mathbb E_p\|F_i\|_v\ll_A(1+t)^{-A},\qquad
  \sum_{i\ge0}\partial_p^j\mathbb E_p F_i=\partial_p^j D_p .
$$
In fact the extra b outer maps have bounded $L^v$ operator
norms and the claims follow from (5) of TILTED and its
derivative argument.

For $t>n^{1/4}$ discard these increments under the
fixed-count law at cost $O_A(n^{-A})$ for every A. Conditioning
on the exact count costs at most $O(\sqrt n)$ by Stirling at
$p=k/n$. For each remaining increment use (3)–(4). The
errors sum to $O(n^{-r-1})$ by the rapid bounds, and each
of the finitely many derivative sums can be extended to all
$i\ge0$ at cost $O_A(n^{-A})$. This proves (1).

## 4. The last bit and compositions

Remove a zero innermost bit to get the exact identity
$$
 C_{n,k}=\frac n k R_{n,k}-\frac{n-k}k R_{n-1,k}.
$$
To combine the expansions without changing the unknown
density's parameter by hand, take a common initial segment
of $t=L\lfloor n^{1/4}/(2L)\rfloor$ bits with no extra b bits.
Call its conditional clock density G. For each of the three
count laws $(n,k),(n-1,k),(n-1,k-1)$,
$$
            R_{N,K}=\mathbb E_{N,K}G+O_{L^v,A}(n^{-A})
                            \qquad(A>0).
$$
Indeed apply (3)–(4) to the increments on this segment.
The same derivative series results as in (1), since each
fixed-order derivative of $\mathbb E_p G$ differs from
that of $D_p$ by $O_{L^v,A}(n^{-A})$. Compare to (1) at
arbitrarily large r, using a slightly enlarged compact
interval containing all three parameters.
On this common segment,
$$
 \frac n k\mathbb E_{n,k}G-\frac{n-k}k\mathbb E_{n-1,k}G
       =\mathbb E_{n,k}[G\mid b_n=1]=\mathbb E_{n-1,k-1}G .
$$
Thus $C_{n,k}=R_{n-1,k-1}+O_{L^v,A}(n^{-A})$, giving the
composition version.

The error norm in (1) permits a large discrepancy on an
individual trit cylinder. No pointwise approximation at
prescribed integer outputs is claimed.

[C]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/CRITICAL_TRITS.md
