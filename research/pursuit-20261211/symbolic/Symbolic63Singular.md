# Decoding integer sections of the real and ternary law

**Proposed written theorems.** Let \((R,Z)\) be the joint real and
ternary series of [Profile](Symbolic63Profile.md). At a specified
positive real x use the canonical conditional law at \(R=x\) in
§1 below, and denote its ternary sample by \(Z_x\). Write
\[
                  W_x=x-Z_x,\qquad \nu_x={\cal L}(W_x)
\]
when x is a positive integer. For a scalar b, write \(b_*\) for
pushforward by multiplication by b. All entropies use natural logs.

1. For **each** positive odd integer x the law \(\nu_x\) is
   singular with respect to Haar measure on \(\mathbb Z_3\).
   More precisely,
   \[
     H(W_x\bmod3^r)=r\log3-\tfrac12\log r+O_x(1).                \tag{1}
   \]
   The same singularity, for \(Z_x\), holds at **every positive
   rational** x.
2. The laws \((2^a)_*\nu_x\), as the positive odd integer x and
   integer a vary, are **pairwise mutually singular**. In fact one
   can recover x, a and the entire sequence of reverse bits almost
   surely from \(2^a W_x\) alone. The proof needs a summable bound
   on crossings between two possible clocks. A positive-density
   or fixed-time bound for such crossings would not suffice.
3. Write \(U(x)=\operatorname{oddpart}(3x+1)\) and
   \(E_d(x)=\sum_{j<d} v_2(3U^j(x)+1)\). For odd positive x,y,
   \(d\ge0\) and \(a\in\mathbb Z\), the two probabilities
   \[
                       (3^d2^a)_*\nu_x,\qquad \nu_y
   \]
   are mutually singular unless
   \[
                    U^d(x)=y,\qquad a=-E_d(x).                    \tag{2}
   \]
   In that case the second probability has an absolutely continuous
   part relative to the first of exactly the form
   \[
                  \frac{f(x)}{3^d f(y)} (3^d2^a)_*\nu_x .         \tag{3}
   \]

This extends the question of
[exact decoding of the full stationary law](../pointwise/Pointwise63Join.md)
to particular, individually null sections. The quantitative inputs
are the [real density theorem](../arithmetic/DENSITY.md), the
[conditional mesh estimate](Symbolic63Conditioning.md), and the
[finite quotient decoder](../arithmetic/DECODER.md), including the
counted translation input in that note. This identifies the
orbit relation in (2) but leaves open universal convergence.

## 1. The section and its rational paths

For a current positive real value u choose a bit e and move to
\(v=(2u-e)/3^e\) with probability
\[
                       3^{-e} f(v)/f(u).                          \tag{4}
\]
Here f is the everywhere specified version in
[Density](../arithmetic/DENSITY.md), positive on the positive
axis and zero elsewhere. The two probabilities sum to one by its
pointwise equation. Starting at x, the successive bits
\(e_1,e_2,\dots\) are read outermost first. In the ternary coordinate
use the affine series with these bits. For any u the probability
of l consecutive zero bits is \(f(2^l u)/f(u)\to0\).
Thus there are infinitely many ones almost surely and the
ternary series converges. This defines \(Z_x\). Integrating the
initial x against f gives the original law, by a change of
variable for each finite prefix in (4). In particular the
construction fixes a version even on null sections.

Equivalently, take positive gaps g to the successive ones.
The real update is
\[
     u\longmapsto v=(2^g u-1)/3,\qquad
                      \Pr(g\mid u)=f(v)/(3f(u)).
\]
Let \(S_r\) be the total of the first r gaps. A prefix of r gaps
and total s takes the initial x to
\[
         v=(2^s x-B)/3^r,\qquad
                  B=\sum_{j=1}^r 3^{j-1}2^{s-S_j},                \tag{5}
\]
with probability \(3^{-r}f(v)/f(x)\). For this formula it suffices
to test positivity of v, since all earlier real values are
obtained from it by positive forward maps. The ternary value
satisfies \(Z_x=(B+3^r Z_v)/2^s\) with the remaining law at v.

