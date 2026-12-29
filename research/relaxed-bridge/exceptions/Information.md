# Concentration of information over translated windows

**Explore · PROPOSED.** This note investigates the buffered
primitive-energy argument in [rStation 422, §3][buffer] beyond
its stated geometric-gap interval. We prove a variance bound for
independent *additive* digits. The issue in applying it to
independent gaps is that their cumulative totals are random.

## 1. A martingale estimate

For a discrete variable $A$ on a finite or countable alphabet put
$R(A)=\mathbb E[(1-\log\Pr(A))^2]$, evaluating probabilities at
the realized outcome. Assume $R(A)<\infty$. For any filtration
$(\mathcal F_j)_{j\ge0}$ write $p_j(a)=\Pr(A=a\mid\mathcal F_j)$.
Then for any positive integer $B$,
$$
 \sum_{j\ge0}\mathbb E\left[
        \log^2\frac{p_{j+B}(A)}{p_j(A)}\right]
                      \le C B R(A) .                              \tag{1}
$$
Only sampled values enter, so zero conditional probabilities are
harmless.

Take the convex function $\phi(x)=-x\log^2 x+4x\log x$ on $[0,1]$
with $\phi(0)=0$. Since $\phi''(x)=2(1-\log x)/x$, its Bregman
divergence satisfies
$$
        \phi(y)-\phi(x)-\phi'(x)(y-x)\ge c y\log^2(y/x).
$$
For $y\le x$ the left side is at least $(x-y)^2/x$, sufficient
by the boundedness of $t\log^2(t)/(1-t)^2$ on $(0,1)$. For
$x\le y\le4x$ use $(x-y)^2/y$. For $y>4x$ integrate
$(y-t)\phi''(t)$ from $x$ to $y/2$, using $-\log t\ge\log(y/t)$.
With $y=p_{j+B}(a)$ and $x=p_j(a)$, the derivative term vanishes
under conditional expectation. If $x=0$ then also $y=0$ and we
set both sides to zero. Sum over $a$ and telescope separately at
each offset modulo $B$, bounding $\phi\le0$ at the top and using
Jensen at each initial level. This proves (1).

## 2. Additive digits

Let $A_1,\ldots,A_r$ be independent discrete variables with
finite $R(A_i)$. On $\mathbb Z_3$ let $X=\sum_i f_i(A_i)$ for
arbitrary fixed functions $f_i$. Put
$$
 L_{j,B}(X)=-\log\Pr(X\bmod3^{j+B}\mid X\bmod3^j)
$$
evaluated at the realized residues. Then
$$
            \sum_{j\ge0}\operatorname{Var} L_{j,B}(X)
                            \le C B\sum_{i=1}^r R(A_i).          \tag{2}
$$
Indeed with $Y_i=X-f_i(A_i)$ the conditional information given
$A_i$ equals $L_{j,B}(Y_i)$ by independence and translation.
Hence
$$
 L_{j,B}(X)-L_{j,B}(Y_i)
     =\log\frac{\Pr(A_i\mid X\bmod3^{j+B})}
                    {\Pr(A_i\mid X\bmod3^j)}.
$$
Since $L_{j,B}(Y_i)$ depends only on the other digits,
Efron–Stein bounds the variance by the sum of the second moments
of these differences. Apply (1) to each digit.

## 3. Primitive energy consequence

Write $P$ for the conditional distribution on $B$ consecutive
trits after $j$ lower trits. Its mean normalized primitive energy
is bounded by
$$
 K_{j,B}(X)=\mathbb E\left[
  \frac1{2\cdot 3^{B-1}}\sum_{\xi\in(\mathbb Z/3^B)^\times}
                   |\widehat P(\xi)|^2\right]
 \le \tfrac32\mathbb E\exp(-L_{j,B}(X)),
$$
by including all frequencies in Parseval. If
$\mathbb E L_{j,B}\ge\delta B$ and
$\operatorname{Var} L_{j,B}\le C_0 B$, then
$$
 K_{j,B}(X)\le \tfrac32(e^{-\delta B/2}+4C_0/(\delta^2 B)).       \tag{3}
