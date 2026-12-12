# Two nearby pairs at a large relative grade

**Proposed written estimate.** This is the probability bound for
[angular correlations](ANGLES.md). The same binary source drives both pairs
after two unequal initial clocks have been aligned. It would not suffice
to apply the usual square-root tail to each pair and take the smaller bound.

Write \(T(y)=(3^e y+e)/2\), \(e=y\bmod 2\), with \(Q_t\) the number of
odd departures in t steps. Use \(\gamma=\log_2 3\). Fix a small constant
\(0<\delta<1/100\) and a large integer parameter m. Let
\[
 m^{1/8}\le k\le 2m^{3/4},\quad j=\lfloor\gamma k\rfloor
       \ \text{or}\ \lfloor\gamma k\rfloor+1,\quad
 \lambda=3^k/2^j,\qquad b=\lceil 10m^\delta\rceil,\quad S=2^b .
\]
Constant multiples in the bounds for k are harmless. Use a uniform
binary source v, with \(w=\lfloor\lambda v\rfloor\) and
\(\theta=\{\lambda v\}\). For a binary source this means that
\(2^j\theta\) is the least nonnegative residue of \(3^kv\bmod 2^j\),
and \(w=(3^kv-2^j\theta)/2^j\). We study all inputs
\[
                    Sv+i,\qquad Sw+i,\qquad |i|\le 10 S .
\]
The first b steps of an input in the first family leave
\(3^g v+c\) with \(0\le g\le b,\ |c|\le\exp(Cb)\).
The analogous formula holds at w. This is valid also for signed i.
An arm of grade g has grade \(g+Q_t\) after t more steps.
A join means equality of both grade and state **within** the family,
equivalently equality as affine functions of the unread high bits.
All tests are on finite cylinders, so one can work with sufficiently
large ordinary lifts.

## 1. Local information

Take \(h=\lceil C_0 b\rceil\) with a sufficiently large fixed \(C_0\).
Record
\[
                  v\bmod 2^h,\qquad w\bmod 2^h,\qquad
                  \lfloor 2^{4b}\theta\rfloor .                     \tag{1}
\]
These three data are independent and uniform. In fact one may extend
the first to \(v\bmod 2^{\lfloor j/3\rfloor}\). The last two data are
one block of digits of \(3^k v\) from position \(j-4b\) up to \(j+h-1\),
and multiplication by an odd number permutes all binary residues, also
conditionally on lower digits.