Take initially \(x=c/E\) for positive **odd** c,E. At the instant
of the r-th one put \(D=E3^r\). Then \(v=p/D\) with p positive
odd and
\[
            c-E Z_x=2^{-S_r}(p-D Z_v).                            \tag{6}
\]
The prefix is uniquely determined by p whenever it occurs.
Indeed in the forward direction one strips powers of two
from \(p+D/3\), lowers the denominator by a factor three and
repeats. Every stage ends at an odd numerator. See the
[mesh word formula](Symbolic63Meshes.lean). We allow all
factors of three in D to remain assigned even after cancellations.

At this level let \(A_r(p)\) be the total number of shortcut
steps (halvings), and \(Y_r(p)\) the final odd numerator, obtained
by stripping the initial powers of two from p and then using r
odd steps. This defines them on **all** positive p. In the
notation of [Meshes](Symbolic63Meshes.md) the terminal integer
was called \(A_r\) for \(E=1\). Here the letter A denotes the
elapsed time. In particular
\[
          A_r(2p)=A_r(p)+1,\qquad Y_r(2p)=Y_r(p).
\]
At the r-th reverse one, \(A_r(p)=S_r,\ Y_r(p)=c\).

## 2. Two finite estimates and the entropy

For the remainder of this section the odd E can be any fixed
positive odd integer. All constants may depend on E.

### Counted translations

From [Decoder, (4)](../arithmetic/DECODER.md), for integers h
and positive p with \(p+hD>0\), the forward paths from
\(p/D,p/D+h\) agree after L raw steps in both state and count
except on a fraction
\[
                       O\left(\sqrt{\frac{1+\log(2+|h|)}L}\right) \tag{7}
\]
of classes \(p\bmod 2^L\). We take \(1\le L<r\).
Indeed the binary class of the first start is
\(p D^{-1}\bmod 2^L\), a permutation. Agreement on an ordinary
integer pair with this class and the same h implies agreement on
the entire class by equality of the slopes in the two affine words.
In particular a successful comparison preserves \(A_r,Y_r\)
and the **last** \(r-L\) raw bits of the paths to \(Y_r\).
There are at least that many steps remaining.
On any interval of length D an extra fraction at most \(2^L/D\)
is sufficient for the incomplete binary period. Unless otherwise
specified we use \(L=\lfloor r/4\rfloor\), with r large.

### A compressed range

On \([1,D]\cap\mathbb Z\) the set of pairs
\[
                   (Y_r(p),\ 2^{-A_r(p)}p\bmod3^r)                \tag{8}
\]
has cardinality \(O(D/\sqrt r)\). Indeed choose, for each pair,
a representative p with minimal elapsed time. It must be odd.
If p and \(p+D\) passed the test (7), the representative
\((p+D)/2\) would give the same pair with one fewer halving,
a contradiction. Thus the failure count proves the bound.
[Lean](Symbolic63Singular.lean) checks this descent.

Under (4) starting at \(x=c/E\), the probability of p at the
r-th reverse one is bounded by
\[
        \frac{f(p/D)}{3^r f(x)}
                  \ll_x D^{-1}(1+p/D)^{-2}.                       \tag{9}
\]
Consequently the pair from the actual path belongs to the
compressed set above except with probability
\(O_x(\log(r+2)/\sqrt r)\).
For \(p\in(jD,(j+1)D]\) reduce by j successive D-shifts.
The proportion failing is \(O(\min(1,j/\sqrt r))\) by (7).
Sum with the weights \((1+j)^{-2}\).
Thus the second entry of (8), which by (6) equals
\((c-E Z_x)\bmod3^r\), has entropy at most
\[
                  r\log3-\tfrac12\log r+O_x(1).
\]
Indeed on the exceptional set use the full \(3^r\) entries and
pay at most \(\log2\) to specify the set. The extra cost from
the exceptional probability times \(\log r\) stays bounded.
Also, along \(r=2^j\) both exceptional probabilities and Haar
masses of the compressed residue sets are summable. This gives
singularity.

### Elapsed time and the matching lower bound

We use the reference probability \(\pi_{E,r}\) on positive odd p
with mass \(2 f(p/D)/D\). It is normalized by
[Diagonal, (4)](../arithmetic/DIAGONAL.md) and pushes forward
after k odd steps exactly to \(\pi_{E,r-k}\) by the same preimage
formula as [Meshes, (13)](Symbolic63Meshes.md). We claim
\[
                     \mathbb E_{\pi_{E,r}} |A_r-2r|\ll_E\sqrt r.   \tag{10}
\]

