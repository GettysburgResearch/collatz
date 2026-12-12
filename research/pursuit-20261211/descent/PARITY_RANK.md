# A polynomial number of visits above any fixed ratio below four

**PROPOSED, source-qualified written theorem.** Let p be the least
period of a positive odd Collatz cycle, s its minimum and
\(2^{a_t}x_{t+1}=3x_t+1\), with all \(a_t\ge1\).
For every fixed \(R<4\), along any sequence of distinct cycles,
\[
                \#\{0\le t<p:x_t>R s\}>s^{0.002}                 \tag{1}
\]
eventually. This uses the minimum of the actual cycle. No bound
on the maximum excursion or on the basin minimum is assumed.
The conclusion concerns a number of visits. The fraction of visits
might still tend to zero.

More precisely, let \(Q\) be the reduced denominator of
\(A/p\) with \(A=\sum_{t<p} a_t\), and put
\(r=\lfloor s^{0.3313}\rfloor\). Any L consecutive sites in
the indicated range \([s,Rs]\), with \(L\le p\), satisfy
\[
 L\ll_R \min\left\{s^{0.523},\
    r(\log s)^5+\frac{Q r^3}s+
                  \left(\frac{Q^2 r^4}s\right)^{1/3}\right\}.       \tag{2}
\]
All bounds here and below are asymptotic as s tends to infinity.

The two external number-theoretic inputs are

* the bound \(\mu(\log_2 3)\le3\) on the irrationality exponent
  stated in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
