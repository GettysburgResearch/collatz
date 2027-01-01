# Fractional and logarithmic powers separate escaping components

**Explore · PROPOSED.** We extend the quadratic probes in [Components](../Components.md). The fractional power theorem is unconditional. The logarithmic theorem uses the [OpenAI Schanuel preprint][sc] via [Powers §6](Powers.md), and the overlap estimate of Components with its prerequisites. One new step is that a single prime can change radicals in **several** columns at once. To rule out cancellation we put their putative relation on a two-dimensional torus, using the bounded returns of [Dilation §2](../Dilation.md).

## 1. Results

Use $T(2u)=u$, $T(2u+1)=3u+2$. For each positive squarefree integer $d$ put
$$
       F_d(u)=u^2+d,\qquad
       G_{x,d,\alpha,b}(t)=\sum_{n\ge0}
               F_d(T^n x)^\alpha\big(\log F_d(T^n x)\big)^b t^n
$$
for real $\alpha$ and integer $b\ge0$. Use differential independence and the fields $\mathcal K_0,\mathcal K_1,\mathcal K_2$ of [Powers §1](Powers.md). In each assertion below include every start in a given finite nonempty list, and **all** indicated $d,\alpha,b$.

Suppose the starts escape and their paths are pairwise disjoint.

* **C1.** The functions at $b=0$ and all nonintegral rational $\alpha$ are jointly differentially independent over $\mathcal K_1$.
* **C2.** Under the additional inputs above, the functions at all $\alpha$ and $b\ge1$ together with those at irrational $\alpha$ and $b=0$ are jointly differentially independent over $\mathcal K_2$.

In particular one may take the ordinary square root of every $F_d$ without any transcendence input. By [Components R3](../Components.md) we may add all negative integer powers to C1 over $\mathcal K_0$. Under the C2 inputs that larger family and C2 are jointly independent over $\mathcal K_0$, using the same inclusion of the jets in successive fields as in Powers. Conversely any single repeated trajectory or any pair of meeting trajectories defeats each independence assertion, by geometric summation or a linear relation after a time shift. This compares escaping components. It does not prove that any such component exists or exclude one.

## 2. Power classes at a single column

After allowing the shifts from polynomial linear forms in the jets, use a finite list of columns
$$
        X_a(n)=T^{n-i}(x),\qquad Z_a(n)=F_d(X_a(n)),
        \qquad a=(x,d,i),
$$
with $n$ sufficiently large and $i\ge0$ fixed. Keep distinct triples only.

For each integer $l\ge2$ and finite set $S$ of primes, at all but $o(N)$ dates in $[N,2N)$ some $p\notin S$ has $l\nmid v_p(Z_a(n))$. If this failed, on a positive proportion of dates on a subsequence one would have
$$
                       X_a(n)^2+d=h u^l
$$
with $h$ in a finite list of $l$-power-free integers supported on $S$. As in [Powers §2](Powers.md), select infinitely many pairs at the same positive bounded spacing $j$ with fixed branch, same $h$, and both $j$ and the intervening odd count $q$ divisible by $l$. For $X=X_a(n)$ and $X'=X_a(n+j)=\lambda X+c$ we have $\lambda=3^q/2^j\ne1$ and $c\ge0$ rational. Write $(X')^2+d=h v^l$. Then
$$
 v-\lambda^{2/l}u
    = h^{-1/l}\left(\frac{2c}{l}\lambda^{2/l-1}X^{2/l-1}
                                  +O(X^{2/l-2})\right).
