# Strict fourfold odd spread through a 65,536-bit minimum

Let \(s>1\) and \(M\) be the least and greatest odd states of a primitive positive ordinary cycle. Then
\[
                       s\le2^{65536}\quad\Longrightarrow\quad M>4s .
\]
All native exponents are permitted. The [integer replay](check_exact_finite_four.py) checks 441 consecutive lower octaves and 97 upper lattice intervals. The published verification of ordinary starts below \(2^{71}\) covers that initial range. [Bařina, 2025](https://doi.org/10.1007/s11227-025-07337-0)

The known asymptotic fourfold theorem excludes an infinite family in each fixed width strictly below four, conditional on the cited exponent-three theorem. The physical-source four-segment method already applies at width four, with its sharp matched local energy and an ineffective separation input. The result here covers a specified finite range at the endpoint. It uses the ordinary folded sources, computes upper bounds on every allowable quantized energy with finite lattice counts, and uses a separate physical-residue certificate at small heights. It does not import an irrationality-exponent bound or the Subspace Theorem. [Previous fourfold result](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/cycles/phase6/FOURFOLD_ODD_SPREAD.md) · [Four-segment method, decoder and matching, including the earlier Weaver antecedents](https://github.com/GettysburgResearch/collatz/blob/5136b7fe70176172405a0de168a2de2ed26429b8/research/astra-global-rigidity-20261128/cycles/FOUR_COPY_WIDTH.md)

## Necessary clocks and physical cells

Assume \(2^{71}\le s\) and \(M\le4s\). In fact \(M<4s\) by parity. Set \(L=2s\) and fold every odd site \(x\) to \(Z=cx\in[L,2L)\), where \(c\in\{1,2\}\). Write \(p\) for the primitive odd period, \(A\) for the total valuation, \(\rho=A/p\), \(\gamma=\log_2 3\). The ordered labels satisfy the [lifted identities](../coordinator/EVERY_CYCLE_ODD_SPREAD.md)
\[
     Z_{r+p}=2Z_r,\quad c_{r+p}=2c_r,\quad Z_{r+A}=3Z_r+c_r.
\]
These follow from the strictly increasing lifted true successor on the distinct dyadic rays. Its rank translation is \(A\) by summing the windings and telescoping the grade changes. The rotation on ranks is transitive. The least fundamental label is exactly \(Z_0=2s\).

The coarse native-word argument in the [preceding finite certificate](FINITE_FOUR.md) applies verbatim with this cutoff: all fundamental tags are still one or two, the fundamental interval has diameter less than \(4s\), and \(\rho-\gamma\in(0,1/(2s))\). In particular \(p/s<2^{-23}\), \(p>2^{35}\), and \(\rho<1.585\). The consecutive values of
\[
                   g_r=\log_2(Z_r/(2s))-r/p
\]
on the transitive rotation differ by at most \(1/(2s)\), so their range is at most \(p/(2s)\). Since \(g_0=0\), all satisfy \(|g_r|\le p/(2s)\).

The mean of \(2^{-r/p}\) over \(r=0,\ldots,p-1\) lies between \(1/(2\ln2)\) and \(1/(2\ln2)+1/p\) by the decreasing integral comparison. Use \(1\le c\le2\), these angular errors, \(0.693<\ln2<0.694\), and
\[
 \rho-\gamma=\frac1p\sum_x\log_2(1+1/(3x)).
\]
The bounds \(t/(1+t)\le\ln(1+t)\le t\) give
\[
                    \frac{1}{6s}<\rho-\gamma<\frac{7}{20s}.             \tag{1}
\]
For example the lower estimate before division by \(s\) is \((1-1/(3s))2^{-p/(2s)}/(12(\ln2)^2)\), and the upper is \(2^{p/(2s)}(1/(2\ln2)+1/p)/(3\ln2)\). The claimed looser constants hold at the stated lower bounds on \(s,p\).

Fix a real phase cell \([a,b)\subset[0,1)\), \(w=b-a\), in which every \(B_i=\lfloor f+i\rho\rfloor\), \(0\le i\le n\), is constant as the starting fraction \(f\) varies. At least \(pw-1\) actual fundamental ranks start there. Their initial labels belong to an interval of diameter at most
\[
              2s\,2^{b+p/(2s)}\ln(2)\,(w+p/s).                         \tag{2}
\]
This follows by taking two extreme rank fractions and using \(1-e^{-t}\le t\). Every stored cell has endpoints in units of \(10^{-12}\). The replay checks the floors throughout it by rational bracketing, inclusive at both ends. It majorizes (2) with rational arithmetic, using the first nine terms of the exponential series and a geometric tail. For a height interval \([S,U]\), let \(q_*\) denote the smallest denominator in the rational enclosure of \([\gamma+1/(6U),\gamma+7/(20S)]\). Equation (1) forces \(p\ge q_*\). The logarithm bracket and the smallest-denominator continued-fraction routine are the [previously checked generic arithmetic](../coordinator/BOUNDED_MINIMUM_INTERVAL.md).

## An exact short-source count in 69 octaves

Suppose the cell fixes its windings \(b_i=B_{i+1}-B_i\) and \(K=B_n\). Each initial label has residue
\[
               Z\equiv-\sum_{i<n}2^{B_i}3^{-i-1}c_i\pmod{2^K}.         \tag{3}
\]
This is the iterated integer successor equation. On each winding-one date before the last, join it with the next date. These pairs are disjoint and the two successive bits \(c_i-1,c_{i+1}-1\) lie in \(\{00,01,11\}\), by positivity of the native valuation. The other dates are binary singletons. Denote by \(T\) the size of this product alphabet. Different initial labels with a common word and calendar would be congruent modulo \(2^K\). Their physical cell diameter is less than that modulus on every retained certificate: the certified positive circular spacing below exceeds its projection, and a circular spacing is at most the whole circle.

Select some of these independent alphabet blocks, with product cardinality \(N\). After all other letters are fixed, the selected letters contribute to (3) by a fixed translate. With \(V=2^{54}\), replace each selected *block contribution* \(d\bmod2^K\) by \(\lfloor Vd/2^K\rfloor\) and add these on the circle of \(V\) integer ticks. The fixed all-one part of (3) is included in the translate. The total quantization error is in \([0,t)\) ticks when there are \(t\) selected blocks. Thus the physical source covers an arc of length at most \(\lceil V\operatorname{diam}/2^K\rceil+t\) ticks. The replay constructs and sorts all \(N\) projected sums **with their multiplicity**. If every clockwise distance from entry \(i\) to entry \(i+C\) strictly exceeds this arc length, at most \(C\) choices fit, uniformly in the translate. Set
\[
                         C=\left\lceil(q_* w-1)N/T\right\rceil-1 .
\]
The program certifies exactly this strict circular spacing. Hence the number of initial labels in the cell is at most \(CT/N<q_* w-1\), contradicting its rank population. At octave 153, for example, the sorted list has 51,018,336 entries. The tested 33-entry distance is at least 3,892,091,040 ticks, larger than the permitted 3,228,050,623. The NumPy and plain Python sorting paths use only integers and test the same inequality.

## Four segments and a finite list of possible differences

For a longer source with \(n=4l\), split its consecutive dates into four segments of length \(l\). The segment at \(j=il\) has \(v=j+l\), \(m=K-B_j\), and ordinary local numerator
\[
                  C=\sum_{a<l}3^{l-1-a}2^{B_{j+a}-B_j}c_{j+a}.
\]
Its contribution to \(Z/2^K\) modulo one is \(R/2^m\), where \(R=[-3^{-v}C]_{2^m}\). Fix a resolution \(h\ge1\) and take the point \(Q=\lfloor 2^hR/2^m\rfloor\bmod2^h\). Let \(E\) denote the ordered four-sum energy for the full permitted product of native blocks **inside** this segment. If \(t\) complete winding-one pairs lie inside, then
\[
                              E=6^{l-2t}15^t.                           \tag{4}
\]
Indeed a signed coordinate difference for two words on each side lies in \([-2,2]\). Divisibility of their signed numerator difference \(D\) by \(3^l\) forces the terminal difference to be zero by reduction modulo three. Divide by three and repeat. Thus numerator equality requires and is implied by coordinate-sum equality. A singleton has ordered energy six; the three-letter pair has energy fifteen. Dropping an intersegment native constraint enlarges the alphabet. For each fixed integer \(D\), the number of signed quadruples with that difference is at most the zero energy (4), by Cauchy–Schwarz applied to the two shifted arrays of pair-sum counts.

A collision of two sums of two quantized points gives a signed representative \(Z'\) of the difference of their residues mod \(2^m\). It satisfies
\[
 D=2^m u-3^v Z',\quad |D|\le D_0=2\sum_{a<l}3^{l-1-a}2^{B_{j+a}-B_j},
 \qquad |Z'|\le B,
\]
where \(B=0\) for \(m\le h\), and \(B=2^{m+1-h}-1\) otherwise. The latter bound uses that a difference of two sums of two floor errors has magnitude strictly below two. Set \(L_i\) to an upper bound for the number of admissible values of \(D\). Then this segment's quantized energy is at most \(L_iE_i\).

The replay obtains its bounds in the following ways.

- If \(3^v B+D_0<2^m\), then \(u=0\). Since \(v\ge l\), the terminal ternary decoder forces \(D=0\) and \(L_i=1\).
- If \(B=0\), then \(L_i\le1+2\lfloor D_0/2^m\rfloor\).
- On the individual middle-height certificates it counts the lattice pairs by summing \(\lfloor(3^v t+D_0)/2^m\rfloor-\lfloor(3^v t-D_0-1)/2^m\rfloor\) for \(-B\le t\le B\). Euclidean floor summation evaluates the integer exactly.
- On the larger intervals one can instead use any coprime \(a,q\) approximating \(r/2^m\), \(r=3^v\bmod2^m\). Write \(e=|qr-a2^m|\). In any consecutive block of \(q\) values of \(t\), the phases \(3^vt/2^m\) differ by at most \(e/2^m\) from a translated complete \(q\)-grid. Including all integer lifts, the number meeting the allowed arc is therefore at most \(1+\lfloor q(2D_0+2e)/2^m\rfloor\). Multiply by \(\lceil(2B+1)/q\rceil\). Direct counting by \(u\) or \(t\) also provides the two elementary bounds used in the replay. All these calculations bound the count of lattice pairs and so bound the number of possible \(D\).

For any one possible sum of the four quantized points, finite Fourier inversion and Hölder give at most \(\prod_i(L_iE_i)^{1/4}\) quadruples of segment words. Concretely the fourth powers of the four Fourier transforms have normalized integrals equal to the four energies, so their product integral has this upper bound. Their Cartesian product contains every true word in the cell. If the diameter of the initial labels is \(d\), the possible residue sum meets at most
\[
                  H=1+\lfloor 2^h d/2^K\rfloor+\#\{i:m_i>h\}
\]
quantized grid points, since each inexact segment contributes less than one unit of floor error. Therefore \(H^4\prod_i L_i E_i<(q_*w-1)^4\) excludes the proposed cycle. On these 372 individual certificates \(d<2^K\), as is also verified directly in the replay; the full word specifies at most one initial label in that interval.

## The upper finite intervals

For \(2^{z_0}\le s\le2^{z_1}\), \(z_0\ge512\), the replay chooses \(l=\lceil\lceil\log_3(2^{z_1})\rceil/3\rceil+2\) and \(n=4l\). There are at most \(n+1\) mechanical winding calendars as the initial rank varies. Use \(h=\lfloor n\gamma\rfloor-z_1-1>0\), uniformly over the calendars. The entire fundamental interval has diameter \(2s\le2^{K-h}\), so at most six quantized grid points occur, and each word specifies at most one initial label there. Every segment has at least \(t=\max(0,\lfloor.415(l-1)\rfloor-1)\) complete winding-one pairs. Its true energy is at most \(E=6^{l-2t}15^t\), decreasing with the pair count. For the segment at \(il\), the integer \(m\) is in the three-element interval starting at \(\lfloor(4-i)l\gamma\rfloor\), since the difference from the rotation slope over the entire short window is less than one. Each \(D_0\le5l3^{l-1}\), using \(2^{B_{j+a}-B_j}\le 2\cdot3^a2^{a/(2s)}\), \(4n<s\), and \(2^{1/8}<5/4\). Taking the largest lattice list over those three choices, we have
\[
                      p^4\le [6(n+1)E]^4\prod_i L_i.
\]
Each of the 97 finite slab certificates makes the right side strictly less than \(2^{2z_0-32}\).

At these heights the finite convergent audit forces \(p>\sqrt{s}/256\). Indeed, if \(p<\sqrt{s}\), the upper clock error \(1/(2s)\) gives a reduced continued-fraction convergent by Legendre's criterion. Its denominator is at most \(p<2^{32768}\). The cited quotient audit bounds its next partial quotient by 32,768, giving \(p^2>2s/(32768+2)>s/65536\). If \(p\ge\sqrt{s}\) the same lower bound is immediate. The verified upper bound contradicts it on every slab.

The [small-height cell data](exact_four_parameters.txt) and replay cover all octaves 71 through 511. The coarse slabs then join from \([512,515]\) through \([63990,65536]\) in binary logarithm. The reported continued-fraction audit covers 19,238 quotients with maximum 24,477.
