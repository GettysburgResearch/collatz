# Powers of the ternary density recover a different stationary law

**PROPOSED.** The moment comparison in [Pressure](PRESSURE.md) has an exact limiting constant. Raising the density to a power v changes the effective parameter from 2 to $2v$. The change holds in total variation on **all but any diverging number of the trits**. At positive odd integers the same operation counts synchronized mergers and yields a separate limit. Neither passage licenses interchanging the bulk and integer limits.

## 1. Taking powers in the bulk

Keep $h_q(z;u)$, $\lambda_u$ and $\sigma_u$ of [Mass](MASS.md). Take
$$
         v>v_0=\log_4\left(\frac1{1-\log_3 2}\right).
$$
In particular $2v>1$. On $\mathbb Z/3^q$ give residue z mass
$$
   A_q(z)=h_q(z;2)^v/\lambda_{2v}^q,\qquad
   Z_q=\sum_{z\bmod 3^q} A_q(z).
$$
Then $Z_q$ tends to a finite strictly positive constant $C_v$. It increases weakly for $v>1$ and decreases weakly for $v<1$. For every $0\le d\le q$, writing superscript $[d]$ for projection,
$$
 \boxed{\quad
 \|A_q^{[d]}-C_v\sigma_{2v}^{[d]}\|_1
        \le |Z_q-Z_{q-d}|+|Z_{q-d}-C_v| .\quad}                 \tag{1}
$$
The right side vanishes for $q-d\to\infty$. In this convention the norm is the sum of absolute differences of masses.

For each $a\ge1$ the map $F_a(y)=(3y+1)/2^a$ injects the trit space of depth $q-1$ into depth q. Raise [Mass (1)](MASS.md) to the power v. The result after rescaling dominates
$$
 \sum_{a\ge1}(1-4^{-v})4^{-v(a-1)}(F_a)_* A_{q-1}
$$
when $v>1$, and is dominated by it when $v<1$. This proves monotonicity by summation. Iterating d steps preserves the direction of domination. Projection onto the first d trits, starting at the units digit, removes all dependence on the input apart from its total mass. The comparison is now with $Z_{q-d}\sigma_{2v}^{[d]}$, and the signed error has one sign and total variation $|Z_q-Z_{q-d}|$. This proves (1) once the assertion on the limit is proved.

For $v>1$, [Pressure (1)](PRESSURE.md) provides the required uniform upper bound, and $Z_0=1$. For $v=1$ the equality is exact. For $v_0<v<1$ use words of q blocks carrying the normalized weights proportional to $P(w)^v$ from Pressure. Under these weights the block sizes a are independent geometric variables of parameter $1-4^{-v}>\log_3 2$. Thus the mean of $\log(2^a/3)$ is negative. By the strong law, in forward block order the real corrections $R_w$ are tight uniformly in q, since their infinite prefix product series converges almost surely. Retain $R_w\le B$ for B fixed sufficiently large to keep at least half the normalized mass. At every cylinder and length there are at most $\lfloor B\rfloor+1$ retained words by the intercept argument. In a nonempty cylinder, if the largest retained weight is b, the sum of the v-th powers of retained weights is at most
$$
    (\lfloor B\rfloor+1)b^v/(1-4^{-v}).
$$
The full mass of this cylinder raised to v is at least $b^v$. Summing proves a uniform positive lower bound on $Z_q$, as required.

## 2. At ordinary integers the power counts different launches

Fix an integer $v\ge2$ and let $S$ be the positive next-odd map. On escaping odd launches put $x\sim y$ if $S^j x=S^j y$ for some **common** j. This is finer than merely meeting at possibly different times. For its classes B put
$$
    m_B=\sum_{y\in B}H(y)^{-2},
$$
where $H$ is the limiting corrected height from [Edge](../rigid/EDGE.md). Then
$$
 \boxed{\quad
  \lim_{q\to\infty}\sum_{z>0\ {\rm odd}}
       \left(\frac{h_q(z;2)}{z^2}\right)^v
       =\sum_B m_B^v .\quad}                                      \tag{2}
$$
Indeed expand the v-th power by [Mass (2)](MASS.md). For each v-tuple of launches, the indicator of synchronous equality is nondecreasing with q. The weight converges to zero unless all launches escape. The product of the reciprocal squares of the launches dominates, summably on the entire tuple space. Dominated convergence proves (2).

The limit in (2) is strictly positive on any escape, regardless of how many launches have merged. It also always satisfies
$$
  \sum_B m_B^v\ \ge\
       \frac{1-16^{-v}}{(1-1/16)^v}\lim_{q\to\infty} M_q(2v).
$$
Partition odd launches by their first odd successor. Each nonempty group consists of $y_j=4^j y_0+(4^j-1)/3$ for $j\ge0$, where $y_0$ uses the smallest valid positive halving count. These are all the possible counts since they lie in one parity class. They either all escape or all fail to escape. In the first case $H(y_j)=4^jH(y_0)$, giving the displayed ratio by geometric summation before any later mergers. This comparison also holds at each finite $q\ge1$ with $H_q$.

## 3. What is missing

The bulk comparison has a vanishing additive error only after normalization by the growing factor $\lambda_{2v}^q$. At the positive edge (2) the required unnormalized error must already tend to zero. For example a single fixed launch on an escape contributes asymptotically $H(y)^{-2v}>0$ at its moving endpoint in (2), while its normalized contribution to (1) is exponentially small. This is why simultaneous knowledge of the bulk at many powers and almost all trit depths has not yet settled the edge.