After the b steps and then h additional steps retain one representative
per distinct affine label in each family. The lists and their partitions
of the i indices are readable from their respective h-bit records alone.
Their expected sizes are \(O(b)\) each. Indeed at time b each family has
at most \(20 S+1\) arms, grade range b and log of the total residual
weight at center zero \(O(b)\). Use the packing argument of
[PR222, mixed families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).
For clarity, for arms \(3^g z+c\) with fresh Haar binary z and a common
real center \(\beta\), attach residual \(c-3^g\beta\). On exposing digit
d of z, replace the center by \((\beta+d)/2\). A residual R updates to
\((3^eR+e)/2\) upon a parity e, which is marginally fair. Thus
\[
     \mathbb E\sqrt{|R'|}\le\chi\sqrt{|R|}+1,\qquad
           \chi=(2^{-1/2}+(3/2)^{1/2})/2<1 .
\]
At fixed grade all distinct residuals are separated by at least one.
The total weight \(\sum(1+\sqrt{|R|})\) on retained labels therefore
contracts in conditional mean by a fixed factor \(\rho<1\) plus a cost
\(O(1+\text{grade range})\), by treating bounded residuals separately.
The grade range at step u is at most \(b+u\). Iteration gives the list
bound. We use also the following two-arm consequence of the linked
estimate (1). At grade gap a with both residuals \(\le B\) in magnitude,
the probability of no join by t is
\[
                   \ll\frac{1+a+\sqrt{\log(2+B)}}{\sqrt{1+t}}.        \tag{2}
\]
This uses the cited scalar synchronization theorem. Only the common
center within one pair matters, and the two pairs may use separate centers.

**Claim.** Given (1), select any two retained representatives from each
family. For every \(\epsilon>0\), the conditional probability that
**neither** pair joins within \(\lfloor m/3\rfloor\) steps after the b
steps is
\[
               \ll_\epsilon \frac{b^2 m^\epsilon}
                               {\sqrt m\min(k,\sqrt m)}.             \tag{3}
\]
All constants allow the fixed choices of \(\delta,C_0\).
The records fix the representatives before the additional information
through \(j/3\) is used.

## 2. A block estimate for four arms

Here is the common-source part. At a fresh binary prefix let the four
states be \(3^{G_i}z+c_i\) with grade \(G_i\), positive odd slopes,
\(0\le G_i\le C m\). The two pairs have absolute grade gaps \(a_1,a_2\).
Let \(u\ge c m^{1/8}\) be integral. Assume each cross-pair grade
separation is at least \(c_0 k\) and \(u\le k^2/(\log m)^4\), with
fixed \(c_0>0\). Assume within each pair the residuals at some center
are bounded by \(m^{C_1}\), with fixed \(C_1\). Put
\[
                  D_i=1+a_i/\sqrt u .
\]
For any \(\xi>0\) one can fix an arbitrarily large integer \(L\),
depending only on \(\xi\) and fixed constants. Advance \((L-1)u\)
dates and define \(D'_i\) with the new gaps and scale \(Lu\).
If J denotes survival of both pairs without a join in this block, then
for all sufficiently large m
\[
                   \mathbb E[{\bf1}_J D'_1D'_2]
                                   \le L^{-1+\xi}D_1D_2 .             \tag{4}
\]

First, uniformly at fixed \(L\ge 4\),
\[
             \Pr(J)\le C\prod_{i=1}^2\min(1,D_i/\sqrt L)               \tag{5}
\]
with absolute C and an onset allowed to depend on L and the fixed
parameters. When one \(D_i\ge\sqrt L\), (2) for the other pair suffices.
Otherwise pass to a subsequence with both \(a_i/\sqrt u\) converging
to \(z_i\in[0,\sqrt L]\), ordering within each pair.

Until the first grade equality within either pair, the four centered
grade processes divided by \(\sqrt u\), at time scale u, have the
independent Brownian limit of variance rate \(1/4\) up to this stop.
Here is a precise way to use that assertion. At the first grade equality
between **any** two arms continue all increments by new independent fair
increments. A cross equality before the end has probability \(o(1)\),
by the individual maximal binomial bounds since \(k/\sqrt u\to\infty\).
On the original part the sum of each pair of products of raw signs is
\(o_{\Pr}(u)\), uniformly in prefix length, by
[the stopped bracket estimate](../noether/BRACKET.md#1-a-stopped-bracket-estimate).
Its proof allows grades polynomial in u: the maximum nonzero valuation
\(v_2(3^d-1)\) for the grade gaps considered there stays \(O(\log u)\),
the only use of the linear bound in the equal-base proof.
Each product equals its conditional expectation, since one fresh bit
determines both signs up to a simultaneous sign. Hence the normalized
predictable covariation converges uniformly to the diagonal one.
The bounded-jump martingale functional central limit theorem gives the
claimed Brownian law for the **continued** array, as in
[PR212, coalescing paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md).
In particular the probability of no grade equality up to half the
block is bounded in the limit by the probability both limiting ordered
gaps stay nonnegative through \((L-1)/2\). This is a closed condition
under uniform convergence. By independence and reflection its probability
is \(\ll\prod_i\min(1,z_i/\sqrt L)\), zero if either initial gap is zero.

At a within-pair tie through the first half, the two states differ by
an integer of polynomial size except with probability \(o(1)\).
Indeed the residual expectation bound of §1 applies through the block
to each arm, and a union bound allows a larger fixed polynomial at all
dates. At the first tie use (2) on the actual prefix with that bounded
difference and a fresh unread variable. The failure to join by the end
costs \(O(\sqrt{\log m/u})=o(1)\). This proves (5) by subsequences,
since its right side without C is at least \(1/L\) at fixed L.

Except on individual centered-count tails, \(D'_i\) is at most
\(1+D_i/\sqrt L+Z\), where Z is twice the maximum absolute centered
count increment of any one arm divided by \(\sqrt{Lu}\). This latter
bound in fact holds everywhere with this definition of Z, and
\(\Pr(Z>z)\ll e^{-c z^2}\). On \(Z\le L^{\xi/8}\), (5) and
\((1+D/\sqrt L)\min(1,D/\sqrt L)\le 2D/\sqrt L\) give (4)
with room to spare. The complementary contribution is bounded by
\(C D_1D_2\mathbb E[(1+Z)^2{\bf1}_{Z>L^{\xi/8}}]\). Taking L
sufficiently large proves (4).

## 3. Alignment and the two initial costs

Use dates after b. After the recorded h dates the selected pairs have
grade gaps \(O(b)\), with residuals at separate centers bounded by
\(\exp(Cb)\) deterministically. For the first pair require survival to
\(\lfloor j/3\rfloor\), costing \(O(b/\sqrt j)\) conditionally on (1)
by (2) and the independence already noted. At date \(j+h\) for the
first pair and h for the second, the common unread binary variable is
the high part of v after \(j+h\) digits. Indeed replacing v by
\(v+2^{j+h}z\) translates w by \(3^k2^h z\). Thus the second pair now
has an additional k on both grades. Its center can be divided by \(3^k\)
after absorbing the integer translation of the unread variable.
More explicitly, if its state was \(3^g z'+c\) at center \(\beta\)
and \(z'=3^k z+d\), take center \((d+\beta)/3^k\).
Given this entire prefix, require survival of the second pair for j
more dates, costing \(O(b/\sqrt j)\) by (2). The two costs multiply.
At that point the elapsed dates are \(2j+h\) and \(j+h\).

We specify high-probability restrictions used in applying (4). Errors
below can all be made \(O(m^{-10})\) **conditional on (1)** for each
selected quartet.
At the alignment \(j+h,h\), first-pair grades are within
\(O(\sqrt{jb}+b)\) of \(j/2\) and residuals bounded by \(\exp(C_2 b)\)
for a sufficiently large constant \(C_2\). For this preliminary bound
start at the fixed first h-bit record, use the two marginal binomial
tails and the residual expectation, then pay \(2^{h+4b}\) to impose
the remaining records. At date \(\lfloor j/3\rfloor\) one has in
fact centered grade errors \(O(\sqrt j\log m)\) and polynomial residuals,
by independence. We also need centered grade errors \(O(\sqrt j\log m)\)
at \(j+h\). To avoid a loss from conditioning, use the following
refinement. The first-pair increments up to \(j-6b\) have their ordinary
law given the first record, since \(j-6b<j-4b\). Their centered errors
are \(O(\sqrt j\log m)\) outside the indicated exception. Only \(O(b)\)
dates remain, and \(b=o(\sqrt j)\). This gives the required refinement.

In the next j dates and throughout the remaining comparison, each arm
has fresh marginal fair increments. At the end of those j dates and at
all later dates through \(m/4\) additional common dates, residuals are
bounded by a fixed polynomial, by the contraction and Markov's inequality.
Indeed \(j\gg b\) absorbs the initial exponential bound. Up to any number
\(t\le k^2/(\log m)^4\) of those additional dates, the new centered
grade fluctuations from alignment are \(O(\sqrt{j+t}\log m)\)
simultaneously by the binomial estimate. These are unconditional
bounds given the aligned prefix and its prescribed initial bounds,
before requiring survival. The cross grade separations therefore remain
\(\ge c_0k\) since \(k-j/2=(1-\gamma/2)k+O(1)\).
At the initial common scale \(u=j\) after the two survival tests we have
\(D_1D_2=O(\log^2 m)\).

## 4. Summation over scales

Set \(d=\min(m/20,k^2/(\log m)^4)\). Starting at \(u=j\) apply (4)
at the scales \(j,Lj,L^2j,\dots\), using the largest last scale
\(u_*\le d\), so \(u_*>d/L\). At the start of each block impose
only the prefix restrictions then available. On the retained event
the final expectation of the product of the D's times joint survival
is at most
\[
                 C (b^2/j)(\log m)^2 (j/u_*)^{1-\xi}.
\]
Errors are charged by probability once for all discarded paths, outside
this expectation. There are at least \(m/6\) common dates left for large m
before either deadline. Require just the first pair to survive that
long. Its conditional cost is \(O(D_1\sqrt{u_*/m})\) by (2), since
\(\log m=o(u_*)\). As \(D_2\ge1\), multiplication and the bound on
\(u_*\) prove (3), absorbing logarithms by taking \(\xi<\epsilon/2\).

All these comparisons concern nonjoining at finite times. The estimate
uses the indicated written absorption and martingale inputs. It gives
no independence of the two actual low binary tapes.
