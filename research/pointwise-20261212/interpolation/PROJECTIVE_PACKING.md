# A denominator obstruction for arbitrary tangent forms

**PROPOSED method limitation.** The center bound in
[Center Packing](CENTER_PACKING.md) extends beyond coefficient vectors
of the form \(U+\xi V\). Even allowing arbitrary real coefficients, a
larger supply of distinct center parameters would force an extra factor
of at least **two** in the approximation exponent for \(\xi\) itself.
The argument uses rigidity of integer approximations to a geometric
progression. In particular it treats arbitrary nonlinear functions of
\(\xi\) when the required approximations exist.

## The bound

Fix \(\xi=\log 2/\log 3\), torus dimension r and any finite list of
real linear forms on \(\mathbb R^r\). Write \(\Phi\) for the vector of
their values. Assume each nonzero row u, after multiplication by a fixed
nonzero scalar if necessary, has arbitrarily large heights H with
\[
     \|h/H-u\|_\infty\ll H^{-\nu},\qquad
     h\in\mathbb Z^r,\qquad \nu>2.                                  \tag{1}
\]
The heights may be positive real numbers. They need not be the same for
different rows. Consider centers with coordinates
\(C_j=2^{b_j}3^{-a_j}\), \(a,b\in\mathbb Z^r\),
\(|a_j|,|b_j|\le J_j\), at which every exact form vanishes on the
logarithm vector. Thus
\[
                          \Phi(a)=\xi\Phi(b).
\]
Count the distinct parameters \(\Phi(b)\) and call this count T. If
\(d\ge2\) is an integer with \(\mu(\xi)<d\nu\), then
\[
               \boxed{T^d\le\left(\prod_{j=1}^r(4J_j+1)\right)^{d-1}.} \tag{2}
\]
Here \(\mu\) denotes the irrationality exponent. In particular the bound
of three stated by [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
allows \(d=2\), giving the same square bound as for \(U+\xi V\).
The general implication (2) does not use this external estimate.

## Why extra parameters are expensive

There is no sequence of lattice vectors \(v_0,\ldots,v_d\) such that
\(\Phi(v_j)=\xi^j\Phi(v_0)\) with \(\Phi(v_0)\ne0\). Otherwise choose a
row u nonzero on \(v_0\), apply (1) and put \(x_j=h\cdot v_j\). Then
\[
         x_j=H\xi^j u(v_0)+O(H^{1-\nu}),
         \qquad x_0x_{j+1}-x_1x_j=O(H^{2-\nu}) .
\]
The last quantities are integers tending to zero, hence vanish for
large H. Write \(x_1/x_0=p/q\) in lowest terms with positive denominator.
The exact equalities give \(q^d x_d=p^d x_0\), so \(q^d\mid x_0\).
Consequently
\[
           |\xi-p/q|\ll H^{-\nu}\ll q^{-d\nu}.
\]
The denominators are unbounded since \(\xi\) is irrational by prime
factorization. This contradicts \(\mu(\xi)<d\nu\).

For each distinct parameter choose one representative \((a,b)\). Map
d-tuples of representatives to the \(d-1\) vectors
\[
            a^{(i)}-b^{(i+1)},\qquad 0\le i<d-1 .
\]
If two outputs agree, the differences between the two input tuples
satisfy \(\Delta a^{(i)}=\Delta b^{(i+1)}\). Starting with
\(v_0=\Delta b^{(0)}\), take \(v_{i+1}=\Delta a^{(i)}\) through the
last input. Their values under \(\Phi\) form exactly the sequence just
considered. Thus all these values are zero and all representatives
agree in the two tuples. Counting the output box proves (2).

## Relation to the jet test

Within a parameter class, all differences of both exponent vectors
belong to the rational kernel \(E=\ker\Phi\cap\mathbb Q^r\). Once the
forms are fixed, all sufficiently high approximants of (1) annihilate E
exactly. Indeed take a fixed integral basis of its rational span and
use \(h\cdot v=O(H^{1-\nu})\) for each basis element v.
Thus for the full weighted jet test in Center Packing, if the rational
forms used in the jets are chosen that far along these approximations,
its fiber bound (3) applies unchanged. With \(d=2\), the parameter
obstruction of that note follows under its remaining hypotheses.

For example, taking a single tangent row \((1,\xi,\xi^2)\) would allow
centers varying in two independent directions in a three-dimensional
torus. But this row cannot satisfy (1) with any \(\nu>2\) if the
stated bound of three for \(\mu(\xi)\) holds. This explains why extra
center choices alone in this construction do not yield the desired
improvement in the cycle lower bound. The argument leaves open changes
to the jets or their analytic estimates and makes no assertion about
the truth of Collatz.

## Replay

[ProjectivePacking.lean](ProjectivePacking.lean) checks the integer
rigidity and denominator divisibility in `denominator`, and the
injection and count for unequal boxes in `pack`, given the absence of
such a sequence. The limiting argument and application to jets are
written. Both Lean theorems report only `propext`, `Classical.choice`
and `Quot.sound`. Use Lean 4.36.0, matching Mathlib and
`lean -DwarningAsError=true ProjectivePacking.lean`.