* [Dobrowolski's lower bound](https://doi.org/10.4064/aa-34-4-391-401)
  on logarithmic Mahler measure, also available in the effective
  form of [Voutier, 1996](https://matwbn.icm.edu.pl/ksiazki/aa/aa74/aa7417.pdf#page=1).

The prefix argument below uses the two-grade Sidon method of
[PR214](https://github.com/GettysburgResearch/collatz/blob/f769b0c79059cc18b0be89e880ed6ea6a279e1c0/research/astra-critical-rigidity-20261128/cycles/TWO_GRADE_SIDON.md)
with the mixed binary and ternary alphabets from the fourfold
comparison in this pursuit. We include the calculation. On a
proper segment of the cycle a zero pair difference need only
propagate **backwards to the start of that segment**. Our argument
uses the resulting four-term recurrence, a determinant estimate at
the specialization \(-1\), and then a lift from signs to formal
monomials. No assertion of full-cycle Sidon behavior is required.

## 1. A long good segment and its two-grade labels

Increase R if needed so \(2<R<4\). The minima tend to infinity
by disjointness. With \(\gamma=\log_2 3\), multiplication gives
\[
 0<A/p-\gamma\le1/(3s\ln 2).
\]
The reduced denominator Q tends to infinity and
\(p\ge Q\ge s^{1/3-o(1)}\) by the first input.
Suppose (2) fails. Take a sequence of runs of L consecutive states
in \([s,Rs]\), reindexing each from 0, along which the ratio
of L to the right hand side tends to infinity. We first prove
\(L\le s^{0.523}\). We may then assume
\(L/(r(\log s)^5)\to\infty\).

Write \(q_0=0,\ q_t=\sum_{j<t} a_j\) on the run. Then
\[
      q_t=t\gamma + \log_2(x_0/x_t)+
             \sum_{j<t}\log_2(1+1/(3x_j)).                         \tag{3}
\]
For use on short windows we give the labeling explicitly.
Take offsets i with \(i\gamma-k_i\in[\theta,\theta+\eta]\),
where the \(k_i\) are integers and
\(100\eta<2-\log_2 R\). Over any length \(o(s)\) from the
start of the run, whenever all the offsets fit, put
\[
 B_t=\left\lceil t\gamma+\theta+\log_2(x_0/(Rs))\right\rceil,
 \quad c_{t,i}=2^{q_{t+i}-k_i-B_t},\quad Z_{t,i}=c_{t,i}x_{t+i}.
\]
The quantities \(q_{t+i}-k_i\) lie above the real argument of
the ceiling or equal to it, and less than that argument plus
two by (3). Thus \(c_{t,i}\in\{1,2\}\), with
\[
           2^{b_t} Z_{t+1,i}=3 Z_{t,i}+c_{t,i},\qquad
           b_t=B_{t+1}-B_t\in\{1,2\}.                              \tag{4}
\]
Since \(a_{t+i}=b_t+\log_2 c_{t+1,i}-\log_2 c_{t,i}\ge1\),
the transition of tags \(2,1\) is impossible when \(b_t=1\).

We first record the elementary upper bound on L to justify using
(4) throughout the run. Put \(N=\lceil\log_3(32s)\rceil+2\).
Except for at most the last N starts in the run, the next N
departures and their endpoint are good. At each such start take
a fresh run of just these \(N+1\) states, and i zero,
with \(k_i=\theta=0\). There are \(O(N)\) possible calendars
of the \(b_t\), by varying the real intercept in the ceiling
formula. For each, on the first N dates pair the letters at
\(t,t+1\) when \(b_t=1\) and both dates are present. Ones are
isolated since \(2\gamma>3\), so we have
\((2-\gamma)N+O(1)\) disjoint pairs with at most three patterns
each, and \((2\gamma-3)N+O(1)\) singletons with two. The word
and calendar identify its source. Indeed two such realizations
give by (4)
\[
         2^{\sum b_t}\mid 3^N(Z_{0}-Z'_0),\qquad
                 2^{\sum b_t}\ge3^N/2>16s ,
\]
hence equality, and the odd part is the source. States in the
lap are distinct. Therefore, with binary logarithms,
\[
 U=(2-\gamma)\log_2 3+2\gamma-3,\quad
 L\le s^{U/\gamma+o(1)}+N\le s^{0.523}                 \tag{5}
\]
eventually. Now (3) and (4) apply to the entire run.

## 2. A four-term relation extending far to the left

Choose \(\gg_\eta r\) offsets in \([0,r)\) in one angular interval
as above by pigeonholing. Use their words of N tags at common
dates starting at \(t_*=L-r-N\). All needed endpoints fit.
The words are distinct by the same divisibility argument.
There are two distinct unordered pairs of words, allowing repetition
within a pair, with equal coordinatewise sums of tags.

Here is the count proving that assertion. With pairs and singletons
as above, their alphabets have respectively at most seven and three
ordered differences per letter, with zero included. Set
\[
 V=(2-\gamma)\log_2 7+(2\gamma-3)\log_2 3,\qquad
 d=UV/(U+V).
\]
Choose a prefix consisting of a fraction \(V/(U+V)\) of the
letters of each kind, rounded down. There are at most
\(2^{dN+O(1)}\) prefix patterns and at most \(2^{dN+O(1)}\)
suffix differences. If the asserted collision were absent, each
nonzero full ordered difference would have at most one ordered
representation. The number of equal-prefix ordered pairs of
distinct words is thus at most the suffix difference count.
With M words, Cauchy gives
\(M^2\le 2^{dN+O(1)}(M+2^{dN+O(1)})\), impossible since
\(d/\gamma<0.3313\). For instance \(1.58496<\gamma<1.58497\)
and \(\log_2 7<2.80736\) suffice for this and (5).

Write the offsets of a collision as \(i_1,i_2,i_3,i_4\) with
signs \(\epsilon_j=+1,+1,-1,-1\). There is no index common
to the two sides by distinctness. At \(t_*\), (4) and the size
bound give \(\sum_j\epsilon_j Z_{t_*,i_j}=0\). This persists
at every earlier t. In fact, in (4) the forcing
\(\sum_j\epsilon_j c_{t,i_j}\) is an integer of magnitude at
most two, so if the next signed sum vanishes, this forcing must
be divisible by three and hence zero. This also shows the signed
tag sums vanish at every earlier date. Since the tags have only
two possible values, the multisets of tags on both sides coincide.

Let \(i_0=\min_j i_j\), \(D_j=i_j-i_0,\ M_j=k_{i_j}-k_{i_0}\).
Use T as a shift indeterminate and E as forward time shift, and put
\[
 F_z(T)=\sum_{j=1}^4\epsilon_j z^{-M_j}T^{D_j},\qquad
 U_t(z)=z^{q_{t+i_0}},\quad Y_t=2^{q_{t+i_0}}x_{t+i_0}.
\]
The equal multisets and the label relation give
\[
   F_z(E)U(z)=0,\qquad F_2(E)Y=0,\qquad Y_{t+1}=3Y_t+U_t(2)         \tag{6}
\]
through at least the first \(L-O(r)\) dates. The first identity
holds as a Laurent polynomial in formal z.
All uses below of fixed numbers of polynomial identities of degree
\(O(r)\) may discard \(O(r)\) more dates from the right.

A useful transfer is that **any** Laurent polynomial relation
\(H_z(E)U(z)=0\) of degree \(O(r)\) in E throughout such an
initial interval gives \(H_2(E)Y=0\) after the same type of
discard. For \(W=H_2(E)Y\), (6) gives both \(W_{t+1}=3W_t\)
and \(F_2(E)W=0\). But \(F_2(3)\ne0\) by reduction modulo
three, since the constant term is \(\pm1\) or \(\pm2\) and
denominators are dyadic. This proves the transfer. It also
applies with degree \(o(L)\) by discarding \(o(L)\) dates.

In particular a relation \(H_z=T^b-z^a\), \(0<b=o(L)\),
is impossible. It would give \(q_{i_0+b}=q_{i_0}+a\) and
\(Y_b=2^aY_0\), so \(x_{i_0+b}=x_{i_0}\) with \(b<p\).
If either pair repeats an index, equality of the two multisets
in (6) immediately gives such a binomial between two distinct
shifts. Henceforth all four offsets are distinct.

## 3. The sign recurrence has only roots of unity

At \(z=-1\), (6) gives an integer recurrence of order
\(m=\max_j D_j\le r\) with both extreme coefficients \(\pm1\)
for a string of signs of length at least \(L-O(r)\). The
four exponents are distinct even at this specialization.
Extend the signs from their first m values to a doubly infinite
rational sequence by this recurrence. This extension agrees with
the specified signs throughout the indicated interval. We use
only its recurrence outside that interval.

Let P be its monic minimal recurrence polynomial and h its degree.
The annihilators in \(\mathbb Q[T]\) form an ideal, so P divides
\(F_{-1}\), has \(1\le h\le m\), and has integer coefficients
and constant term \(\pm1\) by monic factorization. Denote the
extended sequence by \(w_t\), and let
\(B=(w_{i+j})_{0\le i,j<h}\). It is nonsingular. Otherwise a
nontrivial linear combination of its columns would give a sequence
obeying P with h consecutive zeros, hence identically zero,
contradicting minimality.

Let C act on the column basis of B by advancing the date by one,
in coordinates relative to that basis. It is the companion matrix
of P. For \(n=\lfloor L/2\rfloor\), every minor of \(C^n\)
has magnitude at most \(h^{h/2}\). Indeed its determinant is up
to sign that of B with the corresponding subset of columns replaced
by advanced columns, divided by \(\det B\). This follows by
expressing all columns in the original basis and expanding along
the retained identity columns. Every entry of the numerator matrix
is still a sign since the largest index is at most \(n+2h\), and the denominator is a nonzero integer.

For any \(1\le k\le h\), the matrix on the kth exterior power
has entries these minors, hence spectral radius at most
\(2^h h^{h/2}\) by the row sum bound. Its eigenvalues are the
products of k eigenvalues of \(C^n\), with multiplicity, by
triangularization over the complex numbers. Choose k equal to
the number of roots of P outside the closed unit disk, if positive.
We have proved
\[
       \log M(P)=\sum_{P(\alpha)=0}\log^+|\alpha|
                     \ll r\log(2r)/L.                              \tag{7}
\]
The right side is \(o((\log s)^{-4})\). A noncyclotomic
irreducible factor of growing degree at most r would contribute
at least a constant times \((\log(2r))^{-3}\) by Dobrowolski.
At bounded degree a positive lower bound follows by finiteness
at bounded Mahler measure and Kronecker's theorem. Equivalently,
for a monic integer polynomial with nonzero roots all of modulus
at most one, the monic polynomials with the roots replaced by
their nth powers have bounded integral coefficients, so all roots
are roots of unity. Thus all roots of P are roots of unity.

## 4. Lifting from signs to monomials

For each of the six pairs of offsets, orient so \(D_j>D_i\) and
put \(b_{ij}=D_j-D_i,\ a_{ij}=M_j-M_i\).
We have \(|\gamma b_{ij}-a_{ij}|\le\eta\).
Define
\[
              R_z(T)=\prod_{ij}(T^{2b_{ij}}-z^{2a_{ij}})^3 .
\]
Every root of P is a root of \(R_{-1}\) with at least its
multiplicity in P. In fact four complex numbers of modulus one
with sum zero can be paired into two opposite pairs. If two
already sum to zero this is immediate. Otherwise two points on
the unit circle with a given nonzero sum are determined as an
unordered pair by the midpoint of their chord. Apply this to
the four signed terms of \(F_{-1}\) at a root. Some ratio of
the unsigned powers of the root equals \(1\) or \(-1\). Also
no nonzero root of a four-term polynomial with distinct exponents
can have multiplicity four. Applying \((T\,d/dT)^j\) for
\(0\le j\le3\) would give an invertible Vandermonde system in
the four nonzero terms. This proves the claim, so \(R_{-1}\)
annihilates the signs.

We claim that \(R_z(E)U(z)=0\) over \(\mathbb Q(z)\) on
the initial interval after discarding \(O(r)\) dates.
Expand the 18 factors. A term using the shift on a subset of
factors has shift b, the sum of their \(2b_{ij}\), and power
of z equal to a common total minus a, where a is the corresponding
sum of \(2a_{ij}\). After removing the common power the exponent
in that term is \(q_{t+i_0+b}-a\).
By (3) these integers are in an interval of width at most
\[
                    \log_2 R+36\eta+O(L/s)<2.
\]
Indeed the span of the subset sums of the 18 errors
\(2(\gamma b_{ij}-a_{ij})\) is at most \(36\eta\).
So at most two consecutive exponents occur **among all simultaneous
translates**, at every permitted date. The coefficient sum is
zero by evaluation at \(z=1\), and the signed sum at \(z=-1\)
vanishes by the preceding paragraph. Both coefficients must
vanish. This proves the claim.

## 5. At most two binomial factors

Work over \(\mathbb Q(z)\). The monic gcd G of \(F_z,R_z\)
annihilates \(U(z)\) on the initial interval after discarding
\(O(r)\) more dates. Use Bézout with multipliers of degrees at most
the degrees of the two polynomials in T. In particular G is
nonconstant. A polynomial multiple of G of degree \(O(r)\)
annihilates \(U(z)\) with the same type of discard. When that
multiple has Laurent polynomial coefficients the resulting identity
is Laurent polynomial and may be specialized at 2, regardless of
denominators in the Bézout calculation.

We will cover G by a product of at most two binomials
\(T^b-z^a\), with \(0<b\le4r\) and integers a. Its possible
roots have the form \(T=\xi z^\lambda\) with \(\xi\) a root
of unity and \(\lambda\) rational, by the factors of \(R_z\).
After substitution in \(F_z\), the terms at each exponent
\(\lambda D_i-M_i\) must cancel separately.

* If the four points \((D_i,M_i)\) are not collinear, each
  possible slope \(\lambda\) must split them into two pairs on
  parallel lines. There are at most two such slopes. Indeed if
  two different pairings work the four points form a nondegenerate
  parallelogram and the third pairing gives the two diagonals.
  For each slope a single binomial
  \(T^{2b_{ij}}-z^{2a_{ij}}\) for either pair covers all its
  roots by the two-term cancellation. Each root is simple in
  \(F_z\), since applying \(T\,d/dT\) leaves a nonzero term
  at each of the two distinct powers of z.
* If they are collinear, only their common slope
  \(\lambda=h/g\) in lowest terms is possible. In this case
  every period b used below is a multiple of g. Setting
  \(X=Tz^{-\lambda}\) leaves
  \(X^{D_1}+X^{D_2}-X^{D_3}-X^{D_4}\), since one point is
  the origin. If the sorted exponents are \(0,u,v,u+v\),
  the polynomial up to an overall sign is
  \((1\pm X^u)(1\pm X^v)\) for suitable choices of signs.
  Thus the binomials of periods \(2u,2v\) and slope
  \(\lambda\) cover G, including multiplicities.
  Otherwise put \(b=|D_1+D_2-D_3-D_4|>0\).
  At a root of unity the opposite pairs of the four signed
  terms either match plus to minus, giving \(X^b=1\), or match
  the two plus terms to one another, giving
  \(X^{2|D_1-D_2|}=1\). These roots are simple. Indeed, if
  the logarithmic derivative operator \(X\,d/dX\) also gave
  zero, the two paired gaps would have equal absolute lengths
  by taking magnitudes of the two contributions. This would
  force the excluded form \(0,u,v,u+v\). Hence the two
  indicated binomials again suffice.

A single binomial was already ruled out by (6). Write the
remaining product as
\[
        H_z=(T^b-z^a)(T^d-z^c),\qquad
                    \lambda_1=a/b,\quad\lambda_2=c/d .
\]

## 6. The real drift and the two slopes

Recall that \(H_2(E)Y=0\) through the first \(L-O(r)\) dates
by (6). Replace each factor by the corresponding multiple-step
difference with
\(k=\lfloor L/(10b)\rfloor,\ l=\lfloor L/(10d)\rfloor\).
The product \((T^{kb}-2^{ka})(T^{ld}-2^{lc})\) is divisible
by \(H_2\) and still annihilates Y at zero. Now
\(3^{-t}Y_t/Y_0=1+O(L/s)\) for the needed t, by multiplying
the physical steps. Put
\(u=2^{kb(\lambda_1-\gamma)},\ v=2^{ld(\lambda_2-\gamma)}\).
Dividing the relation by \(3^{kb+ld}Y_0\) gives
\[
           |1-u||1-v|\ll (L/s)(1+u)(1+v).
\]
Thus
\[
       \min(1,L|\lambda_1-\gamma|)
       \min(1,L|\lambda_2-\gamma|)\ll L/s .                         \tag{8}
\]
Each slope in lowest terms has denominator \(e\le4r\), smaller
than Q. It is therefore at distance at least \(1/(eQ)\)
from \(A/p\). Also, uniformly for these denominators, the
irrationality exponent input gives
\[
              |\lambda_i-\gamma|\ge s^{-3\cdot0.3313-o(1)}
                                       \gg 1/s
\]
with the ratio to \(1/s\) tending to infinity. Bounded
denominators are harmless. Consequently
\( |\lambda_i-\gamma|\ge 1/(2eQ)\) by the triangle inequality.
Neither truncation at one in (8) is possible for large s.
Thus
\[
              |\lambda_1-\gamma||\lambda_2-\gamma|
                               \ll 1/(s L).                         \tag{9}
\]

For distinct slopes their distance is at least \(1/(16r^2)\).
So one factor on the left of (9) is \(\gg 1/r^2\), and the
other is \(\gg 1/(rQ)\). This would give
\(s L\ll r^3 Q\), contrary to the assumed failure of (2).

For the common slope \(h/g\), (9) gives
\(g\gg\sqrt{sL}/Q\). Since both periods are multiples of g,
\[
 D=\operatorname{lcm}(b,d)\le16r^2/g\ll r^2 Q/\sqrt{sL}=o(L)
\]
by \(L/(Q^2r^4/s)^{1/3}\to\infty\).
Now \(H_z\) divides \((T^D-z^{D h/g})^2\), so the square
annihilates \(U(z)\) on an initial interval of length
\(L-o(L)\). An arithmetic progression of three monomials
of coefficient one is constant by comparing powers of z.
Dividing the three terms of the squared difference by
the common power \(z^{2D h/g}\) and comparing coefficients gives \((E^D-z^{D h/g})U(z)=0\) there. By the transfer
in §2 this forces a repeated actual odd state at distance
\(0<D<p\), again impossible. This proves (2).

## 7. Counting visits

Dividing (2) by p and using \(p\ge Q\ge s^{1/3-o(1)}\)
gives \(L/p=o(s^{-0.002})\) uniformly. Indeed the exponents of
the three terms in the sum after division by p are at most
\[
  0.3313-1/3+o(1),\quad 3\cdot0.3313-1,\quad
                (4\cdot0.3313-1-1/3)/3+o(1)
\]
and each is strictly below \(-0.002\) in the limit.
Thus the whole cycle cannot be inside the range. Between successive
visits above \(Rs\) the gap is at most one plus the maximum good
run length, or just one when there are no good sites. The gaps sum
to p, which proves (1).

## Finite verification

[Direct63ParityRank.lean](Direct63ParityRank.lean) contains the
following finite checks.

* `signLift` proves specialization at any integer-valued function
  of the exponent when the evaluations at one and minus one vanish
  and the exponents occupy two adjacent degrees. Shift all degrees
  by a common amount to make them nonnegative before applying it.
* `transfer` proves the four-term transfer at zero in §2 for
  an integer-scaled relation, a binomial with integer multiplier,
  and a finite string satisfying the physical update. Clear the
  dyadic denominators of the four coefficients by a common power
  of two, preserving the nonzero residue of the constant term.
* `margins` checks the numerical inequalities used in (5), the
  collision count and §7.

Run `lean -DwarningAsError=true Direct63ParityRank.lean` with
Lean 4.36.0. The first two printed lists use only `propext`,
`Classical.choice` and `Quot.sound`. The third is empty. The
remaining steps, including the determinant argument, polynomial
factorization and asymptotic bounds, are written mathematics.

## Boundary

The argument gives no effective threshold on s or enumeration
of the exceptional cycles. It uses a block of length much greater
than the prefix collision span r at a fixed strict width below four.
Neither paths with frequent higher excursions nor an arbitrary
escaping orbit are excluded.