To see this take \(k=\lfloor r/2\rfloor\), let T be the actual
time of the first k odd steps including halvings to the next odd
state, and compare to a sum of k independent geometric gaps
with masses \(2^{-g}\). Up to \(l=\lfloor 6r/5\rfloor\) raw
positions the parity bits of the rational path are a permutation
of the source classes modulo \(2^l\). One can keep the rational
shortcut rule beyond the assigned steps for this comparison.
Each class has probability \(O_E(2^{-l})\) by (9)'s inverse-square
bound for the reference law and \(2^l\le D\). The fair binary
experiment conditioned on an initial one gives independent
geometric gaps to the next ones. The event \(T\ge l\) has
exponentially small probability by the binomial tail. On the
remaining event the second moment of \(T-2k\) is \(O_E(r)\)
by this bounded comparison. On the exceptional event the
crude bound \(T\ll_E r^2+r\log(1+p/D)\) suffices by Cauchy.
Indeed every numerator before dividing out a power of two is
at most \(p+D\) by summing the successive added denominators,
and the reference measure has bounded logarithmic moments.
Thus the mean absolute centered time of this block is
\(O_E(\sqrt r)\). Iterate on the exact remaining reference
measure, summing a geometric series and handling the final bounded
number of steps by the same crude estimate. This proves (10).

By (9) the law at fixed x is bounded by a constant times the
reference measure, so (10) applies there too. The entropy of the
elapsed time is at most \(\tfrac12\log r+O_x(1)\), by comparison
to a probability proportional to
\(\exp(-|s-2r|/\sqrt r)\) on the integers. The entropy of
\(\lfloor p/D\rfloor\) is bounded by (9), and that of p itself
is at least \(\log D-O_x(1)\). Knowing the normalized residue
in (8), the elapsed time and the integer part leaves at most
\(E+1\) possibilities for p. This gives the matching lower bound
on the entropy of \((c-E Z_x)\bmod3^r\).
Multiplication by E costs at most \(v_3(E)\log3\) in entropy.
In particular we have (1), and singularity for the section at
any odd-over-odd rational.

If x is a positive rational with a remaining factor of two in
its numerator or denominator, take enough reverse gaps in (5)
to make \(2^s x\) an even integer over an odd denominator.
Then v is an odd-over-odd rational since B is odd. The law of
\(Z_x\) is a countable mixture of affine images of these singular
laws, hence singular as well.

## 3. A clock limit stable under fixed conditioning

Hereafter \(E=1\). Under (4) at every fixed odd positive integer
x we have
\[
              \frac{S_r-2r}{\sqrt{2r}}\Rightarrow N(0,1).          \tag{11}
\]
The conclusion is unchanged after conditioning on any fixed event
of positive probability in the reverse path. More generally it is
unchanged by weighting the original path law by any fixed
nonnegative integrable random variable of mean one.

Start by sampling x with probability \(2f(x)\) on odd x.
The numerator at the r-th reverse one has law
\(\pi_{1,r}\) by (5) and determinism. Read the path forward
from this numerator, so the **last** portion determines the
original x and the initial reverse bits.
For \(k=\lfloor r/2\rfloor\), the joint law of the time of
the first k forward odd steps and their terminal odd numerator
differs by o(1) in total variation from
\[
              {\cal L}(G_1+\cdots+G_k)\otimes\pi_{1,r-k},
                      \qquad \Pr(G_i=g)=2^{-g},                  \tag{12}
\]
with independent G's.

Indeed [Conditioning, (2)](Symbolic63Conditioning.md) for odd
numerators extends unchanged to a fixed compactly supported
probability density of bounded variation in place of the unit
interval indicator. In that proof one uses its fixed support,
supremum and variation, and its bounded half moment. The
projection argument in [Meshes](Symbolic63Meshes.md) allows
any fixed compact support. Now approximate f in \(L^1\) by
such a density. For fixed approximation the discrete error tends
to the corresponding continuous error by Riemann sums, using
boundedness, continuity off a countable set and the integrable
tail bound on f. This gives (12).

