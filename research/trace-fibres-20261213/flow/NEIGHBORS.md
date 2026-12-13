# Independent integer landings from neighboring ternary fractions

**PROPOSED written theorem, source-qualified.** Use
[TRANSLATE](TRANSLATE.md), [FLOW](FLOW.md) and all their stated
inputs. Use $S$ for the next-odd Collatz step, $L_n$ for elapsed
shortcut time through n such steps, and $\pi_*$ for the limiting
odd landing law of a trit unit. No recent ABC or Vojta input
is used.

## 1. Results

For $N\le n\le2N$ take u uniform modulo $3^n$. Take a fixed
number of **distinct** integers $b_i=b_i(N)$ with
$\max_i\log(2+|b_i|)=o(N)$, independent of the choice of n.
Take the odd representatives
$$
 X_i=a_i/3^n\in(0,2],\qquad a_i\equiv u+b_i\bmod 3^n .
$$
Put $K_i=v_3(a_i)$, and observe the **primitive** landings
$$
       Y_i=S^{n-K_i}X_i,\qquad
       W_i=\frac{2(n-K_i)-L_{n-K_i}(X_i)}{\sqrt{2n}} .
$$
The exponent here is nonnegative, since $a_i<2\cdot3^n$.

**Theorem.** For each fixed list size, the average over n
of the distance of the law of $(W_i,Y_i)_i$ to
$$
        \boxed{\displaystyle
              \bigotimes_i\big(\mathcal N(0,1)\otimes\pi_*\big)}
                                                                    \tag{1}
$$
tends to zero. Use bounded Lipschitz distance with discrete
metric on the integer labels. Thus (1) also gives convergence
in total variation for the labels alone for all but $o(N)$
depths. One may condition on a fixed number of the low trits
of u, even if their values vary with n. In particular the
limiting samples are independent of these trits. With fixed
offsets there is a set of depths of natural density one along
which convergence holds simultaneously for all such fixed
finite tests.

Here is an application where neighbors need **no** choice
of odd representatives. Take any finite-valued mark f
invariant under the positive integer shortcut map. Extend
it by landing to positive rationals of denominator a power
of three. For uniform $1\le a\le3^n$ observe
$$
                       f((a+b_i)/3^n).
$$
Nonpositive arguments may be discarded. These labels converge
in the same averaged total variation to independent samples
of law $f_*\pi_*$, equal to $f_*\pi$ by invariance. In
particular the limiting law of every fixed pattern of
successes and failures on a run of consecutive numerators is
the product with parameter $\pi(\text{success})$. This
parameter is not evaluated here.

The comparison with [LAW (2)](../angle/LAW.md) is striking.
At a fixed multiplicative shift $u\mapsto2^j u$, landings
for unit addresses coincide with probability tending to one.
A fixed **additive** shift, even by three so that the first
trit stays unchanged, gives independent landing labels for
a density-one set of depths. Independence allows a positive
chance of equality of their values.

## 2. Iterating the block assertion

Fix B and a class of u modulo $3^B$ on which each $K_i=k_i<B$
is specified. We can take $B\ge1$. The excluded probability
where any $K_i\ge B$ is bounded by the list size times $3^{-B}$
before conditioning. With any initial fixed trit information
the bound has an additional fixed factor. Thus this reduction,
followed by increasing B, suffices. Throughout the proof at
fixed B any estimate tending to zero for one unrestricted
trit-unit arm still does so after conditioning on a specified
class of its unit numerator modulo $3^{B-k_i}$, by bounded
density. The same applies to the estimate with a factor of
the mesh size in [FLOW §2](FLOW.md), allowing B-dependent
constants.

Use **displayed** depths initially n and keep $k_i$ as the
amount to subtract at the end. As long as the remaining
depth exceeds $k_i$, the updated numerator residue at common
elapsed time t is
$$
                         2^{-t}(u+b_i)
$$
at its remaining precision. Its valuation is still $k_i$.
The shifted offset $2^{-t}b_i$ is the reason for allowing
the long initial cut in TRANSLATE.

Fix $0<\delta<1/10$. Partition $[N,2N]$ into finitely
many integer intervals of length at most $\delta N/2+1$.
On each, use a deterministic schedule of **even** elapsed
times independent of n, starting at zero and ending so that
the baseline residual depth $d=n-t/2$ lies in
$[\delta N-O(1),2\delta N+O(1)]$. For instance use the
left endpoint of the interval minus $\lfloor\delta N\rfloor$
as the final half-time. Subdivide into finitely many
transitions of lengths between $\delta N/8$ and $\delta N/2$
up to bounded rounding. The hypotheses of TRANSLATE §1
hold at each transition with a common positive margin at
fixed $\delta$.

