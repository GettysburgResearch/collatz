# Arithmetic independence across a large excursion

**Proposed, ineffective.** Only the classical rational Subspace
Theorem is needed. There are no assumptions on the clock or on
the distribution of the valuation word.

Let $L\to\infty$. On paths of positive odd integers
$$
  2^{a_t}x_{t+1}=3x_t+1,\qquad a_t\ge1,\qquad t=0,\ldots,m-1,
$$
suppose $m=O(L)$ and $y=x_m=e^{o(L)}$. Write
$$
 U_i=\sum_{i\le t<m}x_t^{-1},\qquad n_i=m-i,\qquad
 k_i=\sum_{i\le t<m}a_t .
$$
Use cuts $i<m$ with
$$
             \ln x_i=\Theta(L),\qquad x_i U_i=e^{o(L)}.          \tag{1}
$$
Thus no later departure is smaller by an exponential factor
on the scale L. There is no cap on intervening maxima.
Use rational height $\max(|a|,b)$ for a reduced fraction $a/b$,
$b>0$. Call heights $e^{o(L)}$ small.

**Theorem.** Take any fixed number of cuts separated pairwise by
$\Omega(L)$. Let $\mathbf x$ be the tuple of their actual odd labels.
Polynomials below have bounded degrees and coefficients of small
height. The polynomials can vary with the path.

* Every nonzero rational polynomial P satisfies
  $P(\mathbf x)\ne0$ eventually.
* For every fixed odd prime $\ell$ one has
  $v_\ell(P(\mathbf x))=o(L)$. The same holds at two if all
  $n_i=\Omega(L)$. Section 3 gives the exact subsequential
  rule at two in general.
* For two nonzero integer polynomials P and Q coprime over
  $\mathbb Q$,
  $$
                \gcd(P(\mathbf x),Q(\mathbf x))=e^{o(L)}.          \tag{2}
  $$

**Two arbitrary distinct cuts.** Even without separation,
$$
           \gcd(x_i,x_j)=e^{o(L)},\qquad
           v_\ell(x_i-x_j)=o(L)                                   \tag{3}
$$
for each fixed prime. In particular they cannot start identical
valuation blocks of length $\Omega(L)$, even with unrestricted
behavior after the cuts. For separated cuts (2) allows arbitrary
small integer offsets in the common divisor estimate.

For instance, take a primitive cycle of odd period p with minimum
$e^{o(p)}$, begin and end at the minimum and use $L=p$.
If the last departure has size at least $e^{cp}$ for fixed $c>0$,
there are cuts as above at every fixed log-height $0<h<c$.
Take the **last** departure below $e^{hp}$. The growth bound
$x_{t+1}\le 2 x_t$ puts it within a factor of two of that level.
Distinct fixed levels give dates separated by $\Omega(p)$.
The theorem constrains a large final drop and does not exclude it.

## 1. The three local estimates

To prove these asymptotic assertions we may work on any subsequence
of proposed failures and pass to further subsequences. Fix limits
$$
 H_i=\lim L^{-1}\ln x_i,\qquad N_i=\lim L^{-1} n_i\ln3,
 \qquad K_i=\lim L^{-1}k_i\ln2=N_i+H_i.
$$
Indeed $H_i>0$ and
$$
   2^{k_i}y=3^{n_i}x_i\prod_{i\le t<m}(1+1/(3x_t)).
$$
First take the separated cuts with $N_i>0$, so these $N_i$ are
pairwise distinct. Write
$$
            Z_i=3^{n_i}2^{-k_i}x_i/y.
$$
Then
$$
 |Z_i|_2\le e^{K_i L+o(L)},\qquad
 |Z_i|_3\le e^{-N_i L+o(L)},\qquad
 |Z_i-1|\le e^{-H_i L+o(L)}.                                    \tag{4}
$$
At other fixed primes $|Z_i|_\ell\le e^{o(L)}$.