Apply (12) successively to a fixed number b of halving blocks.
The errors sum to o(1) for fixed b. The sum of the times of
the blocks becomes a sum of \(r-m\) independent gaps,
independent of the remaining numerator at
\(m=\lceil r/2^b\rceil\). Under the actual law the remaining
centered time contributes \(O(\sqrt{m/r})\) in mean absolute
value after normalization by (10). An event prescribing x and
any fixed initial reverse word is determined by that remaining
numerator when m is sufficiently large. Therefore the ordinary
central limit theorem, tested on bounded Lipschitz functions
and multiplied by any such event indicator, gives (11) by taking
r large and then b large. Approximation by cylinder functions
in \(L^1\) proves the assertion for a fixed reweighting.
Every odd positive x has positive mass in the mixture, so this
also proves the claim on each of the specified sections.

## 4. Sampling an intermediate cell and its low binary digits

For \(D=3^r\), set \(n=\lfloor r/10\rfloor\) and
\(L=\lfloor r/4\rfloor\). Use the **unnormalized** experiment
choosing any positive integer p with mass \(D^{-1} f(p/D)\),
and taking \(Z_{p/D}\) by (4). In sum norm, the data
\[
      \left(\left\lfloor 2^n p/D\right\rfloor,
                    Z_{p/D}\bmod3^n,\ p\bmod2^L\right)            \tag{13}
\]
differ by \(O_N(r^{-N})\), for every fixed N, from the data
\[
           (\lfloor 2^n R\rfloor,\ Z\bmod3^n,\ I)
\]
under the stationary law, where I is independent and uniform
modulo \(2^L\). The precision here grows with the level r.

We give the details of this sampling step. For any fixed
\(c>0\), any shifted arithmetic mesh of spacing \(h\le 2^{-cr}\)
on the positive line has
\[
     \sum_u \int_{u-h}^{u} |f(v)-f(u)|\,dv \ll_{N,c} r^{-N}       \tag{14}
\]
with u running through its positive mesh points. This is
[Meshes, (11)](Symbolic63Meshes.md) with the same proof.
Specifically in (12) there use \(i=\lfloor cr/2\rfloor\).
On \([0,r^M]\) the cells of width \(2^{-i}\) with low binary
weight have exponentially small total length by the binary
count, and at most \(1+2^{-i}/h\) mesh points each. Thus their
weighted count is exponentially small uniformly in the shift.
The approximant has variation at most \(2^{i+1}\), so its
integrated oscillations are \(O(h2^i)\). The remaining tail is
\(O(r^{-M})\) by the inverse-square bound. Take M large.
The convention of right endpoints in (14) does not affect these
estimates.

Fix \(p\bmod 2^L\) and a word of n reverse gaps with total
\(s\le 3n\) and offset B as in (5). The prescribed gaps already
fix the ternary residue modulo \(3^n\). Their contribution
at the given p is
\[
         \frac1{D3^n} f(v),\qquad v=(2^s p/D-B)/3^n.
\]
The positive v's run through a shifted mesh with spacing
\(h=2^{s+L}/(D3^n)\). The coefficient equals \(2^{-L-s}h\).
In the comparison experiment the measure for v is exactly
\(2^{-L-s} f(v)\,dv\). By (14) the replacement costs
\(O_N(2^{-L-s}r^{-N})\), including the binning of
\((3^n v+B)/2^s\) at precision \(2^{-n}\). To check the bin
boundaries, first restrict to \(v\le r^M\). There are at most
\(O(2^n3^n(1+r^M))\) boundaries in range since
\(B/2^s\le 3^n\); their mesh cells have exponentially small
total length by \(2^{4n+L}/D\). The rest uses the same tail
bound as (14). Sum over the classes and words. The omitted
stationary mass is exponentially small by concentration of the
gap sum. The original full sampled mass is
\(1+O_N(r^{-N})\) by (14) at spacing \(1/D\), so the omitted
sampled mass is also negligible by positivity. This proves (13).

## 5. A summable bound for all potential crossings

