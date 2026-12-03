# A power bound for the tail of actual minima at prime squares

**Stronger input located after the first checkpoint.** The bound below remains valid using PR225's three-arm estimate. The same PR's later complete-future odd-class local law improves the square minimum transfer to \(O(d\sqrt{\log(e/d)})\) and the limiting moment range to every \(s<c\). See [the stronger proof and source comparison](SHARPENED_MINIMUM_TRANSFER.md).

**PROPOSED, SOURCE-QUALIFIED.** Write \(T(2n)=n,\ T(2n+1)=3n+2\).
For a fixed binary function \(f\) invariant on shortcut edges above a fixed
height, put \(d=\limsup_{X\to\infty}X^{-1}\sum_{X\le n<2X} f(n)\).
For \(n\) uniform on the odd integers or on the primes in \((P,2P]\),
\[
 \limsup_{P\to\infty}\Pr(f(n^2)=1)
 \ \ll\ d^{2/3}\log(e/d),\qquad 0<d\le 1/4.
\]
For \(d=0\) the limiting mass is zero. The implied constant is absolute,
with the large-scale onset allowed to depend on the chosen mark. Consequently,
if the ordinary minimum satisfies the reported Nashida bound with constants
\(K,c>0\), each subsequential law of the actual prime-square minimum has
a finite moment of every order \(s<2c/3\), with a uniform bound across
these limiting laws. This bounds the part of a bad prime-square population
whose square has a high all-time minimum. It allows a nonstandard basin with
small positive mass at a fixed minimum.

## Proof

Use the fixed terminal exponent \(\beta=1/2\) and put
\(L=\log P,\ \nu=\log 2-\tfrac12\log 3,\ s_*=\lfloor(2-\beta)L/\nu\rfloor\).
For each fixed \(B\ge1\),
\[
 \limsup_P\Pr\left(\max_{j\le s_*}|Q_j(n^2)-j/2|>C B\sqrt L\right)
 \le C e^{-c_1 B^2}.                                                   \tag{1}
\]
Here \(Q\) counts odd departures. The dependence on the tail tolerance is
necessary to obtain a power of \(d\).
The [PR225 square argument](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_b/SQUARE_GRADE_AND_MINIMUM.md)
at its first cut \(h_0=\lfloor L/4\rfloor\) majorizes the distribution of
square residues by an absolute multiple of uniform measure. Maximal
Hoeffding gives (1) on this first block. Except on \(o(1)\) of sources the
additive intercepts through the last cut are at most \(L^{D_0}\), and the
paths stay above \(P^{\beta-o(1)}\), by the physical square first-passage
theorem quoted there.

Use the same fixed number of blocks in its section 3, of comparable lengths
\(h\asymp L\) below its discrepancy bound. In a block where the
initial grade is within \(S B\sqrt L\) of half its clock, partition this
integer band into groups of width \(\lceil\sqrt h\rceil\). There are
\(O_S(1+B)\) groups. For each lower-grade endpoint the projected integer
\(v=\lfloor\alpha n^2\rfloor\) has bounded-density domination modulo \(2^h\)
on arbitrary sets, up to \(o(1)\) for this fixed \(B\), by section 2 of
the same proof including its prime sieve. The actual arm of the group belongs
to \(3^e v+a,\ 0\le e\le\lceil\sqrt h\rceil,\ 0\le a\le 3^e+L^{D_0}+1\).
This rectangle fits the fixed-amplitude hypothesis of
[PR225's sub-Gaussian scan](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBGAUSSIAN_GRADE_SCAN.md).
The group's probability of a block fluctuation exceeding \(C B\sqrt h\)
is \(O(e^{-c_2 B^2})+o(1)\). Union over the groups costs
\(O_S((1+B)e^{-c_2 B^2})+o(1)\). This uses an unconditional event on each
projected residue. The outgoing band coefficient \(S\) increases by an
absolute constant. There are a fixed number of blocks independent of \(B\).
Enlarging constants and absorbing the polynomial factor proves (1).
The dyadic sub-Gaussian scan itself is prior work.

At the last cut choose the lowest grade in (1) as the anchor, as in the
cited PR225 sections 3–5. The anchor \(v=\lfloor\alpha n^2\rfloor\)
runs on at most three ordinary octaves of height \(Y=P^{\beta+o(1)}\),
with each integer carrying probability at most \(C/Y\), by monotonicity
and ordinary Brun–Titchmarsh for primes. The actual continued state is one
member of the rectangle \(3^e v+a,\ e\le A\sqrt{\log Y},\ a\le
\exp(A\sqrt{\log Y})\) with \(A=C(1+B)\). Every preceding physical
state is above the fixed exceptional height outside \(o(1)\), so the original
mark persists to that state.

The [PR225 rectangle estimate](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/DIFFUSIVE_TOWERS_AND_ALL_INTERCEPTS.md)
has bound \(d+C(1+A)d^{2/3}\sqrt{\log(e/d)}\), with absolute \(C\).
To check amplitude dependence, in its packing argument the logarithm of
the initial weight is \(O((1+A)\sqrt{\log Y})\). Its contraction factor
is absolute. Take burn \(m=\lceil C_0(1+A)\sqrt{\log Y}\rceil\); the
recursion gives \(\mathbb E W_m\ll 1+A\sqrt{\log Y}+m\). Both the sum
of consecutive grade gaps and the expected sum of residual capacities are
\(O((1+A)\sqrt{\log Y})\). Its subsequent scalar nonfusion bound and
three-arm progression bound have absolute constants. At any fixed
\(\eta>0\), the first burn's contribution to the normalized logarithm of
the progression modulus tends to zero for each fixed \(A\). Thus its
pre-optimization estimate is
\(d+C(1+A)[d/\sqrt\eta+\eta\log^{3/2}(1/\eta)]\), with onset depending
on \(A,\eta,f\). The published choice \(\eta\asymp
d^{2/3}/\log(e/d)\) proves the asserted amplitude dependence.

Combining the estimates gives
\[
 Ce^{-c_1 B^2}+C(1+B)d^{2/3}\sqrt{\log(e/d)} + C d .
\]
Take \(B=C_3\sqrt{\log(e/d)}\) for \(d>0\), and send \(B\) to infinity
after the large-\(P\) limit for \(d=0\). All sieve, grid and finite-family
errors have vanished with parameters fixed.

For the application take \(f(x)=1_{\min_{t\ge0}T^t x>M}\).
The [source-qualified fixed-barrier estimate](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/coordinator/EXTERNAL_MINIMUM_VALUE_MOMENT.md)
gives \(d\le 2K M^{-c}\). For all large \(M\), the square upper tail in
the indicated order of limits is \(O_{K,c}(M^{-2c/3}\log(2M))\).
Natural-number tails at each fixed integer cutoff pass to any weak limiting
probability law. Dyadic summation on that law yields the asserted moment
bounds. Uniform integrability of untruncated finite-octave moments would
require additional moving-cutoff estimates.

## Remaining obstacle

This quantifies the height tail where PR225 obtained tightness. For the
finite prime-square test one must also account for the observation deadlines
and the possibility of a high prime minimum paired with a small square
minimum. The square tail bound leaves the mass at each fixed nonstandard
minimum unresolved.
