# Sparse corrections in an expanding rational recurrence

**Proposed written theorem.** Let \(A>B>1\) be coprime integers.
All logs in this file are natural. Fix a bound C. Consider
\[
       B z_{t+1}= A z_t-c_t,\qquad
       z_t\in\mathbb Q,\quad c_t\in\mathbb Z,\quad
       |z_t|,|c_t|\le C.                                             \tag{1}
\]
Let \(h(z)=\log\max(|p|,q)\) for \(z=p/q\) in lowest terms with
\(q>0\). Suppose for some integer \(b>1\) dividing B
\[
                        h(z_t)=t\log b+O_C(1).                       \tag{2}
\]
Here a bound for the constant is part of the data. There are
\(\eta,c>0\) depending only on the data such that for all large N,
uniformly even for **finite** paths \(z_0,\ldots,z_N\),
\[
           \#\{ \eta N\le t<N:c_t\ne0\}\ \ge\ c\log N.                \tag{3}
\]
In particular there are \(\gg(\log N)^2\) nonzero corrections
through date N, by disjoint geometric intervals.

For example the same squared-logarithm lower bound holds for the
nonzero digits of a rational number in a nonterminating greedy
base \(A/B\) expansion. It applies to bounded signed integer
digits if the remainders are eventually nonzero. The latter
qualification matters, as disjoint finite expansions of zero can
be inserted after arbitrarily long silences. We explain the
applications to expansions and to a missing word on a positive
Collatz segment in §5.

The sign and the place of contraction matter. The small integer
errors in [PR 233, SAMPLES](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/SAMPLES.md)
drive an **integer** trajectory. Here the state stays bounded and
its denominator grows. We use the simultaneous sampling idea there
and a bivariate variant of the [gap construction](../tensor/PADE.md).
The crucial point is to change the starting date *after* producing
an algebraic relation. Its degree must change at an integral rate,
while its evaluation imposes an incompatible height rate.
There is no appeal to a uniform Subspace Theorem for growing
dimensions.

[Height.lean](Height.lean) checks the dimension and alphabet
inequalities in (5), the small-kernel pigeonhole step with
bounded evaluation rows, the height inequality after clearing
denominators, the degree and valuation error accounting after
rescaling, and the arithmetic impossibility in (9). The
polynomial constructions, resultants, sampling and asymptotic
claims are written arguments.

## 1. A height comparison with one growing degree

Let \(L\to\infty\). Let \(m\to\infty\) with \(m=o(L)\).
Use the sum of absolute coefficients as polynomial norm.
Let \(R(X,Y)\in\mathbb Z[X,Y]\) be irreducible over the rationals,
with
\[
       \deg_X R=d=O(m),\qquad
       1\le \deg_Y R=r=O(1),\qquad \log\|R\|=o(L).
\]
Suppose \(R(x,y)=0\) for rationals with
\(h(x)\asymp L,\ h(y)=O(mL)\). Then
\[
                       d h(x)-r h(y)=o(mL).                        \tag{4}
\]
All the objects may vary along the sequence. Here is an elementary
proof of the needed uniformity.

First, **any** nonzero integer polynomial U of the same order of
degree bounds and \(\log\|U\|=o(L)\) vanishing at this pair must be
divisible by R in \(\mathbb Q[X,Y]\). Otherwise the resultant in Y
of R and U is a nonzero integer polynomial in X vanishing at x.
Indeed R is primitive in Y over \(\mathbb Q[X]\), and evaluating
the resultant identity gives the vanishing even if degrees drop.
The determinant has bounded order, so its log norm is \(o(L)\).
A nonzero rational root of any such polynomial has numerator and
denominator dividing the nonzero constant and leading coefficients
after stripping powers of X. This contradicts \(h(x)\asymp L\).

