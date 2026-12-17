# Short recurrences of a symbolic Collatz clock

**Proposed written proof with one external height theorem.** We study
a finite integer list $Q_0,\ldots,Q_{L-1}$ via the sequence
$U_i=z^{Q_i}$ over $\mathbb Q(z)$, with z an indeterminate. For
the shortcut Collatz map the list counts odd departures. The
point of the additional variable is to separate rational growth
rates in any purported low-rank clock. [Applications](SLOPES.md)
include a restriction on escaping trajectories.

Let $S$ be the range of $Q_i-\rho i$, for any real $\rho$.
Assume the sequence satisfies a reversible recurrence, meaning that
a monic polynomial
$$
 f(T,z)=T^r+\sum_{k=1}^r c_{r-k}(z)T^{r-k},\qquad c_0(z)\ne0
$$
annihilates U on every contained window under forward shift T.
Choose the least such degree r. Suppose $L\ge2r$ and set
$$
                     s=L-2r+1,\qquad \epsilon=rS/s.
$$

**Theorem.**

1. If $\epsilon<1/2$, each nonzero $c_{r-k}$ is a single Laurent
   monomial $u_k z^{p_k}$ with $u_k\in\mathbb Q^*$ and
   $|p_k-k\rho|\le\epsilon$. This part uses no height theorem.
2. If $s>C r\log^5(2r)$ for a large absolute C, all roots of f
   have the form $\omega z^{a/b}$ with $\omega$ a root of unity,
   $a/b$ rational in lowest terms, $b>0$. This statement itself
   does not require a bound on S. It uses the relative height
   theorem of [Amoroso and Delsinne, Theorem 1.3][AD].
3. Suppose both conditions hold. Group the factors by distinct
   slopes $\lambda=a/b$, with total degree $d_\lambda$ counting
   multiplicity. Then
   $$
      \sum_\lambda d_\lambda|\lambda-\rho|\le2\epsilon,\qquad
             s|\lambda-\rho|\le S+2\epsilon\quad\text{for each }\lambda.
                                                                    \tag{1}
   $$
   In the individual inequality one can replace S by $S-1$ for
   all but at most one slope.

All logarithms in the length condition can be taken natural.
A single-slope conclusion for a general bounded-width list is
not proved. The theorem is about exact recurrences over the
specified field. The passage from rational rank to this field
for $S<2$ is given in [Applications](SLOPES.md).

## 1. Controlling all minors by column replacement

Extend U in both directions by the recurrence. Its two-sided minimal
polynomial is f by minimality on the original list. Let
$H=(U_{i+j})_{0\le i,j<r}$. It is nonsingular. Otherwise a relation
on its columns annihilates r consecutive entries, hence every
entry by the reversible order-r recurrence. Removing a possible
shift factor contradicts minimality.