$$
Consequently, if $\sum R(A_i)=O(r)$ and a region of $O(r)$ trits
has expected conditional entropy $\ge\delta r$, a positive fraction
of its length-$B$ windows have $K_{j,B}$ arbitrarily small for
sufficiently large fixed $B$ and then sufficiently large $r$.
Indeed the chain rule gives a sum of expected window entropies
at least $\delta Br-O(B^2)$, each at most $B\log3$. Apply (2)
with a sufficiently large constant $C_0$ to discard at most half
of the resulting high-entropy windows, then use (3).

[buffer]: https://rstation.ai/problems/collatz/papers/422/v1


## 4. The unresolved variance term for geometric gaps

Take independent positive geometric gaps $g_i$ of parameter
$\theta$, total $S_i$, mean $a=1/\theta$, entropy
$H=a\log a-(a-1)\log(a-1)$. Assume $H>\log3$. Write
$$
  X_r=\sum_{i\le r}3^{i-1}2^{-S_i},
       \qquad X=\lim_r X_r\quad\text{in }\mathbb Z_3.
$$
Take $c>a\log2/\log3$. For $r$ divisible by a large **fixed**
integer $b$, reveal $E$ consisting of each consecutive $b$-gap
block's total. Let
$$
  W_{r,j,B}(E)=H(X_r\bmod 3^{j+B}\mid X_r\bmod3^j,E=e)
                 \quad\text{at }e=E.
$$
Here $H(\cdot\mid\cdot)$ denotes conditional Shannon entropy.
The following is a sufficient condition for absolute continuity,
**not proved here**:
$$
 \liminf_{B\to\infty}\limsup_{\substack{r\to\infty\\b\mid r}}
 \frac1{rB^2}\sum_{r\le j\le\lfloor cr\rfloor}
                 \operatorname{Var}_E W_{r,j,B}(E)=0.             \tag{4}
$$
Only one sufficiently large fixed $b$ and one such $c$ are needed.

To see the distinction from (2), write $L_{r,j,B}$ for the window
information with the same conditioning, evaluated on the actual
word. Given $E$, distinct blocks are independent and each is
uniform on its compositions. All multipliers before a block are
fixed. Hence the block contributions to $X_r$ are additive
independent digits. Applying (2) and averaging,
$$
 \sum_{j\ge0}\mathbb E_E\operatorname{Var}(L_{r,j,B}\mid E)
                    =O_b(Br).
$$
Indeed for total $u$ the digit information is at most $u\log2$,
of bounded second moment at fixed $b$. Condition (4) concerns
the other term in total variance. Resampling a gap without
holding totals fixed also multiplies the entire later contribution
by a unit. The additive proof does not apply to that resampling.

For some $\delta>0$ and every sufficiently large fixed $b$ the
sum of expected single-trit entropies, conditioned on $E$ and the
preceding trits, over trits $r+1,\ldots,\lfloor cr\rfloor$ is
at least $\delta r$ for large $r$. Indeed the entropy of the
whole word given $E$ is $rH-(r/b)H(S_b)$ where $H(S_b)=O(\log b)$.
The real series defining $X$ has finite sum almost surely, since
$a>\log_2 3$ by $H>\log3$ and the strong law for $S_i$.
Thus $2^{S_r}X_r<3^{\lfloor cr\rfloor}$ with probability
tending to one. On this event $E$ and $X_r\bmod3^{\lfloor cr\rfloor}$
decode the full numerator and the word, as in
[Supply §3](Supply.md). Off that event the information loss is
$o(r)$ since $S_r$ has second moment $O(r^2)$ and there are at
most $2^{S_r}$ words of that total. Discarding the first $r$
trits costs at most $r\log3$.

Consequently under (4) we have the following. For some
$\eta>0$ depending only on $b,c,\theta$ and every $\epsilon>0$
we can pick $B$ arbitrarily large but fixed so that **for every
sufficiently large multiple $r$ of $b$** there exists
$j\in[(1+\eta)r,cr]$ with
$$
          \mathbb E_E K_{j,B}(X_r\mid E)\le\epsilon.              \tag{5}
