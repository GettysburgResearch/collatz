# A typical prime samples the ordinary component law on products with its nearby primes

**SOURCE-QUALIFIED written theorem.** Let \(T\) be the positive shortcut map,
\(\mathcal C(n)\) the actual forward component of \(n\), and \(\mu\) the
ordinary limiting component probability law. Let \(b=\mu(\mathcal C(1))\).
There is an absolute \(\alpha>0\) from the cited macroscopic discrepancy
theorem. Fix \(0<\gamma<\alpha\), set \(L=\log P,\ \Delta=L^{-\gamma}\),
and use the following ordinary sampling law:

* choose a prime \(p\) uniformly in \((P,2P]\);
* given \(p\), choose a prime \(q\) uniformly in \((p,p e^\Delta]\).

Under ordinary RH, with no Dirichlet-GRH use, as \(P\to\infty\),

\[
 \mathbb E_p\ d_{\rm TV}\big(\mathcal L(\mathcal C(pq)\mid p),\mu\big)
       \longrightarrow0.                                               \tag{1}
\]

The same statement holds on conditioning on the *larger* prime if the
joint law is instead uniform on all ordered pairs \(P<p\le2P,\ p<q\le
p e^\Delta\); in that law both endpoint versions hold. The theorem
for a prime \(p\) paired with a **uniform integer** \(q\) in that
window holds without RH, conditional on the same written Collatz inputs.
Thus the smaller prime can be observed at its exact value. This is
stronger than fixing a single smaller prime before sending the other
factor to infinity. Both factors are of order \(P\), and their relative
gap tends to zero.

Under ordinary RH, for the prime-pair laws just specified the three
component labels \(\mathcal C(p),\mathcal C(q),\mathcal C(pq)\)
are asymptotically **pairwise** independent in total variation, with
common marginal \(\mu\). In particular, with
\(A(n)=\mathbf1_{\{T^j n=1\text{ for some }j\}}\),

\[
 \Pr\{A(p)=A(q)\ne A(pq)\}\ \longrightarrow\ b(1-b).                 \tag{2}
\]

Both factors therefore have a component disjoint from their product
on the event in (2). If both factors miss 1 they need not have the
same component as one another. On these relative shrinking windows,
a contrary vanishing frequency in (2) would establish universal
convergence using the fixed-unit predecessor positivity theorem.
The two possible orientations of the mismatch have not been
separately determined.

## Ordinary and prime inputs

For every 1-bounded true component mark \(f\) we use

\[
 \sup_{I\subset[1,Y]}\left|\sum_{n\in I}[f(n)-c_Y]\right|
       \ll Y(\log Y)^{-\alpha},\qquad
 c_Y=\lfloor Y\rfloor^{-1}\sum_{n\le Y}f(n).                           \tag{3}
\]