If \(d=0\), the rational root bound applied to R already proves
(4). Otherwise take any fixed integer \(K\ge4\) and let
\(k=(K-2)d\). Choose a nonzero integer polynomial U with
\[
 \deg_X U<k,\quad \deg_Y U\le (K-1)r,\quad
 \log\|U\|=o(L),\qquad
                 R U=P+X^k Q,\quad \deg_X P,\deg_X Q<d .             \tag{5}
\]
To see existence, impose zero coefficients for X-degrees
\(d,\ldots,k-1\). There are at most \((k-d)(Kr+1)\) homogeneous
conditions on \(k((K-1)r+1)\) unknowns. The difference is
\(d(2r+1)\), a fixed positive fraction of the unknown count.
For each output coefficient the sum of absolute entries of the
linear form is at most \(\|R\|\). Take inputs in
\(\{0,\ldots,H-1\}\), \(H=\lceil(4\|R\|)^{2K^2}\rceil\).
There are at most \(3H\|R\|\) values per output. Pigeonhole and
subtract. The number of unknowns is \(O_K(m)\), so this gives
the claimed norm.

Since X does not divide R, the lowest X-degree in RU is below k.
Consequently \(P\ne0\). By the resultant observation \(P(x,y)\ne0\)
because \(\deg_X P<d\). Thus \(x^k=-P(x,y)/Q(x,y)\). The two
evaluations have a common denominator from the same degree box.
After clearing it both numerators are bounded by
\(\|RU\|\exp((d-1)h(x)+Kr h(y))\). Therefore
\[
          ((K-3)d+1)h(x)\le Kr h(y)+o(L).                           \tag{6}
\]
Interchange X and Y in the construction. The new auxiliary
polynomials still have **bounded Y-degree**, and X-degree
\(O_K(m)\), so the same resultant in Y still proves nonvanishing.
This gives
\[
          ((K-3)r+1)h(y)\le Kd h(x)+o(L).
\]
Divide by \(K m L\), pass to upper limits, then let K grow.
This proves (4).

## 2. A small polynomial at the sampled point

We isolate a general impossibility. Put
\[
       x=(B/A)^L,\qquad S(X)=\sum_{i=0}^{m-1}a_i X^i,
                 \quad a_i\in\mathbb Z,\quad \log(1+\|S\|)=o(L).
\]
Here L is integral, \(m\to\infty,\ m=o(L)\). Suppose rational
values \(y_0,\ldots,y_m\) satisfy
\[
     y_j=a_j+x y_{j+1},\qquad
     |y_j|\le \exp(o(L)),\qquad
     h(y_j)=j L\log b+o(mL)                                         \tag{7}
\]
uniformly in the indicated ranges. We will show that this cannot
hold on any sequence going to infinity.

Choose a fixed \(0<\rho<\log(A/B)/\log A\), \(D=\lfloor\rho m\rfloor\),
and a fixed integer \(r_0\) with \(\rho(r_0+1)>2\).
There is a nonzero integer polynomial \(P(X,Y)\) with degree bounds
\((D,r_0)\), log norm \(o(L)\), and
\[
                         X^m\mid P(X,S(X)).
\]
Indeed there are more than \(2m\) unknowns and m homogeneous
conditions. Each row has absolute sum at most
\((r_0+1)(1+\|S\|)^{r_0}\), so the same pigeonhole argument as
in (5) applies. This step needs integer coefficients in S.

By (7), \(y_0-S(x)=x^m y_m\). Hence
\[
                  |P(x,y_0)|\le \exp(o(L)) x^m .
\]
For the polynomial evaluated at S use its X-divisibility and
the norm bound after substitution. For the replacement of S by
\(y_0\) use the difference of two powers, with bounded degree.
But a nonzero value is at least
\[
          \exp(-D L\log A-r_0 h(y_0))=\exp(-D L\log A-o(mL)).
\]
This contradicts the choice of \(\rho\). Thus \(P(x,y_0)=0\).

Take a primitive irreducible factor R vanishing at the pair.
Its log norm is \(o(L)\). For completeness, substitute
\(X=Z^{r_0+1},\ Y=Z\); the norms of P and of its factors are
unchanged because the exponents do not collide. The resulting
univariate degree is \(O(m)\). For a factor of a nonzero integral
polynomial of degree n its norm is bounded by \(2^n\) times the
norm of the original polynomial. This follows by multiplying
\(1+|\alpha|\le2\max(1,|\alpha|)\) over the selected roots,
using multiplicativity of Mahler measure and its lower bound
one on nonzero integer polynomials. Its upper bound by the
coefficient norm follows by averaging the log modulus on the
circle. Thus \(m=o(L)\) suffices. A factor solely in X cannot
vanish at x by the rational root bound.