$$
Indeed discard the first $\eta r$ excess trits at cost at most
$\eta r\log3+O(1)$. The chain rule in §3 gives expected window
entropy at least $\delta' B$ at a positive fraction of locations.
Use total variance and (4) to find such a location with variance
at most $\epsilon' B^2$, with $\epsilon'$ as small as needed.
The Chebyshev estimate (3) works with $C_0=\epsilon' B$.

## 5. From (5) to a density

We give the reduction using the buffered inequality of
[rStation 422, §3][buffer]. Put
$J_n^{(B)}=2\cdot3^{B-1}K_{n,B}(X)$ for the full law and index
windows by the number $n$ of preceding trits. This sequence is
nonincreasing in $n$. Indeed condition on the first gap and use
$X=2^{-g_1}(1+3X')$, where $X'$ has the same law. An affine unit
change preserves the sum of squared primitive coefficients at
each lower-residue node after the induced permutation. Revealing
extra data at a node can only increase its expected squared
coefficients by conditional Jensen.

For fixed $B$ choose $s$ such that the total $T$ of $s$
independent buffer gaps has atom probabilities modulo $2\cdot3^{B-1}$
at most twice the uniform probability. Such $s$ exists by Fourier
inversion since the support contains consecutive integers.
As $2$ generates the units modulo $3^B$, the multipliers $2^{-T}$
have the corresponding bound on the unit group. The order follows
from $v_3(4^d-1)=1+v_3(d)$ by binomial expansion.

For $j\ge r+s$ we have
$$
 J_j^{(B)}\le 2\,\mathbb E_E K_{j,B}(X_r\mid E)
                      J_{j-r-s}^{(B)}.                           \tag{6}
$$
Indeed reveal $E$, the entire buffer, the low $j$ trits of
$X_r$ and the low $j-r-s$ trits of the independent remaining
copy $X'$. These determine the low $j$ trits of
$X=X_r+\text{buffer terms}+3^{r+s}2^{-S_r-T}X'$.
The conditional block laws add independently up to translation.
Their Fourier coefficients multiply, with the second evaluated
at the first frequency times $2^{-S_r-T}$. Average its square
over the buffer at fixed $E$ and first frequency, using twice
the uniform bound, then sum the resulting products. This gives (6).

Fix any $\tau>1$. In (5) take
$2\epsilon<(\eta/(3c))^\tau$. For every sufficiently large $N$
choose $r=b\lfloor N/(bc)\rfloor$ and $j$ as in (5). Then
$n=j-r-s\in[\eta N/(3c),N)$ and monotonicity and (6) yield
$J_N^{(B)}\le(n/N)^\tau J_n^{(B)}$. Induction gives
$J_N^{(B)}=O(N^{-\tau})$.

To pass to one trit, note that every unit class modulo nine has
positive $X$-probability. This follows by fixing $g_2$ and varying
$g_1$ through $1,\ldots,6$. Let $p>0$ be the minimum conditional
second-trit probability at the two first-trit nodes. All subsequent
one-trit child probabilities are at least $p$ as well, by
conditioning on all but one of the gaps before the desired trit
and applying the same affine unit argument. At a fixed node let
$w_y$ be the conditional mass of a child string $y$ of length
$B-1$. Parseval at lengths $B$ and $B-1$ gives the sum over
primitive coefficients squared as
$$
      3^{B-1}\sum_y w_y^2
           \left(3\sum_l P(l\mid y)^2-1\right).
$$
Since $w_y\ge p^{B-1}$ at positive-depth nodes, averaging gives
$J_{n+B-1}^{(1)}\le(3p)^{1-B}J_n^{(B)}$ for $n\ge1$.
Thus the one-trit information decays faster than every power
under (4). As in [Supply §4](Supply.md), summability of the
expected relative entropy increments against Haar gives uniform
integrability of the cylinder densities and absolute continuity.

This argument leaves open whether (4), or just (5), holds in
the whole strict entropy-surplus region.
