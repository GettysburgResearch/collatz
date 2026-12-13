# Prime divisors and all multiplicative relations among shifted polynomial values

**PROPOSED, conditional written proof.** We assume the
[effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L252-L266),
on a projective line and a product of two projective lines over
\(\mathbb Q\), with rational points. We use only existence of
the exceptional sets and constants. This external preprint has
not been verified here. An additional period hypothesis for one
part is specified below.

Consider primitive positive odd cycles
\(2^{a_i}x_{i+1}=3x_i+1\), of minimum \(s\to\infty\),
odd period p and \(M=o(p)\) states at least \(4s\).
Fix a finite list \(F_1,\ldots,F_m\) of nonconstant integral
polynomials irreducible over \(\mathbb Q\), allowing repetitions.
Write \(d_j=\deg F_j\). Take arbitrary shifts \(h_j\bmod p\)
on each cycle and put
\[
                     z_j(i)=F_j(x_{i+h_j}).
\]
They are nonzero for large s. Fix a finite set S of rational primes
including 2, 3 and all prime divisors of the leading coefficients.
Write \(U_S\) for the nonzero rationals supported on S, including
both signs. For nonzero integers z let \(R_S(z)\) be the product
of its distinct prime divisors outside S.

**One polynomial.** Under just the stated assumptions, fix any
irreducible F of degree at least two. Use this same F at any
fixed number of **distinct** shifts. Outside \(o(p)\) dates
the values are multiplicatively independent modulo \(U_S\).
For instance this holds for \(x_{i+h_j}^2+1\) at any such shifts.
The exponents in a possible relation need not be bounded, or
fixed ahead of time.

**General list.** Here assume also \(p\ge s^{1/3-o(1)}\), for
which the input on general cycles is
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
as in [NONCONCENTRATION](NONCONCENTRATION.md). This numerical
irrationality-exponent input has not been independently verified.
For each i declare \(j\sim k\) when \(z_j(i)/z_k(i)\in U_S\).
Outside \(o(p)\) dates, **simultaneously for all**
\(e\in\mathbb Z^m\),
\[
 \boxed{\displaystyle
      \prod_j z_j(i)^{e_j}\in U_S
                  \quad\Longleftrightarrow\quad
      \sum_{j\in C}e_j=0\ \text{ for every equivalence class }C .}  \tag{1}
\]
For each fixed \(\delta>0\), also outside \(o(p)\) dates,
\[
 \boxed{\begin{split}
      R_S(z_j(i))&>s^{d_j-\delta}\qquad(1\le j\le m),\\
      \gcd(|z_j(i)|,|z_k(i)|)&<s^\delta\qquad(j\not\sim k).
 \end{split}}                                                      \tag{2}
\]
All exceptional proportions are uniform in the shifts **per
choice of the list of shifts**. We do not take the union over
all possible lists of shifts.

**What the classes mean.** If \(\gcd(p,\sum a_i)=1\), in particular
below eightfold spread, then outside \(o(p)\) dates the classes
are explained by boundedly many true steps. More precisely there
is a fixed J depending only on the polynomials. For \(j\sim k\),
after perhaps interchanging them, \(h_k-h_j=t\bmod p\) for some
\(0\le t\le J\). The actual word over those t departures has
affine map \(T(X)=2^{-a}(3^t X+C)\) satisfying
\[
                    F_k(T(X))=c F_j(X)
                    \quad\text{identically},\quad c\in U_S .      \tag{3}
\]
The converse is immediate. For instance \(X+1\) at consecutive
dates with \(a_i=1\) gives a ratio \(3/2\). Such identities have
to be allowed. The argument for (1)–(2) needs no coprimality
of the full clock with p.

## 1. Distinct fibers from bounded windows

