# Moving sums of units against integer states and real tails

**Proposed extension of [Saturation](SATURATION.md).** This uses only
the classical Subspace Theorem. As there, assume the corrected real
limit $\xi$ of one ordinary escape is algebraic. At distinct positive
scaled dates $i_j/N\to t_j$, assume
$$
         \log x_{i_j}=\mu_jN+o(N),\quad \mu_j>0,
         \qquad \log\theta_{i_j}=o(N).                          \tag{1}
$$
For example these conditions hold under a positive limiting log speed.

Fix any finite set $S$ of primes containing 2 and 3. Call a sequence
of nonzero rationals $g=g(N)$ admissible here if
$$
    h(g)=O(N),\qquad
    \sum_{p\notin S}|\log |g|_p|=o(N).
$$
Here $h(a/b)=\log\max(|a|,|b|)$ in lowest terms. This permits
arbitrary rational coefficients of height $o(N)$ multiplying any
$S$-unit of height $O(N)$. Products and inverses remain admissible.

Let $P_N(X)=\sum_a c_a(N)X^a$ be a nonzero polynomial of bounded
degree whose coefficients are each sums of a bounded number of
admissible rationals, with zero coefficients allowed. Then
$$
\boxed{\begin{aligned}
 \log|P_N(x_{i_1},\ldots,x_{i_r})|_p
    &=\max_a\log|c_a(N)|_p+o(N) && (p\in S),\\
 \log|P_N(\theta_{i_1},\ldots,\theta_{i_r})|
    &=\max_a\log|c_a(N)|+o(N). &&
\end{aligned}}                                                 \tag{2}
$$
In particular both values are eventually nonzero. Constants, signs,
exponents of the primes in S and small-height factors can all move
with N. The bounds on the number of summands and degrees must remain
fixed. There is no condition that uncancelled terms of one coefficient
have comparable sizes.

**Example.** In every fixed integer base $m\ge2$, the low
$\lceil\delta N\rceil$ digits of $x_{i_j}$ have unboundedly growing
weight for each $\delta>0$. More precisely no representative of this
residue modulo $m^{\lceil\delta N\rceil}$ can be a sum of boundedly
many powers $m^u$ with $0\le u\le\lceil\delta N\rceil$ and signed
integer coefficients of height $o(N)$. Otherwise use the polynomial
$X_j$ minus that sum and any $p\mid m$ after enlarging $S$. The
right side of the first line is $o(N)$ while the left side is at
most $-\delta N v_p(m)\log p$. This also rules out a bounded
number of runs of identical digits, by summing geometric progressions
and clearing $m-1$. The statement does not give positive digit density.

## 1. Independent coefficient sequences

Use $z_j$ temporarily for $z_{i_j}=q_{i_j}x_{i_j}$. Write
$w_j=t_j\log3$, $\lambda_j=w_j-\mu_j>0$. Take any fixed finite
list of admissible sequences $g_l$. We can pass to subsequences
throughout, starting with a proposed infinite sequence violating (2).
Take all limits of individual normalized log absolute values and
decide eventual vanishing or eventual nonvanishing of all fixed
algebraic linear combinations of $g_l z^a$ by diagonal extraction.
Select a basis of the $g_l$ over $\mathbb Q$ modulo eventual zero
and discard the others. The remaining sequences are also independent
over the algebraic numbers, by taking components in a rational basis
of the coefficient field.

We claim that **all** $g_l z^a$ in the remaining list, with
$a\in\mathbb Z_{\ge0}^r$, are independent modulo eventual zero. This
is a module version of the equality case in Saturation. Here are the
details allowing exponents of either sign in $g_l$.

For a symbol $g_l X^a$ assign weights
$$
\begin{aligned}
 W(l,a)&=\lim N^{-1}\log|g_l|_3+w\cdot a,\\
 L_p(l,a)&=-\lim N^{-1}\log|g_l|_p+
                 \mathbf1_{p=2}\lambda\cdot a
                        &&(p\in S,\ p\ne3),\\
 M(l,a)&=-\lim N^{-1}\log|g_l|+\mu\cdot a .