Take the companion matrix A sending each row
$(U_i,\ldots,U_{i+r-1})$ to the next row by right multiplication.
Then $H A^s=(U_{i+j+s})_{0\le i,j<r}$ consists of observed entries.
Each k-row, k-column minor of $A^s$ is, up to sign, a ratio
$$
          \frac{\det H'}{\det H},                                \tag{2}
$$
where $H'$ replaces the k indicated row-index columns of H by the
k indicated columns of $HA^s$. This follows by factoring out H
and expanding along the remaining identity columns.

Write $a_0\le Q_i-\rho i\le a_0+S$. Every permutation product
in the denominator determinant has exponent in
$$
    [\rho r(r-1)+r a_0,\ \rho r(r-1)+r a_0+rS].
$$
For the numerator, writing I for the replaced columns and J for
the columns taken from $HA^s$, add
$\rho(ks+\sum_{j\in J}j-\sum_{i\in I}i)$ to both endpoints.
In particular
any nonzero finite root of $\det H$ has multiplicity at most $rS$
after a Laurent monomial is removed.

At a complex specialization away from the zeros and poles, the
products of k eigenvalues of A, raised to power s, are eigenvalues
of its kth exterior power after s steps. To cancel the offsets
of the columns, conjugate $A^s$ by
$D=\operatorname{diag}(|z|^{\rho j})_{0\le j<r}$, using
$D A^s D^{-1}$. Its $(I,J)$ minor is the corresponding minor
of $A^s$ multiplied by $|z|^{\rho(\sum_{i\in I}i-\sum_{j\in J}j)}$.
The spectral radius is
at most the dimension times the largest absolute entry. Consequently
$$
 |c_{r-k}(z)|
   \le \binom rk\left(\binom rk
         \max_{I,J}|\det((DA^sD^{-1})_{I,J})|\right)^{1/s}.                  \tag{3}
$$
Near a finite nonzero pole candidate, (3) permits growth at most
a constant times distance to the power $-\epsilon$. This rules out
all such poles for $\epsilon<1$, since the coefficients are rational
functions. Hence the coefficients are Laurent polynomials.
At infinity (3) bounds the largest exponent by $k\rho+\epsilon$.
At zero it bounds the least exponent below by $k\rho-\epsilon$.
This proves part 1.

## 2. Prime roots of unity and an external height estimate

For all sufficiently large primes p specialize z to a primitive
pth root $\xi$. The determinants and nonzero end coefficients
remain nonzero. Denote the roots of $f(T,\xi)$ by
$\alpha_1,\ldots,\alpha_r$ with multiplicities. With h the absolute
logarithmic Weil height, (2) gives the uniform estimate
$$
                     s\sum_{i=1}^r h(\alpha_i)
                           \le\log(2^r r!).                      \tag{4}
$$

Indeed take a splitting field containing $\xi$ and use its places,
normalized with the usual relative local degrees in the sum.
At a place v choose k to be the number of roots with absolute
value greater than one. The product of those absolute values
to power s is bounded by the maximum v-adic absolute value of
the k-minors at a finite place, and by $2^r$ times that maximum
at an infinite place. This follows by taking a largest coordinate
of an eigenvector of the exterior power. Every numerator determinant
in (2) is a sum of at most $r!$ roots of unity with signs. Thus
the local log bound is $-\log|\det H|_v$ plus
$\log(2^r r!)$ at infinite places only. This also covers $k=0$.
The product formula cancels the determinant, proving (4).

We use the following weaker form of [Amoroso–Delsinne,
Theorem 1.3][AD] with base field $\mathbb Q$. For an abelian
extension K of $\mathbb Q$ and a nonzero algebraic number $\alpha$
which is not a root of unity, putting $D=[K(\alpha):K]$ gives
$$
                  D h(\alpha)\gg(\log(2D))^{-4}.                 \tag{5}
$$
Take $K=\mathbb Q(\xi)$. The D conjugates over K of any
$\alpha_i$ occur in f and have the same absolute height. If any
is not a root of unity, (4) and (5) force
$s\ll r\log^5(2r)$. This proves that above the stated length
threshold all these specializations have only roots of unity.

## 3. Recovering a symbolic factor

We detail this step to avoid inferring a generic root from a single
specialization. Write f as a sum of distinct monomials
$u_{jk}T^j z^k$, clearing a common denominator in z if necessary.
For each sufficiently large prime p choose one root at
$z=\xi$. Since its degree over $\mathbb Q(\xi)$ is at most r,
this root has the form
$$
                     \omega\xi^{t_p},
$$
where $\omega$ has order m prime to p with $\varphi(m)\le r$.
Indeed a p-part of order $p^2$ or more would cost degree at least p,
and the prime-to-p part has its full cyclotomic degree over
$\mathbb Q(\xi)$. There are only finitely many possibilities for
$\omega$. Pass to infinitely many primes with the same one.

Group the terms by the residues $k+t_p j\bmod p$. Their
coefficient sums $\sum u_{jk}\omega^j$ vanish separately. The
only relation over $\mathbb Q(\omega)$ on $1,\xi,\ldots,\xi^{p-1}$
is a multiple of their total sum, and at least one residue is
absent for all large p. Pass again to infinitely many primes
with the same partition of the monomials.

Each group has at least two terms. Choose two in one group,
$(j,k),(j',k')$. For large p we must have $j\ne j'$. Then
$t_p$ equals $(k'-k)/(j-j')$ modulo p. Write this rational
number as $\lambda=a/b$ in lowest terms. For **every** group,
$k+\lambda j$ is exactly constant on the group by the infinitely
many congruences. Hence $f(\omega z^\lambda,z)=0$ identically.

With $m_0$ the order of $\omega^b$, the monic minimal polynomial
of this root over $\mathbb Q(z)$ is
$$
             z^{a\varphi(m_0)}
                      \Phi_{m_0}(T^b/z^a),                       \tag{6}
$$
where $\Phi$ denotes a cyclotomic polynomial. Indeed, conjugating
the constant $\omega$ and multiplying $z^{1/b}$ by arbitrary bth
roots of unity give all $b\varphi(m_0)$ roots of (6). These choices
are independent over a transcendental variable. The quotient by
this factor still has only torsion roots upon all large prime
specializations. Repeating proves part 2, including multiplicities.

## 4. Localizing each slope

Define the width of a Laurent polynomial in T and z as the range
of $k+\rho j$ over its nonzero monomials $T^j z^k$. Widths add
under products since the two extreme forms multiply in an integral
domain. By part 1, f has width at most $2\epsilon$. Each factor
(6) has width equal to its T-degree times $|\lambda-\rho|$.
This proves the first bound in (1).

Fix **one** irreducible factor P as in (6), of slope $\lambda$
and degree d. Put $G=f/P$. Then $G$ has width at most
$2\epsilon$. The filtered sequence
$$
                     B_i=(G(T,z)U)_i
$$
is nonzero on the two-sided extension by minimality of f,
and is annihilated by P. For $0\le i\le L-1-r+d$ it consists of
Laurent polynomials supported in exponents in
$$
                       \rho i+[c,c+S+2\epsilon]                  \tag{7}
$$
for a fixed c, by applying the width bound to G and the given
range bound to the entries of U. If $G(1,1)=0$ then $B_i(1)=0$
on these dates. Divide every $B_i$ by $z-1$ in that case.
The observed entries are still Laurent polynomials and the
upper endpoint in (7) decreases by one. A negative resulting
width would make the whole observed sequence zero, impossible
by the order-d recurrence.

Normalize this sequence by $z^{-\lambda i}$. The recurrence
given by P becomes one of order d with **constant** rational
coefficients and nonzero end terms, by (6). Thus the coefficient
of any fixed fractional power of z obeys that same recurrence.
For clarity, the observed entries after normalization are Laurent
polynomials in $z^{1/b}$, and this also holds on the whole
extension by continuing the scalar recurrence. A nonzero
coefficient sequence cannot have d consecutive zeros.
Taking such a coefficient in both the first and last d observed
entries gives dates at distance at least $L-r-d+1\ge s$.
At these two dates the same exponent belongs to the interval
(7) translated by $-\lambda i$, with the stated possible
unit reduction in width. This proves the second bound in (1)
and the improvement when $G(1,1)=0$.

Finally $f(1,1)=0$ by substituting $z=1$ in the original
recurrence. Thus $G(1,1)\ne0$ is possible for at most one
irreducible factor, with multiplicity counted. This completes
the proof.

The [checker](check_symbolic.py) tests exact Laurent determinant
identities and slope examples. No external height inequality
is verified by the computation.

[AD]: https://iris.unito.it/retrieve/2342a197-c1ea-4cca-9494-25db736adef5/RelativoII16.pdf
