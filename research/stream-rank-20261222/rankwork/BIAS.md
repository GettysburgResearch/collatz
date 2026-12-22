# A direct identity for the analytic-rank test

**PROPOSED.** The algebra here is self-contained. The Collatz application is conditional on the written trajectory results identified below.

The partition-rank comparison mentioned in [the original proposal](../Collatz-Analytic-Rank.md) can be removed from **every** rank argument in this folder. The key is that the transfer uses a bound on correlations with products of functions missing coordinates. An average of such products is enough.

## 1. Translate before restricting to the table

Let $\mathcal B$ be any $k$-linear form on finite-dimensional vector spaces over $\mathbb F_2$, $k\ge2$. For independent uniform vectors $Y_i$, set
$$
           \beta=\mathbb E_Y(-1)^{\mathcal B(Y)},\qquad
           r=-\log_2\beta.
$$
Averaging in the last variable shows that $\beta$ is the probability of the zero contraction there. It is positive, since the zero first vector suffices. Fix arbitrary vectors $x_i$. For $S\subseteq[k]$, let $(x_S,Y_{S^c})$ stand for the tuple taking $x_i$ on $S$ and $Y_i$ elsewhere. Multilinearity gives
$$
       \mathcal B(x+Y)=\mathcal B(x)+
         \sum_{S\subsetneq[k]}\mathcal B(x_S,Y_{S^c}).
$$
The left side has the law of $\mathcal B(Y)$, by translation invariance of the uniform measure on **full vector spaces**. Taking signs and averaging yields
$$
  \boxed{
  (-1)^{\mathcal B(x)}
      =2^r\,\mathbb E_Y
         \prod_{S\subsetneq[k]}(-1)^{\mathcal B(x_S,Y_{S^c})}. }       \tag{1}
$$
For each fixed $Y$, assign every proper subset to an index it omits. Multiplying the factors assigned to each index gives exactly $k$ signs, each missing that coordinate. Empty groups contribute 1.

Now take $x_i=e_{u_i}$, the basis vector indexed by the table input. Then $\mathcal B(x)=B(u)$ is the original binary table. These vectors need not be uniform in their ambient spaces. For **any** tuple law and any complex test $F(u)$, define
$$
   D(F)=\sup_{|g_i|\le1}
         \left|\mathbb E_u F(u)\prod_{i=1}^k g_i(u_{\ne i})\right|.
$$
The test $1$ is among the products. Equation (1) and $B=(1-(-1)^B)/2$ give
$$
         |\mathbb E B F|\le \tfrac12(1+2^r)D(F).                 \tag{2}
$$
No partition decomposition is constructed. In particular the algebraic cost is $2^r$ itself. The same argument allows arbitrary coordinatewise vector encodings in place of basis vectors, with the rank measured on the chosen ambient form.

## 2. Apply the identity only to the exponential sums

Let $U_i$ be uniform in $[N,2N)$, $i=1,\ldots,4$, $X=N^4$, $V=\prod_i U_i$, or use the general supports of [SPARSE](SPARSE.md). For a nonnegative weight
$$
       w_B(v)= X\mathbb E[B(U)[V=v]]
$$
the large-interval and binary-residue bounds follow from the unrestricted law. Apply (2) with
$F(U)=[V\in J]e(\theta V)$, $e(t)=\exp(2\pi i t)$. In the frequency and interval ranges of [Coarse §1][C], [SPARSE §§2–4](SPARSE.md) gives
$D(F)\ll (H_*/X)X^{-b}$ for some fixed $b>0$. The ordinary interval variant is included there. When $r=o(\log X)$, $2^r=X^{o(1)}$, so the selected weight retains a power saving. Apply the positive transfer once to that weight. Applying its unquantified limiting conclusion separately within the $Y$ average of (1) would lose control after multiplication by $2^r$.

Consequently, with $H$ the eventual basin indicator and $p$ its ordinary density,
$$
            \mathbb E[B(U)(H(V)-p)]=o(1).                         \tag{3}
$$
This uses only the degree-one, one-arm positive transfer in [Coarse][C] and the density input, which [ROOTS](ROOTS.md) derives from [PR 231, Record Cones][R]. For the late deadline use [LATE](LATE.md) with its extra clock inputs. For the central deadline use [CENTRAL](CENTRAL.md) with its stated inputs. Thus the comparison of partition and analytic ranks motivates this line of inquiry but is unnecessary for the resulting test. The outstanding step for convergence is a positive construction, for example the one-sided selector in [LATE §3](LATE.md).

[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