\end{aligned}
$$
By admissibility and the product formula, $W=M+\sum L_p$.
The $W$ and $-L_p$ are upper bounds on the respective normalized
finite-place log sizes up to $o(1)$. At infinity the translated
symbol $g_l(X-\xi)^a$ has normalized log size $-M+o(1)$.
Here translation is in every coordinate.

Order first by increasing $W$, then lexicographically in $a$, then
by $l$. Multiplication by any $X^b$ preserves the order. Every
symbol has finitely many predecessors since the list of $l$ is
finite and every $w_j>0$. Mark a symbol standard if independent of
its predecessors. Within a fixed $l$ this set is downward closed.
On a finite initial set of standard symbols use the unshifted basis
at finite places and the translated basis at infinity. The log of
the product over $S\cup\{\infty\}$ is at most $o(N)$. Denominators
at $S$ clear without changing the product. The logarithm of the
common denominator away from $S$ is $o(N)$ by admissibility, and
the resulting integer vector has norm $\exp(O(N))$. The same
Subspace Theorem comparison as [Saturation §2](SATURATION.md)
applies. A gain of $\delta N$ below these assigned bounds on an
infinite subsequence is impossible. This also proves that each
individual bound for a standard symbol is attained up to $o(N)$.

## 2. Excluding a first dependence

Suppose there is a minimal nonstandard symbol $g_lX^m$ under
divisibility within its own $l$. Its unique expression in standard
predecessors gives a formal relation
$$
      F=g_lX^m-\sum_{k,a}d_{ka}g_k X^a.
$$
All coefficients here can be taken rational by rationality of
the sequences. After substituting $X=Y+\xi$ the lower terms still
involve only standard symbols, with coefficients $e_{ka}$ in place
of $d_{ka}$, because every proper divisor of the leading symbol
is standard. The individual replacements at finite places and
at infinity give
$$
\begin{aligned}
  d_{ka}\ne0 &\implies L_p(l,m)\le L_p(k,a)\quad(p\ne3,\ p\in S),\\
  e_{ka}\ne0 &\implies M(l,m)\le M(k,a).
\end{aligned}
$$
For each maximal term of the support of $d$ under divisibility
within its label $k$, we have $e_{ka}=d_{ka}$. A proper divisor of
the leading symbol could not occur by strict positivity of the
$X$-weights at two. The equalities $W=M+\sum L_p$ and
$W(k,a)\le W(l,m)$ now force equality of every assigned weight at
each such maximal term. There are no nonmaximal terms by the same
strict positivity at two.

A genuine drop of any exponent in translation strictly lowers the
$M$-weight by (1), so all such lower terms cancel. This gives the
formal identity $F(Y+\xi)=F(Y)$, treating the labels $g_l$ as
separate basis elements. Differentiation along this direction yields
$\sum_j\partial_jF=0$ since $\xi\ne0$. Each summand has its own
$W$-weight $W(l,m)-w_j$. The $w_j$ are distinct, so every derivative
vanishes. The relation involves constants alone, contradicting the
independence of the chosen $g_l$. This proves the claim.

## 3. Applying the comparison

For a fixed finite collection of the resulting independent symbols,
any nonzero fixed rational linear combination at a finite place in
$S$ has log size equal to the largest assigned log size of its
participating terms up to $o(N)$. Indeed replace a largest term by
the combination in the local basis, enlarging the initial list if
needed. Exponential cancellation would give the forbidden gain.
The same conclusion holds at infinity for translated symbols, even
with fixed algebraic coefficients. The elementary triangle inequality
gives the other side.

Apply this argument using as the original list the summands of
$c_a(N)q^{-a}$, where $q^a=\prod_j q_{i_j}^{a_j}$. They are
admissible. Each such coefficient is a fixed linear combination
of the basis sequences, possibly zero. First apply the comparison
to each coefficient alone, then to the polynomial in $z$ at finite
places and in $z-\xi$ at infinity, using
$$
             x_{i_j}=z_j/q_{i_j},\qquad
             \theta_{i_j}=-(z_j-\xi)/q_{i_j}.
$$
The assigned finite log sizes of $z_j$ match those of $q_{i_j}$
at every prime in $S$, and the log sizes of $z_j-\xi$ at infinity
match those of $q_{i_j}$ up to $o(N)$. This proves exactly (2).
Failure along any sequence would persist through the extractions.