Consider a path from a fixed positive odd integer x with the
reverse law (4). At a raw time i let r be the number of ones so
far. The current real value is \(p/3^r\) and let Z' be the
ternary value of its remaining reverse bits. Put
\[
                V=p/3^r-Z',\qquad W_x=3^r2^{-i}V.                \tag{15}
\]
Here V is a ternary number. For fixed r, **sum over all i**
at that level. No p occurs twice among possible prefixes,
because forward iteration from \(p/3^r\) recovers its unique
prefix back to x. The r-th forward odd departure is followed
by all the needed halvings to the odd x. Equivalently these
prefixes are obtained from an odd numerator at the r-th reverse
one by any number of extra reverse zeros. Their individual
probabilities are
\[
                         \frac{f(p/3^r)}{3^r f(x)}.              \tag{16}
\]
Conditionally on the prefix the remaining ternary sample is
\(Z_{p/3^r}\). In particular (13), after multiplication by
\(1/f(x)\), upper bounds the cost of exceptions over **all**
these prefixes. This avoids a sum over raw clock positions.

Use the decoder \(d_n\) of [Decoder, (1)](../arithmetic/DECODER.md)
and put \(J=\lfloor p/3^r\rfloor\),
\[
      J^*=d_n\left(\lfloor 2^n\{p/3^r\}\rfloor,
                          (Z'-J)\bmod3^n\right),\qquad
                       p^*=p+(J^*-J)3^r .
\]
Whenever two such V in (15) agree, the fractional parts of the
real values agree. Indeed their difference lies in
\(\mathbb Z[1/3]\cap\mathbb Z_3=\mathbb Z\), since the two
ternary tails are integral. Their \(Z'-J\) agree as well. Thus
they have **the very same** \(p^*\) at the common level r.
The decoder is allowed to be wrong for both inputs.

The probabilities of the following assertion failing are summable in r.
**Every** prefix of our reverse path at level r has \(p^*>0\) and the
forward paths from \(p/3^r\) and \(p^*/3^r\) agree after L
steps in both state and count. To prove this, the case of a
zero fractional part costs \(O_x(3^{-r})\) by (16) and the
tail bound on f. Discard also \(J>r^5\) at cost \(O_x(r^{-5})\).
The failure of the remaining assertion depends only on (13),
because (7) is a test on the binary class with the shift
\(J^*-J\). In the comparison experiment for (13), this shift
is independent of the binary class, and its absolute value
on the retained range is at most \(2r^5\). It is nonzero with
probability \(O((\log r)^2/r)\) by the decoder. Conditional on
each nonzero shift, (7) bounds the failure by
\(O(\sqrt{(\log r)/r})\). Thus the probability of **any** failure
at level r along the given path is
\[
                    O_x((\log r)^{5/2}r^{-3/2}).                  \tag{17}
\]
Borel–Cantelli proves the assertion. A union bound over all
possible integer shifts in place of the common decoder would
lose the saving here.

## 6. Separating the clocks

Take positive odd x and y, and an integer a. We prove that in
any coupling of paths from x,y with respective marginals
absolutely continuous with respect to their reverse path laws,
\[
                             W_y=2^a W_x                          \tag{18}
\]
almost surely implies that \(x=y,\ a=0\), and the paths agree
almost surely. We may use (11) and (17) under either marginal.
If the triples of endpoint, shift and reverse bits differ with
positive probability, restrict and renormalize to that event.
This retains absolute continuity, and we now derive a contradiction.

Let \(q_x(i)\) and \(q_y(i)\) count the ones up to the stated
reverse times. Compare
\[
                   q_x(i)\quad\text{and}\quad q_y(i-a)
\]
at all sufficiently large integer i. A tie at value r gives
equal V in (15) by (18). For large enough r, (17) applies on
both paths. The common \(p^*\) forces their forward paths
to have equal counts and equal states after L steps. After
that their assigned denominators and entire forward remainders
are equal. In particular \(x=y\), the two elapsed times agree
so \(a=0\), and the first \(r-L\) reverse bits agree.
Infinitely many ties would therefore make the triples identical.
By our restriction there are almost surely only finitely many
ties. Since the difference changes by at most one at each step
and both counts diverge, **the two counts eventually have a
strict order**.

Restrict again to an eventual order with positive probability.
Write \(S_r^x,S_r^y\) for the two reverse times of the r-th one.
Their difference, adjusted by a, eventually has fixed sign.
Both standardized variables in (11) still have the same continuous
limiting law, so
\[
                       S_r^y-S_r^x+a=o_{\Pr}(\sqrt r).            \tag{19}
\]
Indeed every subsequential joint weak limit is ordered with
identical marginals, hence concentrated on the diagonal. Tightness
follows from the marginal limits. This step needs the stability
under the two fixed conditionings just used.

Let p and q be the respective odd numerators at these instants,
and \(D=3^r\). Put \(t=S_r^y-S_r^x+a\). Equation (6) gives
\[
                           q\equiv 2^t p\pmod D.                 \tag{20}
\]
We record a consequence of (7) at this single level.
For a fixed K and \(0<\delta<1\), except for at most
\[
                     O_K((\delta+r^{-1/2})D)
\]
choices of \(1\le p\le KD\), the following holds simultaneously:
whenever \(1\le q\le KD\) and (20) holds with
\(0\le t\le\delta\sqrt r\), then
\[
       A_r(q)=A_r(p)+t,\quad Y_r(q)=Y_r(p),                       \tag{21}
\]
and the last \(r-L\) raw bits agree.

In fact reduce p into \([1,D]\) by successive D-shifts.
Double the representative successively, reducing after each
doubling. Include the comparisons with all lifts up to KD
at every stage. Doubling adds one initial halving exactly.
At stage j the representative is a permutation of the base
interval as the starting residue varies, because \(2^j\) is
a unit modulo D. By (7), the O_K(1) adjacent comparisons at
that stage fail for \(O_K(D/\sqrt r)\) starting choices.
The union bound over the stages proves (21), including the
assertion on the common terminal bits. For negative t use the
other path as the starting one.

By (9) for both paths, the original marginal probabilities of
the exceptional choices are \(O_{x,y,K}(\delta+r^{-1/2})\),
and those of exceeding KD are \(O_{x,y}(1/K)\).
Under the fixed absolutely continuous reweightings they can
still be made arbitrarily small by taking K large, then
\(\delta\) small, and r large. This uses uniform absolute
continuity of each finite measure. By (19) the probability of
\(|t|>\delta\sqrt r\) tends to zero. Thus with probability
tending to one we have (21) or its swapped version. But
\(A_r(p)=S_r^x,\ A_r(q)=S_r^y\), so (21) forces \(a=0\),
the same terminal integer, and agreement on each fixed initial
segment of the reverse paths as r increases. This contradicts
our restriction to different triples and proves the assertion.

To convert this coupling statement into decoding, give all
integer shifts and odd positive endpoints strictly positive weights in
a probability mixture, and sample the corresponding paths.
Take two conditionally independent draws given the common value
of the shifted W. All spaces here are standard Borel. On each
positive-probability pair of endpoint and shift labels, the
conditional marginals are absolutely continuous with respect
to the respective original path laws. The assertion just
proved forces the two triples to agree almost surely.
Consequently the conditional law is a point mass almost surely,
as is seen by testing the countable family of cylinders.
This gives measurable recovery of every label and every bit,
and establishes pairwise singularity.

## 7. Extra factors of three

For \(d\ge0\), an initial prefix of d reverse gaps at y has
\(W_y\in3^d\mathbb Z_3\) exactly when the numerator p in (6)
at that level is divisible by \(3^d\).
Then \(p=3^d x\) for some odd positive integer x.
Forward determinism identifies the word as the reversed odd
path from x to y. Its elapsed time is \(E_d(x)\).
Conversely every such path contributes. Thus as a restriction
of measures,
\[
 \nu_y\big|_{3^d\mathbb Z_3}=
  \sum_{x:\ U^d x=y}\frac{f(x)}{3^d f(y)}
                          (3^d2^{-E_d(x)})_*\nu_x.                \tag{22}
\]
Multiplication by \(3^d\) is injective, so the summands are
mutually singular by §6. Every \((3^d 2^a)_*\nu_x\) is
supported on the restriction set. This proves (2) and (3).

## Verification boundary

[Symbolic63Singular.lean](Symbolic63Singular.lean) proves that
a completed mesh path with any initial halvings has a unique
elapsed time and target, verifies stripping the first halving,
and proves the representative descent for (8), its translation
identity, uniqueness of the reduced label and compatibility under
a reverse step. It also checks the abstract common prediction
implication, order preservation in the absence of crossings,
its first passage consequence, and iteration of the comparisons
in (21) along a sequence of reduced doublings.
It uses [Symbolic63Meshes.lean](Symbolic63Meshes.lean).
The entropy bounds, stationary sampling, translation estimates,
limit law, clock separation and measure-theoretic consequences
are written mathematics.
