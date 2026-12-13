# One field point per step on a fixed positive orbit

**PROPOSED written theorem.** This is a pointwise consequence of
the short-return lemma and a distance argument. There is no analytic
or number field hypothesis. Use the shortcut map
$T(2u)=u,\ T(2u+1)=3u+2$. Fix $x>0$, let $x_i=T^i x$,
and let $Q_n$ count the odd states at dates $0\le i<n$.

Fix **any** integer $k\ge7$, even or odd, and put
$h=\lfloor(k-3)/4\rfloor$. Choose a date i uniformly from
$0,\ldots,n-1$ and an independent z uniformly from the field of
$2^k$ elements. Use the absolute trace. Then
$$
 \boxed{\quad
 \Pr\{\operatorname{Tr}(z^{x_i}+z)=1\}
 \ \ge\ \frac{h}{6(h+2)n}(2Q_n-n-3).
 \quad}                                                         \tag{1}
$$
In particular if a trajectory avoids one for n dates, the last
factor in parentheses can be replaced by
$$
               2(n-\log_2 x)/\log_2(10/3)-n-3 .
$$
Indeed an odd departure at $x_i\ge3$ is bounded by $5x_i/3$,
and $x_n\ge1$. A strict violation of this deterministic *probability*
bound certifies a visit. A small sample alone is not such a certificate.

If x never reaches 1, for **every** sequence of degrees $k_n\to\infty$
the probability has lower limit at least
$$
                \frac{2\log_3 2-1}{6} > 0.0436.                  \tag{2}
$$
For a nonstandard cycle the probability in fact tends to $1/2$
as k grows if all odd parts are fixed and nontrivial, by the
classical additive polynomial character sum bound, applied after
removing powers of two. We need no such bound here. More simply,
once $2^{k-1}$ exceeds all odd parts on the bounded trajectory,
none is a power of two modulo $2^k-1$, so the probability is at
least $1/6$. On an escape $x_i\to\infty$ and
$2^n x_n=3^{Q_n}x\prod_{i<n,\,x_i\ {\rm odd}}(1+1/(3x_i))$.
The product contributes $o(n)$ to its logarithm, giving
$\liminf Q_n/n\ge\log_3 2$. This proves (2).
For a trajectory reaching one the probability tends to zero
uniformly in k, since both 1 and 2 always give trace zero in (1).

One can instead draw a fresh z for **each** date at the chosen
degree for n. By Hoeffding's inequality and Borel–Cantelli the
empirical proportion has the same dichotomy almost surely. Between
different n the draws can be arbitrarily dependent. Even a fixed
degree gives a positive gap using (1) and the weaker drift estimate.

## 1. One point has absolute distinguishing power

Write $N=2^k-1$. A positive exponent u is a match if
$u\equiv2^j\bmod N$ for some $0\le j<k$. Matches always give
identical trace to the identity by Frobenius. We claim that for
**every other exponent** the mismatch probability is at least
$1/6$, irrespective of k or the size of u.

Let $P(z)=z^u$ and let d be the probability of unequal traces of
P and the identity. If P is not a permutation, take a nontrivial
$u$th root of unity a in the field. Then $P(az)=P(z)$ but the
traces of $az,z$ differ half the time. Here and below every
nonzero linear form $\operatorname{Tr}(cz)$ is balanced by
nondegeneracy of the finite-field trace. A union bound gives
$2d\ge1/2$.

If P is a permutation, it is not additive, since an additive
multiplicative permutation fixing one is a field automorphism,
hence Frobenius, contradicting the nonmatch by cyclicity.
Choose a,b with $c=P(a)+P(b)+P(a+b)\ne0$.
Compare traces at the three arguments $az,bz,(a+b)z$.
Their original traces sum to zero. The traces after P sum to
$\operatorname{Tr}(cP(z))$, which is one half the time.
All three scalars are nonzero, so $3d\ge1/2$. This argument
only needs the union bound for two or three tests on the **same**
uniform z. [Distance.lean](Distance.lean) formalizes those finite
counting inequalities and the final counting comparison.

## 2. Every isolated false alignment pays for its own gap

Let D count all nonmatches among the n dates, U the odd matches
not congruent to 1, and A the odd matches congruent to 1.
By [Windows.lean, nearby](Windows.lean), an odd match followed by
*any* match within the next h dates is congruent to 1. This lemma
is about residues and does not require k odd. Each date counted
by U therefore forces h consecutive nonmatches immediately after
it, except possibly the last such date at the right boundary.
The blocks are disjoint, so $hU\le D+h$.

An odd state congruent to 1 is followed by a state congruent to 2,
since two is invertible modulo N. Its successor is either even or
counted by U. Charging successors gives $A\le n-Q_n+U+1$.
Combining with $Q_n\le A+U+D$ yields
$$
                   h(2Q_n-n)\le(h+2)D+3h .
$$
Section 1 gives (1). This charges actual failures to match even
when the same degree is used throughout an arbitrarily long
interval and the states have no height bound.

