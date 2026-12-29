# Counting primitive cycles and counting their different periods

**Explore · PROPOSED, SOURCE-QUALIFIED.** Count positive
primitive cycles once each, with $k(C)$ the number of odd
states in a traversal and $n(C)$ the shortcut period.
Set $a=.90890$, $\gamma=\log_2 3$. The first input is the
interval theorem in [Sixteen](../tilted-compression/Sixteen.md).
For **every** $s>a$ we have
$$
                  \sum_C \big(n(C)-\gamma k(C)\big)^s<\infty .    \tag{1}
$$
Using in addition the external irrationality-exponent input
$\mu(\gamma)=2$ of [Cubes §5](../escape-dec29/Cubes.md), put
$P(K)=\#\{k(C):k(C)\le K\}$. Then
$$
 \#\{C:k(C)\le K\}\le K^{a+o(1)},\qquad
              P(K)\le K^{a/(1+a)+o(1)} .                         \tag{2}
$$
In particular fewer than $K^{.477}$ different odd periods
occur up to every sufficiently large $K$. The statements
permit infinitely many cycles and do not bound the greatest
period.

### All periodic states together

Let $\mathcal P$ be the union of the periodic states. The
shortcut is injective on $\mathcal P$, including across cycles.
Consequently $|\mathcal P\cap[1,X]|\ll X^a$. For clarity,
apply the barrier of Sixteen at length $l$ to an arbitrary
interval of $2^l$ launches. At most $O(2^{al})$ survive.
Group the other periodic starts by the first failure date
$j\le180l$ and odd count $J_j$. At fixed pair the images are
in an interval of size at most
$2^{(1-\epsilon)l}+O(l)$ for $\epsilon=10^{-7}$ by the
record-minimum intercept argument of [Compression §5](../compression/Compression.md).
They are distinct and still periodic. The supremal interval
count $B(l)$ thus satisfies
$$
 B(l)\le O(2^{al})+O(l^2)B(\lfloor(1-\epsilon/2)l\rfloor).
$$
Induction gives the claim since the relative cost of the
second term tends to zero. Dyadic summation yields
$\sum_{x\in\mathcal P}x^{-s}<\infty$ whenever $s>a$.

### Summing the exact cycle identity

Write $d_C=n(C)-\gamma k(C)$. Multiplying step ratios gives
$$
           d_C=\sum_{x\in C,\ x\ {\rm odd}}\log_2(1+1/(3x))>0 .
$$
For $a<s\le1$ use subadditivity of the $s$th power and sum
over the disjoint cycles. This proves (1), which also implies
the claim for $s>1$ by boundedness of the $d_C$.

For $k(C)\le K$ the gaps $d_C$ are at least $K^{-1-o(1)}$
by the stated irrationality input. This gives the first part
of (2) by (1), letting $s\downarrow a$. For the second choose
one representative per different odd period. Any two chosen
gaps differ by at least $K^{-1-o(1)}$, applying the same
estimate to the nonzero difference of their odd counts.
The $j$th smallest selected gap is thus at least
$j K^{-1-o(1)}$. Summing their $s$th powers gives
$P(K)^{1+s}\ll_s K^{s+o(1)}$. Let $s\downarrow a$.
The same estimate holds for the number of different pairs
$(n,k)$ by allowing different $n$ at fixed $k$, since then
the gaps differ by at least one.
