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