**Open step.** A small upper bound for this experiment on every
individual launch along even one subsequence would suffice. For
example any fixed constant below (2) works for growing degrees.
Sampling many changing initial integers cannot replace that
quantifier.


## 3. Constant point cost for detecting incompatible words

There is a stronger application to [three translated
traces](../lichtman-tensor/Coincidences.md). Use the hypotheses of
its §3 on a graph of r launches with fixed r, maximum date H,
a nonzero weight around a closed walk and inconsistent formal
affine equalities. No height bounds apply. Suppose
$H=o(M^2\log M)$. There is a distribution on odd degrees
$k\ll_r M\log M$ and positive shifts $v\ll_r(M\log M)^2$ such that,
for one uniform z in that field,
$$
    \Pr\{\text{some edge }(x,y)\text{ has }
     \operatorname{Tr}(z^{x+v}+z^{y+v})=1\}\ \ge\ 1/20             \tag{3}
$$
for all sufficiently large M. Here x,y denote the actual states
at the two dates, independent of the draw. The *same* shift and
field point serve all the comparisons. In particular this works
on the four comparisons at two parity disagreement dates and
their successors, with arbitrarily large ordinary launches.
The trace values at a few chosen dates of a single path can
likewise detect a prefix failing the common-period test of that
note. The claim addresses the cost of reading functions at field
points. It makes no assertion about finding disagreement dates.

Here is the distribution. Keep just the $r+1$ witness edges of
the graph proof for the analysis. Fix a large integer B depending
on r. Enlarge P from [Systems](../lichtman-tensor/Systems.md) to
contain every prime up to B. Choose d prime in its permitted
interval by Bertrand's postulate, and choose m up to M prime
to P with weights $\varphi(m)$. Put $k=dm$, $U=(dM)^2$.
Choose c uniformly from 1 through U, and independently i
uniformly from 1 through 3. Set $v=c+i$.

For each fixed c, compare all three consecutive exponents with
this common offset. The graph argument applies with X,Y replaced
in its three-ratio lemma by $X+c,Y+c$. The unshifted equations
recovered are unchanged, and the bit bound for the minors is now
$O_r(H+1+\log U)$. Thus the probability of agreement as *whole*
functions for all three shifts on all witness edges is
$O_{r,B}(M^{-2}(1+(H+\log U)/d))=o(1)$, uniformly in c.

To pass to a single point we make the input exponents units.
Write
$$
                    R_k=\sum_{\ell\ {\rm prime},\ \ell\mid 2^k-1}1/\ell .
$$
For primes with $\operatorname{ord}_\ell(2)=j$, the reciprocal
sum is at most $(1+\log j)/j$ with natural log, since there are
at most j of them and each is 1 modulo j. All orders divide k
and exceed B for large M. If $T_P(X)=\sum_{m\le X,(m,P)=1}\varphi(m)$,
then $T_P(X)\sim c_P X^2$ for a positive constant. This follows by
expanding $\varphi(m)=m\sum_{a\mid m}\mu(a)/a$, summing multiples
coprime to P by periodicity and using the positive Euler product
over primes outside P. Consequently
$$
 \Pr(l\mid m)\le l T_P(M/l)/T_P(M)\ll_P 1/l,
 \qquad \limsup_M\Pr(l\mid m)\le 1/l
$$
for each fixed l in the latter bound. This uses
$\varphi(lu)\le l\varphi(u)$ and also covers l sharing a prime with P.

For orders prime to d we need $j\mid m$. Dominated convergence
for the summable majorant therefore gives a limsup contribution
to $\mathbb E R_k$ at most $\sum_{j>B}(1+\log j)/j^2$.
For the remaining orders write $j=dl$, so $l\mid m$, giving
$O_P((1+\log d)/d)=o(1)$. Hence B can make the limsup arbitrarily
small. For any fixed state x and index i the chance over c that
$x+c+i$ fails to be a unit modulo $2^k-1$ is at most $R_k+k/U$
by counting multiples. With $6(r+1)$ such tests, choose B so
that for large M all are units with probability at least $0.98$.

Except on a set of probability at most $0.1$, there is thus a
disagreeing pair of whole functions with both exponents units.
Choosing i retains such a pair with probability at least $1/3$.
Raise the uniform field element to the first exponent, which
permutes the field. The second exponent then becomes its ratio
to the first modulo $2^k-1$, with a positive representative.
It is a nonmatch, so §1 gives probability at least $1/6$.
This proves (3). Independent repetitions give exponentially small
miss probability. If comparisons are equal as ordinary integers
there are no false detections.

For the fixed [packed function](../lichtman-tensor/Packed.md) one
also has an elementary bound without randomizing exponents. A
nonzero difference on the multiplicative group is a sum of at
most $6k$ monomials after expanding both traces. Its multiplicative
translates span a space of dimension at most $6k$ over the field.
A basis of translates has supports covering the group by transitivity.
Thus the probability of a difference at a uniform field point is
at least $(1-2^{-k})/(6k)$.
