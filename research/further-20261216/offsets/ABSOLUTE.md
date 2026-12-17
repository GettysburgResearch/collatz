# The power comparison on the fixed rational locus

**Proposed written theorem.** Assume the published
[EffectiveSubspace statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean)
in bounded degree. For a fixed prime p the proof uses field degrees at
most \(p(p-1)\). The notation and arithmetic hypotheses on the sequence
are those of [Hilbert §1](HILBERT.md). Suppose the selected coordinates
are generic on an irreducible fixed rational locus of dimension r, and
that for fixed integers \(0\le e_i<p\) the prime support of
\(\prod C_{n_i}^{e_i}\) modulo p has total binary log weight \(o(N)\).
Here support modulo p means primes whose order is not divisible by p.
Write \(M_i=1-Y_i\) and
\[
             F=\mathbb Q(Y_0,\ldots,Y_s),\qquad
                         P=\prod M_i^{e_i}.
\]
If \(P\notin F^{*p}\), then
\[
        \boxed{\displaystyle
             1-\frac{m_{ij}}{r L_j}\ge
             \left(\frac{pK_h}{\gamma^{r-1} L_h}\right)^{1/r}}
                   \qquad (i<j,\ \text{any } h).                 \tag{1}
\]
In particular \(p\le\gamma^r\). The field F here is over the fixed
rationals. There is no assumption that the dimension persists over
the field of negligible-height sequences.

## 1. The fixed list of forms

Use the vector spaces \(B_t\), local ring R, and ideals \(I_u\)
of [Hilbert §3](HILBERT.md) over \(\mathbb Q\). The origin belongs
to the locus since the two-orders of all coordinates grow linearly.
The same monomial counting proof there gives
\[
      \dim B_t=D t^r/r!+o(t^r),\qquad
      \dim R/I_u\le E u^r/r!+o(u^r),\qquad
                    E=\gamma^{r-1} L_h D/K_h .
\]
The argument for (1) is [Hilbert §§2–3](HILBERT.md), with the
following changes. Write \(U^p=P\), choosing one algebraic root
at each sampled point, and use the fields
\(L=\mathbb Q(U,\zeta_p)\). Their degrees are bounded by \(p(p-1)\),
and their log discriminants are \(o(N)\). Indeed remove rational
pth powers from P, retaining only its sign and the primes of nonzero
residue, each to exponent at most \(p-1\). The remaining signed
integer has log size \(o(N)\) by the hypothesis and the negligible
weight of the primes in \(6X\). A pth root of this integer and a
primitive pth root of unity generate L. They are algebraic integers of
bounded degree and negligible height. A bounded integral linear
combination generates L by separating its finitely many embeddings,
and the discriminant bound follows from the squared differences of
its conjugates.

First suppose P has no pth root even in \(\overline{\mathbb Q} F\).
Take the actual vector of evaluations of a basis of \(B_t\) and
its copies multiplied by \(U^j\), \(1\le j<p\). At each place above
two, U approaches one fixed pth root of unity \(\zeta\) to positive
order in the normalization by \(H_*\). Indeed \(U^p=P\to1\) at two
and the distinct roots of unity have fixed pairwise distances.
In the local maps to \(R/I_u\) replace U by
\(\zeta S_u(Y)\), where \(S_u\) is the Taylor polynomial of
\(P^{1/p}\) with constant term 1 as in Hilbert §2. The powers of
\(\zeta\) are fixed algebraic constants. The finitely many choices
of local bases for fixed t therefore come from a **fixed finite list**
of forms of bounded height. The choice is made separately at each
place over two, using the matching branch in that completion. At
infinity and three use the rational bases in Hilbert §3 on each
copy. The additional costs of the powers of U are \(O(t^r)\)
in the normalized sums, since \(|U|_v=|P|_v^{1/p}\).

If P has a geometric pth root, write \(P=c(G/H)^p\) with G and H
in the rational coordinate ring and \(c\in\mathbb Q^*\) nonsquare
when \(p=2\), and generally not a pth power in \(\mathbb Q\).
The descent argument is that of Hilbert §2, using regularity of F
from the generic rational points. Use only one basis of \(B_t\) as
vector, and apply its Case B with \(G-H S_u/\alpha\), \(\alpha^p=c\).
The quotients for the p choices of \(\alpha\) are conjugate and
the sum of their dimensions is at most
\(\dim R/I_u+O(u^{r-1})\) by the same two-ideal argument there.
The field \(\mathbb Q(c^{1/p},\zeta_p)\) is now fixed. The bases at
two again use only a fixed finite list of forms.

## 2. Why the output coefficients are fixed

In either case use the integration of local orders in Hilbert §2.
If (1) fails, for a sufficiently large **fixed** t the log of the
unnormalized product of all local row values above two, three and
infinity, weighted by local degrees divided by the field degree,
is at most \(-\epsilon H_*\) for some fixed \(\epsilon>0\).
If any row is zero, it already supplies a relation from the fixed
list. Otherwise the projective vector height is \(\asymp_t N\) from
the coordinates 1 and a nonconstant Y having a three-adic pole.
The total denominator loss away from the chosen places is \(o_t(N)\),
since the coordinates there have denominators dividing fixed powers
of X and the possible extra factor U has absolute value
\(|P|_v^{1/p}\). Hence dividing the row values by the local
vector norms gives the required exponent beyond the vector length,
choosing the theorem parameter n sufficiently large that
\(1/(n+1)\) fits within the fixed saving relative to the vector
height.

As in [Distance §3](DISTANCE.md), the height threshold is \(o_t(N)\)
because the degrees, number of forms and sum of log ideal norms over
two and three are bounded, the form heights are bounded, and the log
discriminant is negligible. The separate output bound of the linked
statement is
\[
          4^b(b+1)^2(1+\operatorname{listHeight}(\mathcal L))
\]
for vector length b and form list \(\mathcal L\). In particular it
does **not** grow with the field discriminant. By Northcott there
are only finitely many possible annihilating rows after normalizing
one nonzero entry. Thus one fixed nonzero row of algebraic constants
holds on an infinite subsequence.

This is impossible. In the first case the binomial \(T^p-P\) is
irreducible over \(\overline{\mathbb Q}F\), so the p copies of the
basis are independent over the algebraic constants. A fixed relation
holding at the samples would make its norm from the extension vanish
on the generic locus, a contradiction. In the second case independence
is simply independence of the rational basis after scalar extension.
This proves (1).

## 3. The numerical consequences

When \(r=p=2\), the estimate gives the .587 spacing in Hilbert §3.
When \(r=p=3\), put \(z=L_j/K_j\). Taking \(h=j\) in (1) gives
\[
         \frac{L_j-m_{ij}}{K_j}
                  \ge 3(3/\gamma^2)^{1/3} z^{2/3}-2z .
\]
The right side is concave on \([1,\gamma]\). At one its value is
greater than 1.156 since \(\gamma<1.585\). At \(\gamma\) it equals
\(3\sqrt[3]3-2\gamma>1.156\), using \(1.442^3<3\).
The real gap estimate of Hilbert (1) now implies
\[
 L_i/L_j\le1-0.156/(\gamma-1)<.734 .                             \tag{2}
\]
No comparable spacing claim for \(r=3,p=2\) follows from this
calculation. That case uses [Surface](SURFACE.md).
