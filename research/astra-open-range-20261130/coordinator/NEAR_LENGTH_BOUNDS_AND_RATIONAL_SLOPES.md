# Near-length concentration does not remove rational projection exceptions

**Elementary control for the current smoothing route.** This is a general measure construction, not a claim about the actual Collatz inverse-carry sets and not a mathematical novelty claim. It explains why the dimension-zero exceptional set in the [uniform carry theorem](../explorer_a/UNIFORM_ABSOLUTE_CARRY_MEASURES.md) cannot be discarded merely because the physical dilations are rational.

For every fixed \(p>0\), there is a nonatomic probability \(\mu\) on \([0,1]\) such that
\[
 \mu(I)\le C_p |I|\bigl(1+\log(1/|I|)\bigr)^p\qquad(0<|I|\le1),
\]
but every fixed finite rational linear combination of independent copies of \(\mu\) has singular distribution. Translations of those combinations are singular too. Thus even an arbitrarily small positive logarithmic loss from length does not imply absolute continuity at any prescribed rational slope.

## A sparse digit construction

Choose \(0<c<p/4\). For all sufficiently large integers \(j\), put
\[
 n_j=2^{2^j},\qquad \ell_j=\lfloor c\,2^j\rfloor .
\]
The binary positions \(n_j+1,\ldots,n_j+\ell_j\) are forced to zero. All other binary digits are independent fair bits. Choose the initial index so these blocks are disjoint and have positive lengths, and let \(\mu\) be the distribution of the resulting number.

Let \(F(k)\) count forced positions among the first \(k\) digits, for \(k\ge1\). If the latest started block has index \(j\), then
\[
 F(k)\le \sum_{i\le j}\ell_i\le c\,2^{j+1}\le 2c\log_2 k .
\]
Before the first block the same estimate is trivial. Every compatible dyadic cell of length \(2^{-k}\) therefore has mass
\[
 2^{-k+F(k)}\le 2^{-k}k^{2c}.
\]
For \(0<r<1/2\), an interval of length \(r\) meets at most three cells of length \(2^{-k}\) when \(k=\lceil\log_2(1/r)\rceil\). Summing their masses, and using the trivial bound for larger intervals, gives
\[
 \mu(I)\le C_c r\bigl(1+\log(1/r)\bigr)^{2c},
\]
which implies the stated weaker exponent \(p\). Infinitely many fair digits remain, so there are no atoms.

## Every rational finite sum remains singular

Let \(K\) be the closed digit support. At each selected scale, every \(x\in K\) has the form
\[
 x=\frac{a}{2^{n_j}}+\varepsilon,\qquad
 a\in\{0,\ldots,2^{n_j}-1\},\quad
 0\le\varepsilon\le2^{-n_j-\ell_j}.
\]
Fix any finite list of rational coefficients \(q_1,\ldots,q_d\). Clear their denominators: \(q_i=A_i/D\), with integer \(A_i\) and \(D\ge1\). Write \(S=\sum_i|A_i|\). If \(S=0\), the sum is a point mass. Otherwise the compact set
\[
 D\sum_{i=1}^d q_iK=\sum_{i=1}^d A_iK
\]
lies, for every \(j\), within distance \(S2^{-n_j-\ell_j}\) of the grid \(2^{-n_j}\mathbb Z\), inside a fixed bounded interval depending only on the coefficients. It is covered by \(O_S(2^{n_j})\) intervals of length \(O_S(2^{-n_j-\ell_j})\). Their total length is \(O_S(2^{-\ell_j})\), which tends to zero. Hence this support has Lebesgue measure zero. Any joint distribution supported there is singular; independence is not even needed for this last conclusion.

## Consequence for the research route

For the two-coordinate product \(\mu\times\mu\), all rational projection slopes are exceptional, although the measure satisfies every power Frostman bound with exponent below one, and the general projection theorem allows at most a dimension-zero exceptional set. There is no contradiction because the rational numbers are countable.

This construction neither shows that a Collatz carry measure has such exceptional slopes nor rules out a physical smoothing argument. It only rejects an inference from interval concentration alone. A successful application must still establish an appropriate actual slope law, a quantitative transfer at the required shrinking scale, or an arithmetic theorem excluding the particular physical slopes from the exceptional set. Weak convergence to a continuous angle law alone does not supply the last two assertions.

Explorer C independently reconstructed the digit and covering estimates and checked the interval-boundary convention. No computation or Lean formalization is needed or claimed for this general control.