Fix a finite set S of primes containing two and three. Allow a
finite list of rational S-units $V_j$ of height $e^{O(L)}$ with
distinct limiting vectors
$$
                 w(V_j)=(\lim L^{-1}\ln |V_j|_\ell)_{\ell\in S}.
$$
The constant 1 is allowed. Limits can be fixed by passage to a
subsequence. Units with identical limiting vectors have ratios
of small height, so can be grouped using small coefficients.

For a monomial $M=V_j Z^b$ assign finite weights
$$
 w_\ell(M)=w_\ell(V_j)+\sum_i b_i w_\ell(Z_i),\qquad
 w_2(Z_i)=K_i,\quad w_3(Z_i)=-N_i,\quad w_\ell(Z_i)=0
 \ \text{otherwise}.
$$
Put $H(M)=\sum_{\ell\in S} w_\ell(M)$. The upper exponents of M
at finite places are $w_\ell(M)$. By the product formula and (4)
the upper exponent of its **shifted** version $V_j (Z-1)^b$
at infinity is $-H(M)$. These exponents sum to zero.

## 2. Independence and the exchange argument

We claim that for any fixed D the family
$$
                      V_j Z^b,\qquad |b|\le D                    \tag{5}
$$
is independent over small coefficients. This means no nontrivial
relation with such coefficients can occur infinitely often.
Moreover a sum of any such terms with nonzero small coefficients
has log absolute value at each $\ell\in S$ equal to
$$
                        L\max_M w_\ell(M)+o(L),                  \tag{6}
$$
using only terms of the sum. At infinity the analogous statement
uses shifted terms and weights $-H(M)$.

Here is the precise use of moving coefficients. For a proposed
failure take the field F generated over $\mathbb Q$ by the
finitely many small coefficient sequences. Pass to a diagonal
subsequence deciding each rational polynomial identity among
these and the other finitely many sequences as eventually true
or eventually false. Modulo eventual equality the resulting ring
has no zero divisors, and elements of F are rational sequences
of small height. Independence will be proved over F. The
argument works with any finite list of small generators.

Suppose a dependence occurs. Take the smallest degree d of
such a relation in the Z variables, and choose a basis B over F
from (5) through degree d, including every lower degree.
Initially use the same basis at the finite places and the shifted
basis at infinity. The latter is a triangular rational change of
coordinates. The sum of all their upper exponents is zero.

**No exchange of one row for an F-linear combination with
nonzero coefficient on that row can strictly improve this sum.**
Indeed take a rational basis of the span of 1 and the coefficients
of the combination, including 1. Use all the old coordinates
multiplied by these basis elements. They are rationally independent
as sequences, and all the copies have the same upper exponents.
The proposed row is now a fixed rational form, with nonzero
coefficient at some copy of the old row. Replace just that copy.
Clear common denominators using S-units and integers of small
height. This costs $e^{o(L)}$ in the product at the test places.
All integer coordinates have height $e^{O(L)}$.

A strict improvement would give a product $e^{-\Omega(L)}$,
forcing a recurring fixed rational relation by the rational
Subspace Theorem. Bounded vectors in dimension at least two
also give such a relation by repetition, and in dimension one
the product formula suffices. This proves the exchange rule.

Express a monomial M outside B in terms of B and write its
relation as $P(Z)=0$ with coefficient one on M. We retain
the $V_j$ as formal tags on the monomials. Every other term R
of P satisfies
$$
           w_\ell(R)\le w_\ell(M)\quad(\ell\in S),\qquad
           H(R)\le H(M).
$$
Indeed one can exchange R for M at any finite place. Now write
$Q(W)=P(1+W)$. Its only term outside B is again M. At infinity
exchange any other term R of Q for M in the shifted basis.
This gives $H(R)\ge H(M)$. Since every proper submonomial
in the Z variables has strictly smaller H, Q consists **exactly**
of the terms of P of weight $H(M)$. All of them consequently
have the full weight vector $w(M)$.