Let B bound the absolute values of all complex roots in the fixed
list, and take \(J>200(1+B)\) integral. On any fixed-length
window without marks, the affine maps from its start to two times
more than J apart cannot pull back roots in the list to the same
point, for large s. Indeed coincidence would mean
\[
                    3^t\alpha+C=2^a\beta
\]
for two roots and the intervening word of length \(t>J\).
Every prefix satisfies
\[
    \frac14\le\frac{2^{A_l}}{3^l}
       =\frac{x_{\rm start}}{x_{{\rm start}+l}}
              \prod_{j<l}(1+1/(3x_{{\rm start}+j}))\le 8 .
\]
Thus \(C/3^t=\sum_{l<t}2^{A_l}/3^{l+1}\ge t/12\),
whereas the root equality gives \(C/3^t\le9B\).
All fixed windows are taken before \(s\to\infty\).
There are finitely many words per window because each departure
at an unmarked state has \(a_i\le3\).

We use the following selection observation. If a set of dates
has size at least \(\epsilon p\), then for any fixed m' one can
choose a fixed length L such that at least \(\epsilon p/2\)
of its dates start windows with \(m'\) such dates spaced more
than J apart. Indeed set \(k=(J+1)m'\), and use the cyclic
gaps between consecutive dates. The sum of distances to the
k-th following date over all starting dates of the set is \(kp\).
For \(L>2k/\epsilon\) all but fewer than \(\epsilon p/2\)
starts have at least k hits in the window. A greedy selection
gives the claimed spacing. Dropping the windows with any mark
in either of two specified columns costs only \(O(LM)=o(p)\)
dates.

## 2. Applying the truncated inequality

First fix a single polynomial F of degree d. If the first assertion
of (2) fails on a positive proportion, select \(m'\) of these
dates in windows as above, with \(m'\delta>3\). Work in the
projective line with variable X equal to the initial odd state
of the window. Take the reduced divisor consisting of infinity
and the roots of all \(F(T_l(X))\) for the selected offsets l,
where \(T_l\) is the corresponding rational affine map. It has
degree \(1+m'd\) by §1 and separability, and is defined over
\(\mathbb Q\). Off finitely many fixed primes the integer X
cannot meet infinity. Any contact with another component requires
divisibility of the corresponding actual value by that prime.
Thus the truncated count is at most
\(m'(d-\delta)\log_2 s+O(1)\) in binary units. The canonical
divisor plus this boundary has degree \(m'd-1\).
Theorem A with tolerance \(1/4\) and \(\mathcal O(1)\) would give
\[
             (m'd-1-1/4)\log_2 s
                       \le m'(d-\delta)\log_2 s+O(1),
\]
impossible. The exceptional sets for the finitely many choices
are finite on a projective line, so cannot contain the required
number of distinct states. This proves the first assertion of
(2) without any period lower bound.

Now consider two list members F,G of degrees d,e, with initial
coordinates \(X=x_{i+h_j},Y=x_{i+h_k}\). Suppose a positive
proportion of dates have
\[
                    R_S(F(X)G(Y))\le s^{d+e-\delta}.               \tag{4}
\]
Use the same window selection on these dates. On
\(\mathbb P^1\times\mathbb P^1\) take the two infinity fibers
and all the vertical and horizontal fibers defined by the
respective pulled back roots at the selected dates. The
boundary has geometric normal crossings by §1. The canonical
divisor plus boundary is \(\mathcal O(m'd-1,m'e-1)\).
At a prime where both coordinates meet a component the truncated
count charges it only once. As in [RAYS §1](RAYS.md), Theorem A
with \(\mathcal O(1,1)\) and tolerance \(1/4\) gives off its
exceptional set
\[
      (m'(d+e)-2-1/2)\log_2 s
                      \le m'(d+e-\delta)\log_2 s+O(1).
\]
Again this is impossible. We have used the rational discriminant
term zero in both applications. At each fixed choice of words
and offsets, bad model primes and S cost at most a constant.

Consequently a positive proportion of the selected starts lie
on one fixed exceptional curve along a subsequence. This
argument works just as well if the initial set of bad dates
is restricted by **additional conditions**, since the selected
starts themselves belong to that set. By the repeated-visit
argument of [RAYS §2](RAYS.md#2-repeated-visits-to-a-fixed-curve-force-lines),
the curve must be a line. To recall why, some fixed pair
of bounded-length affine words maps infinitely many distinct
points of the irreducible curve back to it. The map preserves
it by Bézout. Translation to its fixed point and diagonal scaling
give a monomial or a homogeneous defining polynomial, hence
a line. One may require both words unmarked by dropping
\(o(p)\) starts. Both coordinates are distinct across starts,
so we obtain
\[
                        Y=\lambda X+u,\qquad
                      \lambda,u\in\mathbb Q,\quad\lambda>0         \tag{5}
\]
with fixed coefficients. Rationality follows from any two points,
and positivity from both coordinates tending to infinity.

## 3. From a shared divisor to an affine identity

Apply §2 to dates with \(\gcd(|F(X)|,|G(Y)|)\ge s^\delta\).
Discard marks at the two endpoints. Such dates satisfy (4) with
\(\delta/2\) for large s by the bound
\[
 R_S(F(X)G(Y))\le
      |F(X)G(Y)|/\gcd(|F(X)|,|G(Y)|).
\]
On a line (5) supporting a positive proportion of these dates,
\[
                       G(\lambda X+u)=c F(X)                     \tag{6}
\]
as polynomials for some \(c\in\mathbb Q^\times\). Otherwise the
two polynomials over \(\mathbb Q\) are coprime by irreducibility,
so a Bézout identity with denominators cleared would bound the
integer gcd by a constant. In particular \(d=e\).

For the **one polynomial** statement, \(F=G\) has at least two
distinct complex roots. A positive rational affine map permuting
these roots must be the identity. Some positive iterate fixes
two distinct points, hence is the identity, forcing
\(\lambda=1,u=0\). This is impossible at distinct shifts by
primitivity. Thus every pair gcd test here has \(o(p)\) hits,
without the period assumption.

For the **general list**, apply §2 with the further restriction
that the two values are inequivalent modulo \(U_S\).
By the period hypothesis and the [window estimate](WEDGE.md),
a fixed line (5) making a positive fraction of visits must have
\(\lambda\in\langle2,3\rangle\). Indeed otherwise (3) of
[NONCONCENTRATION](NONCONCENTRATION.md) applies off
\(O(M+s^\sigma)=o(p)\) dates. Equation (6) now gives
\[
                  c=\lambda^d\,\frac{\operatorname{lc}(G)}
                                         {\operatorname{lc}(F)}
                         \in U_S ,
\]
contradicting the inequivalence. This proves (2).

## 4. Arbitrary exponents and the short branch description

At a date satisfying (2) for \(0<\delta<1/(2m)\), take one
representative per class. Every representative has a prime
outside S not dividing any other representative. Otherwise
its outside radical is bounded by the product of its pairwise
gcd's, at most \(s^{(m-1)\delta}\), contradicting (2).
This proves (1) by valuing an arbitrary product at those primes.
In the one-polynomial case use all indices as representatives
and the pair gcd bound just proved. This also explains the
uniformity in exponents, no matter how large.

Finally suppose \(\gcd(P,p)=1\), \(P=\sum_i a_i\).
If the short-word explanation (3) failed on a positive fraction
of dates for one pair of equivalent values, first use the
single-coordinate bound in §2. Except on \(o(p)\) dates the
values have gcd at least \(s^{1/2}\), since all their prime
divisors outside S coincide. Apply §§2–3 with this extra
failure condition. We get (5)–(6) on a positive proportion of
failure dates, with \(\lambda=2^a3^b\) for fixed integers a,b.
The phase argument in NONCONCENTRATION §3 gives
\(h_k-h_j\equiv b\bmod p\). Interchange the columns if needed
to make \(b\ge0\). After dropping \(o(p)\) dates, the actual
b-step words here are unmarked. Some fixed word still occurs
at a positive fraction of the failure dates. Its affine map
agrees with (5) on infinitely many distinct inputs and thus
coincides identically. Equation (6) gives (3), and §1 bounds
\(b\le J\) by transporting a root. This contradiction proves
the short-word explanation.

For any fixed finite family of nonzero rational functions with
rational coefficients, factor their numerators and denominators
over \(\mathbb Q\) and enlarge S by the primes from the constant
factors and leading coefficients. Applying (1) to the resulting
irreducible factors gives all relations modulo \(U_S\) by adding
the signed factor exponents inside each class. The list of
functions stays fixed. The argument gives no estimate uniform
in families of growing degrees or coefficients.
