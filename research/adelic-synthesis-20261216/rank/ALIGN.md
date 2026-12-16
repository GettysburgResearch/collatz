# A long raw trajectory has no bounded-rank completion after vanishing erasures

**Proposed theorem.** This matrix statement covers positive exponential
escape as well as slow growth. It uses exact equality on the retained
entries and no statistical conjecture. The proof recovers a single
two-sided linear recurrence from an approximate matrix factorization.
Parity mistakes in a positive integer trajectory then cannot be hidden
in a sparse edit set.

Consider $x_0,\ldots,x_{2n-2}$ consecutive **distinct** positive
integers under the shortcut map
$$
          2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2 .
$$
Assume $n\to\infty$ and $\log x_0=o(n)$. Set
$H_{ij}=x_{i+j}$ for $0\le i,j<n$. For any fixed r,
$$
  \liminf_{n\to\infty}\ 
       \inf_{\operatorname{rank}_{\mathbb C} B\le r}
        n^{-2}\#\{(i,j):B_{ij}\ne H_{ij}\}>0 .                       \tag{1}
$$
In particular this applies to every fixed escaping launch and to
primitive cycles of diverging period read from their minima, using
$2n-1$ at most the period and comparable to it. For the latter
application one needs $\log x_0=o(n)$, which follows from a finite
irrationality measure of $\log_2 3$ by multiplying the recurrences
over the lap. The theorem itself uses only the stated log bound.

## 1. Robust alignment of translations

Suppose to the contrary that we have approximants agreeing except
on $o(n^2)$ entries. Pass to a subsequence where the rank d is constant
and as small as possible among such subsequential approximations.
We have $d>0$. Factor $B_{ij}=u_i' v_j'$ over the complex numbers
with $u_i'$ row vectors and $v_j'$ column vectors of size d. There
is $\delta>0$ such that each proper linear subspace omits at least
$\delta n$ row vectors, and the same holds for the column vectors.
Otherwise on a further subsequence one could zero out the exceptional
rows or columns and use a lower rank.

Call a row or column good if it contains $o(n)$ errors, with a uniform
threshold chosen so that all but $o(n)$ rows and columns are good.
For example take the square root of the overall error fraction as
the allowed fraction. For every $0\le h\le\delta n/8$,
$$
              u'_{i+h} v'_j = u'_i v'_{j+h}
$$
off $o(n^2)$ pairs in $[0,n-h)^2$. In fact for any j with both j
and $j+h$ good columns, at most $o(n)$ choices of i fail, uniformly
in j and h. Select d such j with $v'_j$ a basis, possible by the
subspace bound. There is a matrix $T_h$ satisfying
$$
       u'_{i+h}=u'_i T_h\quad\text{for all but }o(n)\text{ indices }i<n-h.
$$
Indeed specify $T_h v'_j=v'_{j+h}$ on that basis. It is invertible
by the subspace bound on the shifted rows. For every pair of good
columns j and $j+h$ the two equalities imply
$T_h v'_j=v'_{j+h}$ by that same row bound. These exceptions are
uniform in h.

Comparing any increments g,h with $g+h\le\delta n/8$ on the common
good rows gives $T_{g+h}=T_gT_h$ exactly. Consequently $T_h=T^h$
with $T=T_1$. The sequence $u'_iT^{-i}$ agrees with each of its
shifts by $h\le\delta n/8$ off $o(n)$ places. Thus all but $o(n)$
of the normalized rows have a common value U. Indeed the total
number of unequal pairs within that distance is $o(n^2)$.
Partition the interval into a bounded number of comparable blocks
of length at most $\delta n/16$. Each has one value on all but
$o(n)$ places, and adjacent blocks have the same majority. The
same proof gives $T^{-j}v'_j=V$ off $o(n)$ places. Define
$$
                         y_t=UT^t V\qquad(t\in\mathbb Z).
$$
Then $x_t=y_t$ except on $o(n)$ dates in $[0,2n-2]$: except for
a vanishing fraction of matrix cells we have $H_{ij}=y_{i+j}$,
and every sum outside the two end intervals of length $\eta n$
has multiplicity at least $\eta n$ for fixed $\eta>0$.
Let $\eta$ tend to zero.

## 2. Extending the branch equation

Write
$$
            F_t=2y_{t+1}-y_t,\qquad J_t=2y_{t+1}-3y_t-1 .