$$
The left side belongs to a fixed rational lattice since $\lambda^{2/l}\in\mathbb Q$. For $l>2$ or $c=0$ it must vanish eventually. This would imply $(X')^2+d=\lambda^2(X^2+d)$ for infinitely many distinct $X$, impossible. For $l=2$, $c>0$, the limit $c/\sqrt h$ is irrational unless $h=1$. But then $X^2+d$ cannot be a square for large $X$. This proves the claim.

## 3. No linear cancellation of fractional powers on many dates

Take a nonempty finite list of pairs $(a,\alpha)$ with $\alpha$ rational and nonintegral, no duplicate pairs, and nonzero polynomials $P_{a,\alpha}\in\mathbb C[N]$. We claim that
$$
                \sum_{a,\alpha}P_{a,\alpha}(n)Z_a(n)^\alpha=0       \tag{1}
$$
holds on a set of density zero.

Let $l$ be a common denominator. Form the product over all independent choices $\varepsilon_a^l=1$ of
$$
                 \sum_{a,\alpha}
                    P_{a,\alpha}(N)(\varepsilon_a V_a)^{l\alpha}.
$$
It is a Laurent polynomial in the $V_a^l$ by invariance. Substitute $V_a^l=F_{d_a}(U_a)$ with $d_a$ the label of column $a$, and clear denominators by powers of these factors, obtaining a polynomial $R(N,(U_a))$. Equation (1) implies $R(n,(X_a(n)))=0$.

**Artificial returns.** If this last vanishing has positive upper density, there is an arbitrarily late date $n$ and a return map
$$
   L:(N,(U_a))\longmapsto
              (N+j,(\lambda_a U_a+c_a)),\qquad \lambda_a=3^{q_a}2^{-j},
$$
from a fixed finite list of simultaneous words of positive lengths $j$, for which
$$
                R\big(L^k(n,(X_a(n)))\big)=0\qquad(k\ge0).        \tag{2}
$$
We give the finite-rank argument, allowing arbitrary complex coefficients. For a bound $B$ list $R$ pulled back by every possible simultaneous word of length at most $B$, including zero. At a date $n$ take $I_n(B)$ to be the span of the listed polynomials vanishing at the date's point. There are finitely many possibilities, say $q(B)$, and dimension at most the fixed dimension $D$ of the polynomials through degree $\deg R$ (one may use the formal degree bound of the construction). For a fixed positive density $\eta$ attained infinitely often, make a finite list of increasing bounds beginning at zero, with more than $4D/\eta$ steps. At each step increase $B$ by an integer $K>8q(B)/\eta$.

At each date at most $D$ increases of dimension are possible. Hence along arbitrarily long intervals witnessing the density there is a step with $I_n(B)=I_n(B+K)$ except on at most $\eta/4$ of the dates. Among the surviving zeros there are two with equal span at spacing $1\le j\le K$, by partition into intervals of length $K$. The pair can be chosen arbitrarily late. Pullback by the intervening map sends the later span into the earlier span at $B+K$, thus preserves the common span. Since it contains $R$, iteration gives (2). This assertion imposes no repeated itinerary on the actual paths.

**Two independent dilation parameters.** Write $P_a=c_a/(1-\lambda_a)$ and $A_a=X_a(n)-P_a>0$, taking the date late enough for all possible returns. Equation (2) implies the polynomial identity
$$
         R\big(z,(P_a+A_a U V^{q_a})\big)=0
                        \quad\text{in }z,U,V .                    \tag{3}
$$
Indeed substitute $z=n+kj$, $U=2^{-kj}$, $V=3^k$. Distinct monomials in $U,V$ give distinct positive exponential bases in $k$. A sum of these with polynomial coefficients in $k$ vanishing for all $k$ has every coefficient zero, by dividing successively by the largest base.

Choose $z$ avoiding the zeros of all the $P_{a,\alpha}$. For a generic fixed $V\ne0$, the polynomials in $U$
$$
                         F_{d_a}(P_a+A_a U V^{q_a})
$$
have simple, mutually disjoint roots. The roots have form
$$
                 V^{-q_a}\frac{-P_a\pm i\sqrt{d_a}}{A_a}.
$$
Two can agree identically in $V$ only with equal $q_a$ and equal signs. Then the ratio of the positive rational numbers $A_a$ is a ratio of square roots of squarefree positive integers. This forces equal labels $d_a$, equal $A_a$, and then equal $P_a$ by real parts. The states at date $n$ coincide, impossible for distinct triples by simplicity and disjointness.

Near a root for one column, take its polynomial value as local parameter $w$. Every other column has analytic nonvanishing $l$-th roots there. On passing to $w^{1/l}$, each factor in the defining product of $R$ is a sum of analytic terms in $w$ and nonzero multiples of **distinct nonintegral powers** $w^\alpha$ from that column. Hence no factor vanishes identically, by Laurent expansion in $w^{1/l}$. The clearing factors also do not vanish identically. This contradicts (3), proving the claim.

## 4. Separating the radical terms

Apply the linearization of [Powers §4](Powers.md) to these functions directly, with no filter. We justify the sparsity condition for both C1 and C2. For one column the positions where $p\mid Z_a(n)$ have minimum spacing tending to infinity with $p$. At any fixed spacing the two polynomial tests have a nonzero resultant for each possible intervening word, after clearing denominators. Indeed a common root would require the affine branch to send $\pm i\sqrt{d_a}$ to one of the same two roots. Its positive multiplier $3^q/2^j$ cannot be one. A large prime avoids the finitely many resultants, proving the spacing. For $m$ columns and a common spacing lower bound $D_p\to\infty$, group the union at consecutive gaps less than $D_p/(m+1)$. Each group has at most $m$ positions, since $m+1$ successive positions in it would repeat a column at distance below $D_p$. Thus the bounded cluster argument of Powers applies, with $m$ possible offsets instead of two before thickening.

A relation as in C1 now yields a nonzero polynomial linear form in jets whose coefficients are unchanged by all sufficiently large prime twists of [Powers §5](Powers.md). In the notation above its $n$-th coefficient is
$$
                      \sum_{a,\alpha}P_{a,\alpha}(n) Z_a(n)^\alpha ,
$$
with nonzero polynomials after unused pairs are removed. Indeed $\theta^b$ at shift $i$ contributes $(n-i)^b$ and these polynomials are independent at a fixed shift. Use a common denominator $l$ and take $\zeta_l$ primitive. Subtracting the coefficient from its image gives
$$
        \sum_{a,\alpha}
          \big(\zeta_l^{l\alpha v_p(Z_a(n))}-1\big)
                                  P_{a,\alpha}(n)Z_a(n)^\alpha=0.
$$
For any one participating pair, apply §2 with the **reduced denominator of its exponent**. At all but $o(N)$ dates in $[N,2N)$ there is a sufficiently large $p$ making that multiplier nonzero. There are only finitely many possible multiplier vectors, so we have a nontrivial equation (1) on a positive proportion along a subsequence. This contradicts §3 and proves C1.

## 5. Separating logarithms and irrational powers

Assume the C2 inputs. For any fixed threshold $p_0$ the matrix
$$
                        (v_p(Z_a(n)))_{p>p_0,\ a}
$$
has full column rank at all but $o(N)$ dates in $[N,2N)$. Indeed use the first overlap estimate of [Components §1](../Components.md). Multiply rows by $\log p$ and divide columns by $\log Z_a(n)$. Each resulting column has sum tending to one in probability, since the fixed-prime contributions tend to zero there. The sum of coordinatewise minima of any two distinct columns tends to zero in probability. In a dependence normalize the largest coefficient modulus to one. Its column would be bounded coordinatewise by the sum of the others, so its mass would be at most the sum of its overlaps with them, impossible when all the stated errors are sufficiently small.

Use the prime data and derivations of [Powers §6](Powers.md) and the same linearization as in §4. For a nonzero form with coefficient polynomials $P_{a,\alpha,b}$ the derivations in $\log p$ give, for all sufficiently large $p$,
$$
    \sum_a v_p(Z_a(n))
          \sum_\alpha\sum_{b\ge1} b P_{a,\alpha,b}(n)
                     Z_a(n)^\alpha(\log Z_a(n))^{b-1}=0 .
$$
By rank the inner sums vanish separately at all but $o(N)$ dates. For any column actually using a logarithm, choose any prime divisor of its value above the fixed threshold, available there by the rank condition. The same separation of Laurent monomials and powers of the logarithm as in Powers §6 now gives a nonzero polynomial equation in $n$ and $Z_a(n)^{1/l}$ for some fixed $l$. This is impossible on a positive proportion of dates by the fixed-curve argument in [Powers §2](Powers.md), multiplying over roots of unity and then substituting $X_a(n)^2+d_a$ for the integral power. Thus all logarithmic terms are absent.

The remaining terms have irrational exponents. With the notation $\alpha=r_\alpha+\sum_j m_{\alpha,j}\beta_j$ in Powers, choose a coordinate $j$ used by some such exponent and use the Euler derivations in $p^{\beta_j}$. The same argument has $m_{\alpha,j}$ in place of the logarithmic derivative factor $b(\log Z_a(n))^{b-1}$ and again gives a fixed curve. No form remains, proving C2.

[sc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L155