Pass to a subsequence with fixed \(r=\deg_Y R\ge1\). By (4) and
\(h(y_0)=o(mL)\),
\[
                            d=\deg_X R=o(m).                       \tag{8}
\]

## 3. Move the same irreducible factor to the last sample

Form
\[
          R_*(X,Y)=X^{-v} R(X,S(X)+X^m Y)
\]
where v is the greatest common X-power in the substituted
coefficients. This polynomial is irreducible over \(\mathbb Q\):
the change is an automorphism in the polynomial ring in Y over
the Laurent ring \(\mathbb Q[X,X^{-1}]\). The original R is
irreducible there since it has positive Y-degree and X does
not divide it. Removing all common X-powers then leaves an
irreducible polynomial over \(\mathbb Q\). We have
\[
               R_*(x,y_m)=0,\qquad \deg_Y R_*=r,\qquad
                       \log\|R_*\|=o(L).
\]
The degree before stripping lies between \(rm\) and \(rm+d\):
use the coefficient of \(Y^r\) for the lower bound.

We claim \(v=m+O_r(d)\). First
\[
      |R(x,S(x))|\le \exp(o(L)) x^m
\]
by \(R(x,y_0)=0\) and (7). The integer polynomial \(R(X,S(X))\)
has log norm at most \(o(L)\) if nonzero. Its first nonzero
term of degree a would give an absolute value at least
\(x^a/2\), by dominance over the tail since
\(x=(B/A)^L\). Therefore \(a\ge m\), and this also covers
identical vanishing. All positive Y-degrees in the substitution
are divisible by \(X^m\), proving \(v\ge m\).

For the other direction the constant and linear coefficients give
\[
 X^v\mid R(X,S(X)),\qquad
       X^{v-m}\mid R_Y(X,S(X)).
\]
Their common power \(X^{v-m}\) divides
\(\operatorname{Res}_Y(R,R_Y)\) by the polynomial Bézout identity.
This is nonzero by irreducibility and characteristic zero.
Its degree in X is at most \((2r-1)d\) by the determinant
formula, proving the claim.

By (8) it follows that
\[
                           \deg_X R_*=(r-1)m+o(m).
\]
Apply (4) again, now to this relation and \(y_m\). Divide by
\(mL\) and take limits. The forced equality is
\[
                       (r-1)\log A = r\log b .                       \tag{9}
\]
This is impossible because \(b>1\) and \(\gcd(A,b)=1\).
This finishes the proof of impossibility in (7).
Only irreducibility of a single factor, used twice, was needed.

## 4. Sampling a sparse set of corrections

If (3) were false there would be \(N\to\infty\), \(s=o(N)\)
with \(s\ge0\), and a sequence of paths such that only
\(k=o(\log N)\) nonzero corrections occur in \([s,N)\).
Indeed take both proposed constants tending to zero.
Choose an integer \(H\to\infty\) so slowly that
\((k+1)\log H=o(\log N)\). Let \(t_i\) be the exceptional
indices relative to s. By simultaneous Dirichlet approximation
choose \(1\le a\le H^k\) so that
\[
                  \|a H t_i/N\|_{\mathbb R/\mathbb Z}\le1/H
\]
for all i. For \(k=0\) use \(a=1\). This follows by putting
\(0,\ldots,H^k\) multiples of the vector modulo one in \(H^k\)
cubes of side \(1/H\).
Take \(L=\lfloor N/(aH)\rfloor\). Thus \(L=N^{1-o(1)}=o(N)\)
and \(\|t_i/L\|\le2/H\) eventually, since the rounding costs
\(O(N/L^2)\).