Finally $P(Z)=Q(Z-1)$. Every proper submonomial of a term of Q
has strictly **larger** weight at three because every $N_i>0$.
None can survive. Thus Q is invariant under simultaneously
translating every variable by $-1$. Iterating and differentiating
gives $\sum_i\partial_i Q=0$. Each derivative is homogeneous for
a distinct weight $w_3(M)+N_i$, so each vanishes. This leaves
only the tags $V_j$, whose weight vectors are distinct. A
relation consisting of a single term is impossible. This proves
independence, including the degree-zero case.

Use the complete independent family as B in the same argument.
An improvement in (6) would allow exchanging a maximal-weight
term for the sum. This proves (6) and its version at infinity.

## 3. Unscaled labels and arbitrary gaps

For positive $N_i$ we have $x_i=y\,2^{k_i}3^{-n_i}Z_i$.
Substitute these into P. Group the finitely many S-unit factors
with equal weight vectors as in §1. Distinct powers of Z remain
distinct. Each resulting term has all finite weights zero,
giving the assertion on $v_\ell$ by (6) with $\ell\in S$.

There is at most one additional cut $*$ with $N_*=0$.
Writing its short tail exactly gives
$$
      x_*=aT+b,\quad T=2^{k_*},\quad a=y3^{-n_*},
      \quad b=-C_*3^{-n_*},\quad
      2^{k_*}y=3^{n_*}x_*+C_* .
$$
Here $C_*>0$, $3\nmid C_*$ and $C_*=e^{o(L)}$. In fact all
the partial exponent sums before the last departure in this tail
are $o(L)$ by (1), the growth formula of §1 and $n_*=o(L)$.
The translation numerator is the sum of these powers of two
times powers of three with distinct exponents $0,\ldots,n_*-1$.

Substitute $aT+b$ formally for this last variable in P. The
result is nonzero, with coefficients of small height. For any
fixed powers of the other variables, distinct powers of T have
distinct weights at two. Therefore grouping the S-units cannot
cancel any terms of that expansion with the same Z monomial.
By §2 the evaluation is nonzero, and
$$
 v_\ell(P(\mathbf x))
       =\mathbf1_{\ell=2}\,k_*\,\operatorname{ord}_T
                            P(\ldots,aT+b)+o(L),                \tag{7}
$$
where the order is that of the polynomial in T. In particular
this order vanishes for $x_i-x_j$ at separated cuts.

For dates $i<j$ with $d=j-i=o(L)$ the intermediate affine map
satisfies
$$
              2^u x_j=3^d x_i+C,\quad
              u=k_i-k_j=o(L),\qquad 0<C\le e^{o(L)}.
$$
This follows as above from (1). The common divisor of the labels
divides C. Also $2^u(x_i-x_j)=(2^u-3^d)x_i-C$. For $N_i>0$
apply the polynomial result to this linear polynomial.
For $N_i=0$, substitute the short-tail formula for both labels.
Their difference has the form $a'2^{k_j}+b'$ with small nonzero
rational $a',b'$. Indeed $2^u\ne3^d$ and the two constant terms
have different orders $-n_i,-n_j$ at three. Apply (6) to the
two units $1,2^{k_j}$. This proves the valuation claim of (3)
in all cases. Identical valuation blocks of length r starting
at $i,j$ force $2^r\mid x_i-x_j$ by the affine recurrence.

## 4. Coprime polynomial values

We prove (2) for separated cuts. By (7) the part supported at
two and three is $e^{o(L)}$. Both polynomials cannot acquire a
factor T under the same invertible affine substitution. Use
$S=\{2,3\}$ and denote the remaining common divisor by G.
Suppose $G\ge e^{\epsilon L}$ on a subsequence.

### Polynomial coordinates

