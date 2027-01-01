# Sparse ordinary supports and differential algebraicity

**Explore · PROPOSED, elementary.** This supplies a last step for the prime-shift arguments in [Exponential](../Exponential.md) and [Polynomial](../reciprocity/Polynomial.md). It applies to any coefficients, including factorial weights. There is no growth or integrality assumption.

## 1. A gap lemma

Let $F(t)=\sum_{n\ge0} a_n t^n\in\mathbb C[[t]]$. Suppose its support $S=\{n:a_n\ne0\}$ is infinite and for some constant $K$,
$$
                    |S\cap[u,2u]|\le K\qquad(u\ge1).
$$
Then $F$ satisfies no nonzero algebraic differential equation over $\mathbb C(t)$.

Write $\theta=t\,d/dt$. If there were such an equation, clear denominators and use the triangular change of derivatives to write it as
$$
            \sum_{c=0}^C t^c P_c(F,\theta F,\ldots,\theta^r F)=0 .
$$
Let $d\ge1$ be the largest total degree in the polynomials $P_c$, and take $c_0$ least having a nonzero homogeneous part $P$ of degree $d$. Put $v(n)=(1,n,\ldots,n^r)$. The polynomial
$$
    A(n_1,\ldots,n_d)=[z_1\cdots z_d]\,
                  P\left(\sum_{i=1}^d z_i v(n_i)\right)
$$
is nonzero. Indeed this is the polarization of $P$ tested on vectors spanning the jet space by Vandermonde.

We will find large distinct support indices $n_1>\cdots>n_d$ with $A(n_1,\ldots,n_d)\ne0$ such that
$$
       c+\sum_{j=1}^q s_j = c_0+\sum_{i=1}^d n_i,\quad
       0\le c\le C,\quad s_j\in S,\quad q\le d,\quad
                           c\ge c_0\text{ if } q=d                 \tag{1}
$$
forces $q=d$, $c=c_0$ and the same indices up to permutation. The corresponding coefficient of the equation will then be $A(n_1,\ldots,n_d)\prod_i a_{n_i}\ne0$.

## 2. Choosing the indices

Fix $\delta\in(0,1/2)$ so small that $(1-\delta)^K>1/2$. There are infinitely many $n\in S$ having no element of $S$ strictly between $(1-\delta)n$ and $n$. Otherwise the last $K$ predecessors of any sufficiently large support index would all lie above half its value. Call these indices candidates.

We need a uniform finite exclusion rule. For **any** $T\ge0$, forbid $n\in S$, $n\ge1$, if some sum $U$ of at most $d$ support indices, each greater than $10n$, satisfies
$$
                       \delta n/2\le U-T\le 2n .                  \tag{2}
$$
Only $O_{K,d,\delta}(1)$ indices are forbidden, independently of $T$. To see this, reveal the summands from largest to smallest. At any proper prefix of this list write $R$ for $T$ minus the sum so far. The remaining sum is $R+(U-T)$, and it exceeds $10n$. Hence $R>8n$ and the next largest summand lies in $[R/d,2R]$. There are boundedly many choices by the octave hypothesis, also when $R/d<1$. This gives a tree of bounded branching and depth at most $d$, independent of $n$. For each terminal sum with $U>T$ all possible $n$ lie in $[(U-T)/2,2(U-T)/\delta]$, another bounded number of choices. This proves the rule.

Choose $n_i$ among the candidates with
$$
        n_d>100(C+1)/\delta,\qquad
        n_{i+1}<\frac{\delta}{100d}\,n_i .
$$
At step $i$, impose the exclusion rule with $T_i=\sum_{h<i}n_h$. Also preserve nonvanishing of $A$ as a polynomial in the remaining variables. This costs at most $\deg A$ further exclusions, by taking one nonzero coefficient in those variables. For a formal order of choice, first reserve $d$ finite groups of candidates, each larger than the total uniform exclusion bound. Choose the groups from bottom to top with the required separation between groups. Now select the indices from top to bottom, one per group.

In (1) each disjoint band $[n_i/(10d),10n_i]$ must contain a summand. Otherwise the sum $U$ of the larger summands differs from $T_i$ by
$$
          n_i+\sum_{h>i} n_h + c_0-c
                   -\sum_{s_j<n_i/(10d)} s_j ,
$$
between $\delta n_i/2$ and $2n_i$. This contradicts (2). Thus there is exactly one term per band. Write it as $s_i$. If $s_i<n_i$, the candidate property gives $n_i-s_i\ge\delta n_i$. Now take $U=\sum_{h<i}s_h$, with each term greater than $10n_i$. Since $\sum_{h>i}s_h\le10d n_{i+1}<\delta n_i/10$ for $i<d$, and the sum is zero at $i=d$, again
$$
              U-T_i=n_i-s_i+\sum_{h>i}(n_h-s_h)+c_0-c
$$
satisfies (2), a contradiction. So $s_i\ge n_i$ for all $i$. As $q=d$ implies $c\ge c_0$, equality is forced throughout. This proves the lemma.

## 3. Periodic predictions with boundedly many defects per octave

Suppose the ordinary shortcut parities of an orbit $X_n$ disagree with one fixed periodic prediction at only $O(1)$ dates in $[N,2N)$, uniformly in $N$. For every nonconstant polynomial $g\in\mathbb C[Z]$,
$$
               \sum_{n\ge0} g(X_n)\frac{t^n}{n!}
$$
is differentially algebraic over $\mathbb C(t)$ only if the orbit eventually repeats.

Indeed, let the period have length $r$ and odd count $q$. The multiplier $\lambda=3^q/2^r$ is independent of phase and different from one. Over any string of whole periods following the prediction, the successive states at period cuts are $a+b\lambda^j$ for constants depending on the starting phase and state. Thus with $D=d/dt$ the operator
$$
                   \prod_{h=0}^{\deg g}(D^r-\lambda^h)
$$
annihilates the divided-power coefficients on windows containing no defect, since $g(a+b\lambda^j)$ is a sum of those geometric progressions. The resulting series is differentially algebraic if the original one is, by closure under differentiation and addition. Its support lies in a bounded thickening of the defects. By §1 it must be a polynomial.

Consequently $g(X_n)$ satisfies an eventual linear recurrence with fixed coefficients and nonzero leading coefficient. If $X_n\to\infty$, let $d=\deg g$ and divide that recurrence by $X_n^d$. For each fixed lag $j$ we have
$$
        X_{n+j}/X_n = 2^{-j}3^{Q_{n+j}-Q_n}+o(1)
$$
with $Q_n$ the count of odd departures before $n$. Dividing also by the leading coefficient of $g$ gives a linear combination of $(2^{-j}3^{Q_{n+j}-Q_n})^d$ tending to zero. These combinations take only finitely many values, hence vanish exactly eventually. As in [Boundary §8](../Boundary.md), at the largest participating lag the preceding bits determine the next bit uniquely, forcing eventual periodicity of the parity sequence. The entire future parity sequence determines a positive integer by lifting its residues modulo every power of two. A state therefore repeats, a contradiction.

Thus if the prime-shift argument in Polynomial has already reduced a putative differential equation to a periodic prediction with boundedly many defects per octave, the gap lemma finishes the exclusion directly. This use of the lemma requires no lower bound on the number of defects.