Put \(u=\lceil 2L/H\rceil,\ w=2u+1,\ t_*=s+L-u\). Use
\(m=\lfloor (N-t_*)/L\rfloor\) consecutive full blocks of L
steps starting at \(t_*\). Every exception within these
blocks is in the first w steps of its block. Here \(w=o(L)\),
\(t_*=o(N)\), \(m\to\infty,\ m=N^{o(1)}=o(L)\), and
\(mL\sim N\). Set
\[
  y_j=A^w z_{t_*+jL},\qquad
  a_j=\sum_{i=0}^{w-1} c_{t_*+jL+i}B^i A^{w-1-i}.
\]
Iteration of (1) gives (7) with \(x=(B/A)^L\). The \(a_j\)
are integers with \(\sum |a_j|\le C m w A^w=\exp(o(L))\)
as an upper bound. The real bound on \(y_j\) follows from
(1), and multiplying a rational by \(A^w\) changes its height
by at most \(w\log A\), giving the required uniform height
formula from (2). This contradicts §3 and proves (3).

## 5. Applications

### Real digit expansions

Let \(z_{t+1}=(A/B)z_t-d_t\) with rational \(z_0\), bounded
integer digits \(d_t\), bounded real remainders and \(z_t\ne0\)
eventually. Use \(c_t=B d_t\). For each prime \(p\mid B\), once
the remainder has negative p-adic valuation, that valuation
falls by \(v_p(B)\) at every step, by (1) and coprimality.
Other primes in the denominators stay at their original
exponents or decrease. Hence either (2) holds with b the
product of the full prime powers of B that become active, or
the denominators stay bounded. In the latter case there are
only finitely many states, and an uninterrupted stretch of
zero digits has bounded length once zero is avoided, by
strict expansion. This gives the asserted lower bound.
This argument is for the real recurrence. It does not give
a positive asymptotic digit density.

### A periodic sequence of multipliers

Suppose
\[
         2d_{j+1}=3^{e_j}d_j-k_j,\qquad |d_j|,|k_j|\le C
\]
with integral \(k_j\), periodic binary \(e_j\) of period p and
q ones per period, \(3^q>2^p\). Suppose \(d_0\) has reduced
denominator 2. The reduced denominator at date j is exactly
\(2^{j+1}\), by induction. Sample every p steps. This gives
(1) with \(A=3^q,\ B=b=2^p\) and integer corrections bounded
in terms of C and p, zero whenever all constituent \(k_j\)
vanish. Thus on any such bounded path with n steps there
are \(\gg_{C,p}(\log n)^2\) nonzero \(k_j\). Only finitely
many periodic words occur for fixed p.

Apply this to [PR 234, EXIT_WORD §§2–3](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/bands/EXIT_WORD.md).
After an exit at t from one of its finitely many negative
cycles, let \(a_s=F^s(r_t)\) be the signed periodic orbit,
and take \(d_j=(r_{t+j+1}-a_{j+1})/M\). Here M in that
file is \(2^b\) with b the bit precision, unrelated to the
integer b in (2). The first value is \(1/2\), and for the first
\(\lfloor b/3\rfloor\) steps the parity agrees with the cycle.
The displayed recurrence holds with the crossing integers,
and the real states and digits are uniformly bounded.
Consequently each such exit forces \(\gg(\log b)^2\) nonzero
crossings, each within a bounded number of steps of a hit
by the circle test there. The half-length exit windows are
disjoint. Using the remainder of the proof of EXIT_WORD gives
the following replacement for its bound (1):
\[
 \#\{\text{odd hits of W within }[A,A+C]\}
         \gg N\min\left(\frac1{1+A},
                        \frac{\log^2(2+A)}{\log N}\right).            \tag{10}
\]
Here A is again a bit position, \(0\le A\le(1-\epsilon)\log_2 N\);
the N positive shortcut states are consecutive, distinct and
bounded by a fixed power of N. Constants and width C may depend
on the word, the power and \(\epsilon\).
Specifically, failure with widths tending to infinity implies
\(o(N/(1+A))\) hits. As in EXIT_WORD §§1–2 the remaining regime
is \(A\to\infty,\ A=o(\log N)\), with \(b\sim A\) and
\(\gg N/\log N\) disjoint exit windows. Our new count on them
contradicts the second term in the minimum. The inputs on
resonance, on the circle and on the other regimes in EXIT_WORD
remain external written arguments.
Neither (10) nor the expansion theorem proves convergence
of all positive Collatz trajectories.