At the end of each block the residual displayed depths
are rounded down on a mesh of size
$\lfloor\epsilon\sqrt N\rfloor$, based at the new baseline.
Retain bounded multiples of $\sqrt N$ around that baseline.
Replace each state by the canonical odd representative at
its rounded depth and its updated numerator residue. The
comparison of FLOW §2 applies to each marginal, subtracting
$k_i$ from both displayed depths in that proof. Thus with
error $O_B(\epsilon)+o(1)$ for each deterministic input
list the replacement preserves the exact primitive landing
and the remaining clock. The total error at a block is a
**probability average** of these costs for the fresh input
lists, as explained below.

Given a deterministic list at a block start, use the
conditional assertion of TRANSLATE for the vector of
endpoint bins. The retained trits determine every remaining
rounded input on the retained range. Hence we may replace
the probabilities of these bins by those of independent
Brownian increments, even against any bounded test of
the remaining experiment, using the $L^1$ conditional
error for each bin. There are finitely many bins at fixed
mesh and cutoff. This leaves a fresh u for the following
block, uniform in its prescribed class. The common numerator
is multiplied by the known rotation at each cut, so its
class is updated accordingly. This proves the asserted
error accounting inductively: at every block use the fresh
law for each preceding deterministic rounded list, weighted
by the already replaced probabilities. All conditional
errors sum to $o(1)$ averaged over n. Baseline rounding,
moving classes and small changes in bin thresholds are
harmless by the fixed margins, the uniform count estimates
and continuity of the Brownian laws. Equivalently one may
use subsequences fixing the limits of the finitely many
scaled cut lengths.

The position coordinate is $2(d-d_i)/\sqrt N$ at a cut
of baseline depth d with actual remaining depth $d_i$.
It increases by $(2Q_j-j)/\sqrt N$ over j steps, before
rounding. At the final cut, on removing the cutoff and
the mesh, it therefore has the law of independent centered
normals of variance $t/N$ to the above accuracy, and is
independent of a fresh trit input used to generate the
terminal marks. The cumulative rounding of the simulated
positions at fixed $\delta$ is bounded by the number of
transitions times $2\epsilon$.

## 3. Identifying the labels on the last piece

For one retained last position w set
$m(w)=d-\lfloor w\sqrt N/2\rfloor-k_i$, the **true** depth.
Use the input angle $u_i'=2^{-t}(u+b_i)/3^{k_i}$ there,
a unit in a specified fixed trit class. The last piece
changes the position on the $\sqrt N$ scale by
$O_{\Pr,B}(\sqrt\delta)$, uniformly on bounded ranges for
large N, by FLOW (5) and bounded density. More exactly,
if the remaining elapsed time is L, the target numerator
$2(n-k_i)-t-L$ equals the unscaled position plus
$2m(w)-L$ up to bounded rounding.

For any bounded integer test F, let
$H_m(v)=F(S^m X_m(v))$ at a unit angle, as in FLOW §4.
At fixed $\delta$ changing w by $o(1)$ has vanishing
probability of changing the integer label by FLOW (8)
and the tightness argument there, also after conditioning.
Thus we may use the unrounded normal positions. For each
fixed bounded interval I of positive length,
$$
             |I|^{-1}\int_I H_{m(w)}(u_i')\,dw
                             \longrightarrow\pi_*(F)
$$
in mean square as N increases and then $\delta$ decreases.
Indeed use the **unconditioned** second moment calculation
of FLOW §4 on one unit, with $d/N$ between $\delta$ and
$2\delta$ in the limit, and multiply its centered error
bound by the fixed density bound. No independence of the
$u_i'$ is required. The product of finitely many such averages
therefore has the product limit in mean by telescoping.

As in FLOW §4, approximate the joint normal density times
any bounded continuous test of the positions by linear
combinations of indicators of products of bounded intervals.
The approximation in $L^1$ can be uniform for the variances
in question by compactness, also with the final position
rescaling $\sqrt{N/(2n)}$. This gives independent marks
and the product law with standard normal positions after
sending $\delta$ to zero. Tightness follows marginally from
the same inputs. Fixed tests suffice for bounded Lipschitz
distance by finite approximation on compacts, with the
same argument for total variation on the discrete labels.
This proves (1). The density-one version follows by diagonal
selection for the countable family of fixed offset lists
and fixed trit conditions, since vanishing dyadic averages
of bounded nonnegative errors give vanishing Cesàro means.

Finally, for each i, replacing the canonical representative
by the actual positive $(a+b_i)/3^n$ changes the starting
rational by a bounded integer. With probability tending
to one the two reach a common state with equal elapsed time
and grade before half the depth has been used. Indeed in
the short binary comparison of FLOW §2 use the finite list
of all possible translations and bound any failure for
an odd starting binary input by twice its probability
under Haar. The pair estimate there works for odd as
well as even integer differences. The comparison on the
grid costs exponentially little. The full invariant
extension is unchanged at a merger with positive remaining
true depth. This proves the stated application.

## 4. Limit of what was proved

A positive failure mass would produce a Bernoulli law on
these neighboring inputs. That is consistent with the
analysis. In particular the proof supplies neither a
rate at each n nor a bound small enough to suppress the
first-trit effect at the exponentially larger physical
width in PR 234, CROSSING. It does not let one condition on
a growing number of trits at no cost.