$$
Their product vanishes on all but $o(n)$ adjacent dates. It is a
matrix coefficient of a fixed-dimensional invertible matrix, using
a tensor product of two copies of $T\oplus1$. By Cayley–Hamilton
it satisfies a two-sided linear recurrence of order at most
$(d+1)^2$ with nonzero outer coefficients. It vanishes on that
many consecutive dates, so vanishes identically on $\mathbb Z$.

We give details of why the choice of branch is periodic with period
bounded only by d. Write both F and J by Jordan form as exponential
polynomials with the same list of distinct nonzero frequencies
$\lambda_0=1,\lambda_1,\ldots,\lambda_e$, $e\le d$. Zero polynomial
coefficients are allowed. A sum of polynomial multiples of distinct
frequencies to the power t vanishes identically only when each
polynomial vanishes. To see this isolate one term by powers of the
shift minus each of the other frequencies. Those operators kill the
other terms and preserve the degree and nonvanishing of the selected
one. Thus for each common product frequency the corresponding sum of
products of coefficient polynomials in $FJ$ vanishes.

Let $\Gamma$ be the additive abelian group on e generators $g_i$,
putting $g_0=0$, modulo the relations
$$
      g_i+g_j=g_k+g_l
                 \quad\text{whenever }\lambda_i\lambda_j
                                    =\lambda_k\lambda_l .
$$
The two formal sums with frequencies replaced by group monomials
$[g_i]$ therefore have zero product in $\mathbb C[t][\Gamma]$.
There are only finitely many possible presentations for bounded d.
Fix D depending on d that kills the torsion in all these finitely
generated abelian groups, so $D\Gamma$ is free abelian. For each
$0\le a<D$ apply the ring map
$$
      t\mapsto a+Dt,\qquad [g_i]\mapsto \lambda_i^a [Dg_i] .
$$
It respects every relation and has target the polynomial ring in t
over a Laurent polynomial ring, an integral domain. One factor must
vanish there, so either $F_{a+Dt}=0$ for all integer t or
$J_{a+Dt}=0$ for all integer t. The implication follows by evaluating
the group monomials through $g_i\mapsto\lambda_i^t$. Choose a branch
on each residue. In particular for some $0\le q\le D$ the multiplier
over a full period is $3^q/2^D$, and the additive part is fixed on each
residue modulo D.

## 3. No return from an invalid division

Let s and e be the first and last agreements $y_t=x_t$ in the observed
interval. We have $s=o(n)$ and $e=2n-o(n)$. Starting from $y_s$,
the chosen periodic branches act on dyadic rationals. The wrong
branch at an integer would create a half-integer with odd numerator.
Thereafter either branch strictly increases the power of two in
its reduced denominator. It could not reach the integer $y_e$.
Consequently $y_t=x_t$ for **every** $s\le t\le e$.

Now put $A=x_{s+D}-x_s$. For any $j\ge0$ with $s+(j+1)D\le e$,
$$
          x_{s+(j+1)D}-x_{s+jD}=(3^q/2^D)^j A .
$$
Thus $2^{Dj}\mid A$. But $|A|\le (1+2^D)2^s x_0=2^{o(n)}$
since the shortcut step increases a positive integer by at most
a factor two. Choosing the largest allowed j forces $A=0$,
contrary to distinctness. This proves (1).

## 4. A minor version

The same proof rules out, for fixed r, deleting $o(n^2)$ edges
so every retained square of order $r+1$ has zero determinant.
Indeed discard rows and columns with more than $o(n)$ incident
deletions, with the threshold as in §1. Choose a largest retained
nonsingular square of size $s\le r$ in the remainder, with rows I
and columns J. If a nonsingular square of size greater than r existed
it would contain a nonsingular square of size $r+1$, by expansion.
The cross formula
$$
               H_{:,J}\,(H_{I,J})^{-1}\, H_{I,:}
$$
agrees whenever the pivot row and column incidences and the tested
entry are retained, by adjoining that row and column to the pivot.
Only $o(n^2)$ entries are lost. The empty-pivot case would already
force all retained entries to be zero. Thus the claimed deletion
would contradict (1). In particular a maximal packing of pairwise
**edge-disjoint** nonsingular $(r+1)$-squares has size $\gg_r n^2$,
since deleting their union destroys all such squares.

The robust argument requires exact agreements on the retained entries.
For small divisible moduli the vanishing of a minor modulo that
modulus does not by itself give a zero complex determinant.