Intervals are real intervals with integer sums. The bound for binary
marks suffices, and real or complex marks follow by integration of
level indicators. We use also the existence of the ordinary component
law on its countable component space. For each fixed mark, \(c_Y\)
tends to its \(\mu\)-mean. Equation (3) deliberately centers at its
finite mean: its rate need not be a rate to the limit.
[PR200, discrepancy (2), pin 39918be724038ac550d77c7fc95d17e05251dfc6](https://github.com/GettysburgResearch/collatz/blob/39918be724038ac550d77c7fc95d17e05251dfc6/research/regularity-rigidity-20261124/continuation/MACROSCOPIC_RIGIDITY.md) · [PR224, component law and PR215 sources, pin 897d387afab16df2479220f5c77ec4cd2d6c1cd8](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ERASING_PRIME_FACTORS.md)

On complete binary classes modulo \(R=2^t\), the fraction failing
to give a counted merger of \(n,n-j\) by \(t\) is
\(O(\sqrt{(1+\log(2+j))/t})\). We use its full-cylinder statement
for all positive lifts. It preserves both the state and the odd count.
[PR146, pin 0410811710af2f7da71522ec67233528048adb9a](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

The RH input used below is precisely the smoothed prime explicit
formula, equation (5) of the PR224 near-equal paper, applied only to
a **fixed broad** smooth compactly supported weight \(c\). On
\(|u|\le P^4\) it gives

\[
 \sum_q {\log q\over q}c(\log(q/P))e^{-iu\log(q/P)}
        =\widehat c(u)+O(P^{-1/2} L^2).                              \tag{4}
\]

Here and below \(q\) in a prime sum is prime. The pole term is the
ordinary Lebesgue density in log coordinates. We also use Brun–Titchmarsh,
the prime number theorem, and the prime number theorem on intervals
of length \(P/(\log P)^{O(1)}\), the last already following from the
classical zero-free-region remainder. The MIT record reports outside
independent verification of ordinary RH at ShortGRH commit
72fead102f663d5c7a407964a13dc0cf9d977207. That package has not been
rebuilt locally in this work. The analytic statements here are written.
[PR224, (5) and its derivation](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/NEAR_EQUAL_PRIME_PREDECESSORS.md) · [MIT verification record](https://math.mit.edu/~drew/shortgrh/) · [Montgomery–Vaughan large sieve and Brun–Titchmarsh](https://doi.org/10.1112/S0025579300004708)

## Windows, arbitrary weights, and sparse translation costs

For \(|v_p|\le1\) it suffices to show

\[
 \sum_{P<p\le2P}{\log p\over p}v_p
 \sum_{p<q\le p e^\Delta}{\log q\over q}
       [f(pq)-c_{8P^2}]=o(\Delta),                                   \tag{5}
\]

with uniform error in the weights. For the integer variant replace
\((\log q)/q\) by \(1/q\) and sum over all ordinary \(q\). The
duality allows the signs to depend on the *complete* exact-prime
conditional means.

Fix \(0<\epsilon<1/10\). Set \(X=P^2\), and partition the smaller
prime log octave into cells of width \(\epsilon\Delta\), truncating
the last one. For a cell with left endpoint \(\log(P_i/P)\), replace
the actual product interval \((p^2,p^2e^\Delta]\) by the fixed
\(I_i=(P_i^2,P_i^2e^\Delta]\). The symmetric difference for each
\(p\) lies in two \(q\)-windows of length \(O(\epsilon\Delta P+1)\)
around a point of scale \(P\). The prime count upper bound there
is \(O(\epsilon\Delta P/L)\) by Brun–Titchmarsh at modulus one
(for fixed \(\epsilon\) and large \(P\)); integer counts are immediate.
The total change in (5) is \(O(\epsilon\Delta)\).

Let \(t=\lfloor\tfrac12\log_2 P\rfloor,\ R=2^t\), and
\(H=\lceil L^{30+10\gamma}\rceil\). All product windows stay within
\([X/2,6X]\). In every class \(n\bmod R\), the combined number of
eligible ordered prime pairs with \(n=pq\) in their cell's window,
or its extension by \(O(H)\), is
\[
                  \ll {\Delta X\over R L^2}.                          \tag{6}
\]
Indeed for each \(p\) the possible \(q\)'s lie in one interval of
length \(O(\Delta P)\) in one residue mod \(R\), with zero prime
count in inadmissible even classes. The short-interval Brun–Titchmarsh
bound applies since \(\Delta P/R\gg P^{1/3}\). Sum over the
\(O(P/L)\) possible \(p\). For integer \(q\) the same bound holds
with a single \(L\) instead of \(L^2\).

Replace the mark at each interior product \(n\) by its average at
\(n-j\) over shifts bounded by \(O(H)\), either a discrete uniform
one-sided box, or the uniform log box of width \(h=H/X\). In the
latter case a fixed integer offset receives weight \(O(1/H)\)
since \(n\asymp X\). The weights in (5) are \(O(L^2/X)\) per pair;
in the integer case they are \(O(L/X)\). Equation (6), summed over
the failing full binary classes separately for each shift, bounds
the change by

\[
       O\left(\Delta\sqrt{\log(3H)/L}\right)=o(\Delta).               \tag{7}
\]

One may include the sharp \(I_i\) indicator in the shifted test.
There are \(O_\epsilon(1/\Delta)\) cells with \(O(H+1)\) possible
integer products on each boundary strip. Each such product has
at most a bounded number of eligible prime divisors \(p\asymp P\)
since it is \(O(P^2)\). Its charge summed over cells is
\(O_\epsilon((H+1)L^2/(X\Delta))=o(\Delta)\).

## A free prime in the larger factor

Use natural log coordinates based at \(P\) for both factors, and at
\(X\) for the product. Put
\[
 W_i(u)=\mathbf1_{I_i}(Xe^u)[f(\lfloor Xe^u\rfloor)-c_{8X}].
\]
Choose in (4) a fixed nonnegative \(c\) equal to one on
\([-1,2]\), broad enough for all pairs and their boundary strips.
Let \(B_i\) be the log-coordinate atomic measure of the weighted
primes in cell \(i\), atoms of weight \(v_p(\log p)/p\).
The smoothed contribution of this cell is a pairing of \(W_i\)
with the convolution of \(B_i\), the prime measure in (4), and
the one-sided box. The sign of the box can be chosen to shift the
mark downward as in (7).

For its Fourier multiplier \(K_h\), the ordinary Dirichlet-polynomial
mean value bound and dyadic summation give
\[
 \|\widehat B_i K_h\|_2^2\ll L(1+P/H).
\]
Indeed \(\int_{-U}^U|\widehat B_i|^2\ll (U+P)L/P\), also with
arbitrary factor weights, and \(|K_h(u)|\le\min(1,2/(h|u|))\).
On \(|u|\le P^4\) apply (4), Plancherel and \(\|W_i\|_2=O(1)\).
On the complement the two prime transforms are bounded absolutely
and \(\|K_h\mathbf1_{|u|>P^4}\|_2\ll1/H\). Thus replacing the
larger prime measure by \(c(u)\,du\) costs at most

\[
         O(L^3(P^{-1/2}+H^{-1/2})+H^{-1})
\]
per cell. After summing \(O_\epsilon(1/\Delta)\) cells this is
\(o_\epsilon(\Delta)\). The replacement is made on the *unweighted*
prime side only.

In the continuum term, for each fixed smaller prime and each box
translation, the larger-factor bump is identically one throughout
the support of the product test. Consequently the integral is just
\(\int_{I_i}[f(\lfloor y\rfloor)-c_{8X}]\,dy/y\), independent of
that prime and of the translation. By (3) and partial summation it
is \(O(L^{-\alpha})\), uniformly in the cell. The weights of all the
smaller primes have total absolute mass \(O(1)\), so the *total*
continuum error is \(O(L^{-\alpha})=o(\Delta)\).
Take the limit in \(P\) and then let \(\epsilon\downarrow0\) to
obtain (5).

## A free integer in the larger factor, without RH

For this version one can replace the harmonic product factor \(1/(pq)\)
by \(1/P_i^2\) within \(I_i\) at a relative cost \(O(\Delta)\).
More explicitly the total absolute pair weight is \(O(\Delta)\)
by elementary counting; multiplying its relative \(O(\Delta)\)
error gives \(O(\Delta^2)\). For the remaining sum let
\[
 D_i(n)=\sum_{p\text{ in cell }i}v_p(\log p)\mathbf1_{p\mid n},
 \qquad m_i=\sum_{p\text{ in cell }i}v_p(\log p)/p .
\]
After (7) the inner arithmetic weight can be replaced by its
length-\(H\) integer average \(D_{i,H}\), with either box direction.
Expanding divisibility into additive characters gives distinct
nonzero reduced fractions \(a/p\) separated by \(\gg 1/P^2\).
The additive large sieve on \([X/2,6X]\) therefore gives
\[
 {1\over X}\sum_{n\in[X/2,6X]}|D_{i,H}(n)-m_i|^2
       \ll {1\over H}\sum_{p\text{ in cell }i}{(\log p)^2\over p}.
\]
For each \(p>H\), orthogonality evaluates the sum of squared
length-\(H\) normalized box multipliers over all \(a\bmod p\) as
\(p/H\); omitting zero only reduces it. This proves the displayed
bound uniformly in the smaller-factor weights. Summing over cells,
\(\sum_i |I_i|/X\ll_\epsilon1\) and
\(\sum_{p\sim P}(\log p)^2/p\ll L\). Cauchy–Schwarz bounds the
total normalized absolute error on the individual \(I_i\) by
\(O_\epsilon(\sqrt{L/H})=o(\Delta)\). The terms \(m_i\) satisfy
\(\sum_i|m_i|\ll1\); (3) on every \(I_i\), with the factor
\(1/P_i^2\), again gives total \(O(L^{-\alpha})\).
This proves the integer analog of (5).

## Recovering exact-factor conditionals and the three pair laws

For any fixed indicator mark, choose each phase in (5) to make the
corresponding conditional discrepancy nonnegative. The prime number
theorem with the classical zero-free-region remainder gives
\(\sum_{p<q\le p e^\Delta}(\log q)/q=(1+o(1))\Delta\)
uniformly over the octave. Integer harmonic sums give the same
estimate directly. Within one such interval the weights on the
larger factor have ratio \(1+O(\Delta)\). On the smaller-factor octave
the weights \((\log p)/p\) are comparable with \(1/\#\{P<p\le2P\}\)
by absolute constants. These observations turn (5) into the
mean absolute conditional discrepancy relative to \(c_{8X}\)
tending to zero. For a fixed mark the latter centering tends to its
ordinary mean. Choose a finite collection of components of mass
\(>1-\eta\). Sum their finitely many singleton estimates and bound the
mean missing mass by the reference missing mass plus their errors.
Let \(\eta\downarrow0\) to obtain (1) on the full countable space.

The number of larger primes per eligible smaller prime is uniformly
\((1+o(1))p\Delta/\log p\). Consequently the uniform-pair law tilts
the smaller-prime marginal by a bounded factor. Conditional on the
larger prime \(q\) the smaller prime under this law is uniform in
\([q e^{-\Delta},q)\cap(P,2P]\), with endpoint convention for exact
equality at the lower end. The contribution of the two truncated
end strips is \(O(\Delta)\) of the whole pair population, by applying
Brun–Titchmarsh to the two individual factor ranges. In the interior
repeat (5) with the anchor \(q\), the other factor lying *below*
it, and fixed cells \((P_i^2 e^{-\Delta},P_i^2]\). Every previous
bound is unaffected by reversing this interval. This gives (1) with
the larger prime exposed. Under the original uniform-smaller-prime
law, the conditional weight per eligible smaller prime is proportional
to the reciprocal of its number of larger primes. This reciprocal
varies by \(1+o(1)\) in any one interior larger-prime window, and the
boundary contribution is still \(O(\Delta)\). Thus the larger-factor
conditional assertion holds there as well.

It remains to compare the labels of the two factors themselves.
For a fixed component mark \(f\) and any interval \(J\) of length
\(\asymp\Delta P\) inside \([P/2,3P]\), uniformly in \(J\),
\[
  \sum_{q\in J}(\log q)/q\,[f(q)-c_{4P}]=o(\Delta).
\]
Here is a direct proof of the required shrinking-window uniformity.
Repeat (7) with scale \(P\) and the single prime measure. Bounding
the prime count per residue on the entire octave by \(O(P/(RL))\)
gives error \(O(\sqrt{\log(3H)/L})=o(\Delta)\) since we may take
\(\alpha\le1/4\). The two boundary strips cost \(O(HL/P)\).
The box now has width \(H/P\); (4), Plancherel, and the box decay
give \(L^2\)-error \(O(L^2/\sqrt H+1/H)\) for the single-prime
smoothed density against its continuum version (split at \(|u|=P^2\)).
The continuum integral is \(O(L^{-\alpha})\) by (3), uniformly in
the endpoints. Convert the weights on \(J\) to the uniform law as
before. For the marginal on the whole smaller-prime octave the same
argument with its octave indicator gives convergence to \(\mu\);
for the uniform-pair law its smooth tilt \(p/\log p\) is accommodated
by partial summation or partition into fixed fine octaves.
The uniform conditional statement for the larger prime given the
smaller prime proves the two-factor marginal is \(\mu\otimes\mu+o(1)\)
in total variation by the same finite truncation. Combining this
with each of the two versions of (1) proves all three pair laws.

Write \(x=A(p),\ y=A(q),\ z=A(pq)\). The pointwise binary identity
\[
     \mathbf1_{x=y\ne z}=xy+z-xz-yz
\]
gives (2). In particular, if \(D\) is a fixed ordinary component
of positive mass \(d\), products in \(D\) whose smaller prime reaches
1 have limiting proportion \(bd\). Either factor separately can be
required to reach 1 by the same reasoning. Three-way independence
would determine the two orientations of (2), but it is not needed for
their sum. For example the uniform law on \(000,011,101,110\) has
fair pairwise independent bits and zero mass at \(001\); its bitwise
complement interchanges the orientations. No implication from two
convergent primes to their product follows from the pair laws alone.

## A decidable version on the same near-equal pairs

Let \(F(n)\) indicate a hit of 1 by \(5(\lfloor\log_2 n\rfloor+1)\)
shortcut steps. The clock law cited by Paper 233 gives, for each
\(c>\kappa=2\log 2/\log(4/3)\), only \(o(Y)\) ordinarily convergent
starts in \([Y/2,6Y]\) whose first arrival takes more than
\(c\log_2Y\) steps. Fix \(\kappa<c<5\). Finite changes in the octaves
and fixed additive changes in the deadline are absorbed by choosing
a slightly smaller intermediate coefficient. This uses the written
clock law in addition to (3). [Paper 233, §4 and its reference 11](https://rstation.ai/problems/collatz/papers/233)

For the sample of either individual factor, the probability of
\(A=1,F=0\) vanishes. Indeed synchronous fusion of \(n\) with a
translated \(m\asymp P\) by time \(t\) preserves the first arrival
time: neither can reach 1 before \(t\), since \(T^i n\ge n2^{-i}\)
and \(2^t\le\sqrt P\). If the original start is convergent and slow,
the translated one belongs to the ordinary exceptional set above.
The single-prime smoothed density has bounded \(L^2\) norm on the
octave by (4) and the box estimate. Cauchy–Schwarz against an
exceptional set of \(o(P)\) integers gives \(o(1)\). Under either
pair law each factor marginal is bounded by a constant times the
uniform prime measure on \([P,3P]\).

For the product use the cells and estimates (6)–(7), now with all
prime weights positive. The boundary and failed-fusion terms are
\(O(\epsilon\Delta)+o_\epsilon(\Delta)\). Each remaining slow
convergent product transfers to a translated member of a single
ordinary exceptional set \(E\subset[X/2,6X]\), of size \(o(X)\).
This set does not depend on the cell. Replace the free prime with its
continuum by (4) as above at total cost \(o_\epsilon(\Delta)\). The
mass of the anchor primes in each cell is \(O(\epsilon\Delta)\);
the \(I_i\) overlap at most \(O(1/\epsilon)\) times. Hence the total
continuum contribution is \(O(\Delta)(|E|+O(1))/X=o(\Delta)\),
without needing a decay rate for the clock tail. The last truncated
cell is bounded by a full cell. Send \(P\) to infinity and then
\(\epsilon\) to zero, and use bounded changes of measure to pass to
the stated pair laws. A union bound now replaces \(A\) by \(F\) in (2).

The positivity input is that every fixed odd target coprime to three
has a positive natural density of predecessors. Any positive orbit
missing 1 passes through such a target: strip its initial powers of
two and, if its first odd state is a multiple of three, take its next
odd state. Target 1 gives \(b>0\); a counterexample gives a disjoint
component of positive mass, hence \(b<1\). Thus ordinary RH and the
cited written Collatz inputs give the exact equivalence
\[
 \text{every positive orbit reaches }1
 \quad\Longleftrightarrow\quad
 \liminf_{P\to\infty}\Pr\{F(p)=F(q)\ne F(pq)\}=0 .
\]
Another sufficient family consists of the near-equal prime products
whose smaller prime already passes its five-steps-per-digit test:
convergence of every such product would preclude a bad component
of mass \(d>0\) by the preceding \(bd\) calculation and the finite
clock replacement. No arithmetic or dynamical upper bound making
the displayed mismatch frequency vanish has been obtained here.
One may replace \(\Delta=(\log P)^{-\gamma}\) by
\((\log p)^{-\gamma}\) throughout the sample: the relative change
in window width is \(O(1/L)\) uniformly on the octave;
Brun–Titchmarsh bounds its symmetric difference by a relative
\(O(1/L)\) of the full count.

The new restriction is inspection of either exact factor together
with its individual certified fate. Earlier near-equal semiprime
sampling allows much smaller relative widths when no factor is
inspected; the new proof does not establish (1) at those widths.
The analytical, transfer and dynamical consequences here are written.
Only the finite binary arithmetic is checked in the companion Lean file.