Consider the S-units $2^{k_i}3^{-n_i}$ and T if present. Their
limiting weight vectors generate a finitely generated torsion-free
abelian group. Choose a basis and S-unit representatives
$U_1,\ldots,U_s$ of it by fixed products of the given units.
In these coordinates each original unit is a Laurent monomial
in U times a rational of small height. If T is present choose
the basis so $T=cU_1^g$ with $g\ge1$ an integer and c small,
using a primitive generator of the intersection of the generated
lattice of weights with the rational line spanned by the weight of T.

Work over F including all these small factors, y, the coefficients
of P and Q, and the short-tail coefficients if used. Coprimality
of P and Q over F follows from the pointwise hypothesis. A
nonconstant factorization in F would specialize to one at all
sufficiently large indices.

Replace each nonterminal variable by the corresponding Laurent
monomial in U times its small factor times $Z_i$, and the
terminal variable, if present, by $acU_1^g+b$. Clear negative
U powers and remove all common monomial factors in U from each
individual polynomial, leaving ordinary polynomials $P',Q'$ in
the $r=s+\#\{i:N_i>0\}$ variables U and Z.

These polynomials are still coprime. Indeed in the Laurent ring
in U, scaling the other variables by units is an automorphism.
Before that scaling, replacing the terminal variable by
$acU_1^g+b$ preserves coprimality. Over the rational function
field of the other variables a univariate Bézout identity
persists under substitution. A common factor in the other
variables alone is also impossible, since reduction modulo
that factor leaves the nonconstant substitution injective.
Localizing at the U variables and then stripping their powers
proves the assertion.

### A large subspace

Write $V_D$ for the polynomials of total degree at most D in
U and Z over F. For fixed large D take the subspace
$$
             E=P'V_{D-\deg P'}+Q'V_{D-\deg Q'}\subset V_D.
$$
Its codimension is $O(D^{r-2})$ (zero if $r=1$ and D is large).
Indeed the intersection is $P'Q'V_{D-\deg P'-\deg Q'}$ by
coprimality, and $\dim V_D=\binom{D+r}{r}$.

All monomials in $V_D$ are independent as evaluations by §2,
since distinct U monomials have distinct weight vectors.
The full monomial basis at each finite place and its shifted
version at infinity have total upper exponent zero. At each
place separately take a basis of E by elimination in **decreasing**
order of the local upper exponents in that basis. Each row
costs at most the exponent of its pivot. The omitted pivots
number $O(D^{r-2})$ at each place, and each has exponent $O(D)$
in absolute value. Thus the new total upper exponent is at most
$O(D^{r-1})$.

### Realizing the rows with fixed forms

Choose any F-basis of E as coordinates. The three chosen local
bases are invertible matrices over F in these coordinates.
Let $B_t$ be the rational span of products of at most t entries
of these matrices, including 1. Write $b_t=\dim B_t$ and choose
nested rational bases. As $b_t$ grows at most polynomially,
$b_{t+1}/b_t$ can be as close to one as desired for arbitrarily
large fixed t.

Multiply the coordinates by all the basis elements of $B_{t+1}$.
At each place take the desired local rows multiplied by the
basis elements of $B_t$. These are fixed rational forms in the
enlarged coordinates and are independent by invertibility over F.
Complete them by coordinate forms. The latter each cost $O_D(1)$
in the exponent.

Clear denominators and divide **every coordinate by G**.
This leaves integers. Indeed elements of E are combinations of
P and Q at the given point with multipliers polynomial in Z,
S-units and small rational coefficients. Clearing the finitely
many denominators of these multipliers costs $e^{o(L)}$ over
the test places, since powers of two and three have net cost
one and y is small. The product of the local values after this
operation has upper exponent at most
$$
 b_t O(D^{r-1})+(b_{t+1}-b_t)O_D(1)
                     -\epsilon b_{t+1}\dim E+o(1).
$$
First take D sufficiently large, then t, to make this negative.
The integer coordinates have height $e^{O_{D,t}(L)}$ and are
rationally independent as sequences by §2 and the two basis
choices. The Subspace Theorem gives the final contradiction.
This proves (2), and with §3 also completes (3).
