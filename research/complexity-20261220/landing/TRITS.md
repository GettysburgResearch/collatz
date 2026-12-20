# Changing one or two prescribed trits in a landing address

**PROPOSED written argument, source-qualified.** See [DEGREE](DEGREE.md) for the table, application and finite checks. We assume the comparison machinery in [PR 239][P], especially [BLOCK §§2–5][B], [FLOW (2) and §2][F], [TRANSLATE §§2–4][T], [FORK §1][K] and [NEIGHBORS §2][N], with all stated inputs. These include the slicing and shift bounds from [PR 232, TOWERS][W] and the classical rational Subspace Theorem with the places $\infty,2,3$ in [PR 230, QUADRATIC §2][Q]. All uses of that theorem below are ineffective. The cited results do not directly give the claim. Three changes matter.

* The displacement has a macroscopic power of three as factor, possibly with a second large term. It disappears at a prescribed fraction of the time.
* The spatial average will be over digit locations at a **fixed n**, in place of TRANSLATE's average over depths.
* Specifying the old digit values is part of the experiment. We keep this information even when a conditioned digit drops outside the retained trits in a block comparison.

## 1. Statement

Take $U$ uniform among units modulo $3^n$, with the ordinary trits indexed from 0. At a digit $i>0$, fix any different initial and final values. Optionally do so also at $j=i+g<n$. Condition on these initial values, and let $U'$ replace the prescribed digits with their respective final values. Thus
$$
  U'=U+b,\qquad b=3^i(c+d3^g),\qquad c\in\{\pm1,\pm2\},
$$
where $d\in\{\pm1,\pm2\}$ in the two-digit case, $d=0$ otherwise. For $0<\alpha<1/4$ fixed, consider only
$$
     i\ge\alpha n,\qquad i\le(1-\alpha)n,\qquad
     g\ge\alpha n,\quad j\le(1-\alpha)n
                                                               \tag{1}
$$
with the g and j conditions omitted when $d=0$. Let $\mathcal L_{n,i}$ denote the law of $(Y_n(U),Y_n(U'))$. Write $\pi_\Delta$ for one sample from $\pi_*$ repeated twice.

**Claim.** With $A(x)=2\arcsin(\sqrt x)/\pi$,
$$
 \frac1n\sum_{i\ {\rm in}\ (1)}
  \left\|\mathcal L_{n,i}
     -A(i/n)\pi_\Delta-(1-A(i/n))\,\pi_*\otimes\pi_*
  \right\|_{\rm TV}\ \longrightarrow\ 0 .                         \tag{2}
$$
The assertion is uniform over admissible g with n and over the finitely many choices of digit values. It is a normalized sum, not an average conditioned on the possible set of i being large. Consequently we may sum over g and lose $o(n^2)$ in the two-digit case. Letting $\alpha\downarrow0$ then discards only a vanishing fraction of all locations. We do not assert a pointwise estimate at every prescribed i.

## 2. Block schedule

Before the two residues coincide, keep elapsed shortcut time t identical on both arms, a multiple of two. The current canonical inputs have depths $d_a=n-t/2+O_C(\sqrt n)$, $a=1,2$, and residues
$$
                    V=2^{-t}U,\qquad V+2^{-t}b
$$
at their respective precisions. The depth offsets may be arbitrary deterministic functions of i. In any one block, t is fixed as i varies. Its length h can depend on i and satisfies
$$
        \beta n\le h\le n-t/2-\beta n
$$
for some $\beta>0$. For regular blocks retain the low $r=\lceil n-(t+h)/2+n^{3/4}\rceil$ trits of V. End the **last** block at
$$
      d_*=i-\lfloor n^{4/5}\rfloor,\qquad
      t+h=2(n-d_*),\qquad r=i .
$$
At all earlier cuts the baseline depth is still $\ge i+\beta n$, reducing $\beta$ as needed.

Such a schedule needs only boundedly many blocks and distinct start times for fixed $\alpha$. For example put $J=2\lfloor\alpha n/16\rfloor$. Use blocks of length J until the remaining time to $2(n-d_*)$ lies in $[J,2J)$, then use all that time as the final block. Group the indices by the number of full blocks, so t at the start of each block is independent of i. The final length is the only variable one. This grouping avoids rotating the displacement by an i-dependent starting clock in the arithmetic estimate.

For each block we need the following version of the conditional endpoint comparison. At the two canonical inputs, put
$$
             Z_a=(2Q_h-h)/\sqrt n
$$
where $Q_h$ counts odd departures during the block. Conditional on the original digit event and on $V\bmod3^r$, the probabilities of any fixed endpoint bins for $(Z_1,Z_2)$ approach those of **independent** centered normals of variance $h/n$. The expected squared errors, summed over i and divided by n, go to zero. We can take bins from a fixed finite grid with bounded translations of their endpoints. The rest of this note establishes the comparison and applies it.

## 3. Conditioning on the old digits

We explain why reading these digits does not deprive the short-time binary comparison of its independent fair bits. Let $D=\max d_a$. Work with an independent replica $W=V+3^r\Delta$ given the low r trits, with $\Delta$ uniform at the remaining precision. Before imposing digit conditions we take V uniform, independent of $\Delta$. At the start all depths are n, and at subsequent block starts $D\le n$. Digits below r of the original U are determined by the retained residue. Prescribing them has bounded cost in probability. Digits at indices $\ge D$ can be integrated out since everything in this block uses only $V,W$ modulo $3^D$. Those digits are independent of the low D trits also for each replica conditional on the common low r trits.

Suppose we prescribe any of our digits at positions $r\le l<D$ of $2^t V$ and $2^t W$. The events above r have constant probability at each retained residue, since multiplication by $2^t$ permutes every fibre over the corresponding low r trits. Before conditioning the replicas, their joint event has probability bounded below by an absolute positive constant. For fixed $\Delta$ write v for the canonical odd integer representing V modulo $3^D$. As in [BLOCK §2][B] and [TRANSLATE §2][T], at most $\exp(O_C(\sqrt n))$ real intervals in v suffice for the initial four states to be affine with fixed offsets. Use $m=h+\lfloor\sigma n\rfloor$ binary bits with $\sigma$ small, whence $m\le D-\sigma n$. We claim the weighted finite measure of
$$
  \big(\text{real interval},\ v/3^D\bmod2^m\big)
$$
can still be replaced, in sum norm with $o(1)$ error, by its weighted interval marginal times independent uniform odd binary bits. The weight is the indicator of the prescribed high digit events on the two replicas. This is an **absolute** error uniformly for fixed $\Delta$. No division by a possibly small conditional probability given $\Delta$ is used.

Here are details. A digit at l is the indicator of an interval of length $1/3$ on the fractional part of $2^t v/3^{l+1}$, or of its translate for the second replica. Replace the finitely many interval indicators by bounded trigonometric polynomials with arbitrarily small mean absolute error on the circle, with degrees fixed before n increases. The grid average error is also arbitrarily small since multiplication by $2^t$ permutes unit residues modulo $3^{l+1}$, and those residues become uniformly distributed on the circle. The same holds after a translate, uniformly by interval counts and uniform continuity. Products give the same approximation by telescoping. Each nonconstant term has phase, up to a constant,
$$
    \exp\left(2\pi \mathrm i\,2^t v
       \sum_{l\in J_0}\frac{k_l}{3^{l+1}}\right)
$$
where the $k_l$ are fixed bounded nonzero integers, $J_0$ has one or two positions, and in the latter case their separation is at least $\alpha n$. Terms with total frequency zero are covered by the ordinary piece count in BLOCK.

For a real interval and a fixed odd binary word split by $v\bmod3=1,2$. Each sum is along a progression of step $3\cdot2^m$. Write $L=\max J_0$, $l_0=\min J_0$ and $K=\sum k_l3^{L-l}$. The sum has modulus at most a constant times
$$
                 \|2^{t+m}K/3^L\|^{-1},                          \tag{3}
$$
where the norm denotes distance to the nearest integer. If the nearest integer is zero, this is $O(3^{l_0}2^{-t-m})$. If it is nonzero, (3) is $2^{o(n)}$. To see the latter, take that integer z and the vector
$$
       z3^L,\qquad k_l 2^{t+m}3^{L-l}\quad(l\in J_0).
$$
Use coordinate forms at two and three. At infinity replace the first form by the first coordinate minus the sum of the others. The product of absolute values is at most a fixed constant times the distance in (3), and the height is $2^{O(n)}$. An exponentially small distance would put the vectors in finitely many fixed proper rational subspaces by the rational Subspace Theorem, after removal of any common divisor. No fixed relation just among the latter terms can persist, by exponential separation if there are two. A relation expressing $z3^L$ by a fixed nonempty combination of those terms is impossible at three. The term with largest l in that combination has uniquely smallest three-order $L-l+O(1)$, less than L by $\gg n$. The combination cannot be empty since $z\ne0$. This proves the bound along arbitrary allowed sequences.

Summing over the intervals and odd binary words, then normalizing by the order of the unit group, costs at most
$$
 \exp(O_C(\sqrt n))
     \left(2^m 3^{-D}2^{o(n)}
                  +3^{l_0-D}2^{-t}\right)=o(1).
$$
The second term is small because either $t=0$ and $l_0\le (1-\alpha)n$, or $t\gg_\alpha n$. This bounds the contribution of each nonconstant term to the joint measure in sum norm and hence also to its interval marginal. Let the approximation error decrease. Averaging over $\Delta$, then dividing by the constant joint-event probability, proves the claimed replacement. The one-copy version follows by the same calculation. It is not necessary for the Haar bits to survive conditioning on *all* the retained trits. The replica argument only needs a binary model for this joint law.

## 4. Ties before the low trits coincide

We give the change to the main estimate of [TRANSLATE §§3–4][T]. For the estimates of exceptional probabilities on the grid we may first drop the original digit conditions by bounded density. The weighted binary model just proved transfers the resulting bounds for observed binary prefixes. In particular the good marginal count and real-size events of TRANSLATE hold. The latter conditions can be imposed on prefixes as there, using the real intervals and the uniform contraction on good words. For a pair from different replicas the fresh displacement argument of TRANSLATE §2 applies without the conditions. For the final block stop this bound $O(n^{4/5})$ dates early, as in [FORK §1][K], so that remaining depths at a tie exceed r by at least $n^{4/5}/2$. The cost of the omitted dates is $o(n)$.

It remains to show that for the two arms of one copy the sum over i of the expected number of dates with equal remaining depths is $o(n^2)$. Work before weighting in the binary model of TRANSLATE. At a tied date s in the block write
$$
       l=d_1-Q_s=d_2-Q_s',\qquad e=l-i,\qquad v_0=t+s.
$$
Call the difference of the two current rational states $\Delta^*$. Its numerator at depth l is congruent to $2^{-v_0}3^i(c+d3^g)$ modulo $3^l$. Fix a small $\eta>0$. Ignore $s<\eta n$ and $s>h-\eta n$. Also ignore dates with $e\le\eta n$ or $|e-g|\le\eta n$ (the latter only for two digits). This costs $O(\eta n)+o(n)$ expected dates per i. Indeed the good count event gives uniformly
$$
           e=n-t/2-s/2-i+O_C(n^{2/3}).
$$
The baseline stops no lower than $i-\lfloor n^{4/5}\rfloor$, and has speed $1/2$. Outside these strips use $B_0=c$ for $e<g$ and $B_0=c+d3^g$ for $e>g$, always taking just c for one digit. Then
$$
          2^{v_0}\Delta^* - B_0/3^e\in\mathbb Z .                  \tag{4}
$$
In particular the second term has exponentially small real size. The discarded strips are essential for this estimate and for the next one.

Use a separate array for each of the at most two $B_0$'s. With $D_0=5n$ choose $G\in[2^{50n},2^{50n+1})$ satisfying $G3^{D_0}\equiv B_0\bmod2^{50n}$. The array is **independent of i**. Equations (4)–(6) of TRANSLATE apply with $D,l,b$ there replaced by $D_0,e,B_0$. In detail, putting $a_0=2^{v_0}\Delta^*-B_0/3^e$, the integer
$$
                 d^*=(G3^{D_0-e}+a_0)/2^{v_0}
$$
agrees with $\Delta^*$ in at least $50n-v_0$ binary places, and $|2^{-v_0}a_0|\le 3n^{10}$ on the good prefixes. Positivity holds from the size of G. At a slope tie the actual difference is fixed by the prefix on a given real interval, so the comparison uses no constraint on the fresh binary tail.

We spell out the needed normality check for the slicing estimate since the displacement need not have subexponential size. Use horizontal length $H=\lfloor\theta n\rfloor$ as in TRANSLATE §3, with $\theta$ sufficiently small compared to $\eta$. For an abnormal rectangle the same rounding gives
$$
       p=v_0+O(H),\qquad e'=e+O(H),\qquad
       3^{e'}z\equiv B_0\bmod 2^p,\qquad |z|\le 2^{p-\kappa H}
$$
for some fixed $\kappa>0$, with $p\gg_\eta n$. For the upper strip we retain $e'-g\gg_\eta n$, otherwise $e'\gg_\eta n$. The residue z cannot vanish. For $B_0=c+d3^g$ either the two summands have unequal two-order, or after removing a factor of 1 or 2 their sum or difference has two-order $O(\log n)$ by factoring powers $3^g\pm1$ (reduce the odd part of g, then repeatedly factor differences of squares). For $B_0=c$ the assertion is immediate.

Apply the rational Subspace Theorem to $(3^{e'}z,c,d3^g)$, dropping the last coordinate in the lower strip or for one digit. Use the coordinates at infinity and three, and at two replace the first by the first minus all the others. Their product is $O(|z|2^{-p})$, exponentially small at height $2^{O(n)}$. Again no fixed linear relation is possible, this time by the successive real magnitudes, since $|z|\ge1$, $e'-g\gg_\eta n$ in the three-coordinate case and $g\ge\alpha n$. This proves normality for all large n, restricting the rectangles to their respective e ranges with a buffer of $O(H)$ as in TRANSLATE.

At a given s the slicing estimate of [TOWERS §2 (5)][W] as used in TRANSLATE §4 thus discards at most $O(\delta n)+o(n)$ values of e, for arbitrary fixed $\delta>0$. The two arrays at most double the estimate. To account for their probabilities **before** restricting to ties, for each e use
$$
     \sum_{i:\,s<h(i)}
          \Pr(d_1(i)-Q_s-i=e)=O_{\eta,C}(1).
$$
Indeed the centers $n-t/2-s/2-i$ have spacing one, perturbed by at most $C\sqrt n$ in the deterministic depths. The Gaussian binomial bound applies to $Q_s$ by the unweighted marginal binary comparison. This is the step using location averaging instead of a depth average. It also permits the variable terminal h since the bound applies on any subset of indices.

The rest of the shift estimate is exactly TRANSLATE §4. On retained ties the changed-bit sample gives $H<m'<5H$, $|q-m'/2|\ll\sqrt H$ and
$$
 \operatorname{dist}(3^{D_0-e+q}G/2^{v_0+m'},2\mathbb Z)\ge1/2.
$$
Replacing this argument by $3^q d^*/2^{m'}$ costs at most $3n^{10}3^q/2^{m'}=o(1)$. The fresh shift bound in TOWERS gives conditional expected increase $\gg_\delta\sqrt H$ in the absolute depth difference over $6H<\eta n$ further dates. Elsewhere the drift is nonnegative by the aligned fair signs. The sum of expected increases over s for each i is $O_C(H\sqrt n)$ from the marginal terminal bound and counting each one-step drift at most $6H$ times. The claimed mean tie fraction is therefore at most
$$
       O(\eta)+O_{\eta,C}(\delta)+O_{\delta,C}(\sqrt\theta)+o(1).
$$
Send n to infinity, then $\theta,\delta,\eta$ down to zero in that order. This proves the required tie estimate.

## 5. End of the comparison

In the weighted binary model of §3 the fresh fair signs give the same martingale increments and the same nonzero slope-gap occupation argument as [BLOCK §4][B]. All zero-gap occupations are negligible by §4 above, after averaging i. More explicitly, along any sequence of locations with vanishing expected tie fractions for all pairs, the empirical entropy estimate of BLOCK §4 gives vanishing off-diagonal brackets. The argument uses only the binary tail, the affine slopes and this negligible zero term. The marginal fourth moments follow directly from the fair signs after discarding the first step. The martingale passage in BLOCK §5 gives independent Brownian motions, with the output variances $h/n$ at the block end. Take subsequences on which the bounded scaled times and bin endpoints converge. The endpoint bins have zero boundary probability. Since all but a vanishing fraction of locations have arbitrarily small expected tie fractions, the conclusions hold in the averaged sense claimed in §2.

This argument on the two replicas conditioned on the high digits proves the conditional second moment assertion. Indeed the replicas are independent given the retained residue under that conditioning, and the residue itself stays uniform. Cross-testing the same endpoint-bin indicator gives the limit of the squared conditional probability. Its mean follows from either marginal. Further conditioning on prescribed trits below r costs a bounded factor on the expected squared error since those events are functions of the retained residue. This proves the conditional comparison in §2.

## 6. Returning to integer labels

Use the mesh and telescoping argument of [NEIGHBORS §2][N]. At each block end round the two remaining depths down in bins of width $\lfloor\epsilon\sqrt n\rfloor$ based at the new baseline and replace by the canonical states at those depths, with the new residues. On bounded scaled ranges the inputs to the following block use only the r retained trits. The probability of changing a landing is $O(\epsilon)+o(1)$ for each deterministic pair of starting depths by [FLOW §2][F] applied marginally, with a bounded factor from conditioning. Each initial residue is uniform before the digit constraints since $3\mid b$. On replacing the bin probabilities by their normal probabilities, the conditional estimate bounds the cost even against any future bounded test on the retained residue and bins. At fixed mesh and range there are only boundedly many lists. Thus the finite expected errors add by telescoping, leaving at each step a fresh conditioned U independent of the preceding model bins. Remove the range cutoff by marginal tightness and let $\epsilon\downarrow0$. The number of blocks stays bounded at fixed $\alpha$. The accumulated scaled rounding errors are $O_\alpha(\epsilon)$.

At the last cut both rounded depths are below i, their angles agree exactly, and the common unit residue through i trits is uniform and independent of the model positions. Indeed the conditioned digits were all at or above i. The two positions, in units of twice the depth deficit from $d_*$ divided by $\sqrt n$, are independent centered normals of variance $2(1-i/n)+o(1)$ before rounding. Apply [FLOW (2)][F] at the two remaining depths with identical angles. Along any subsequence $i/n\to x$ in the allowed compact interval, for limiting positions $w,w'$ the two terminal labels have law
$$
      a_0\pi_\Delta+(1-a_0)\pi_*\otimes\pi_*,
      \qquad a_0=\operatorname{erfc}(|w-w'|/\sqrt{8x}).
$$
This use of FLOW is uniform on bounded position ranges by compactness and continuity of the limiting law, so depth rounding disappears. Tightness of the discrete labels also follows from the marginals. Averaging $a_0$ over $w-w'\sim\mathcal N(0,4(1-x))$ gives $A(x)$, by comparing the absolute values of two independent standard normals in polar coordinates. The averaged errors at all preceding cuts were in absolute value. The final compactness argument proves (2), with all dependence on the fixed gap g subject only to (1).

The test does not predict a single landing from a sublinear number of digits. It quantifies the cost of doing so if the limiting label has positive variance. A nonconstant mark unrelated to convergence obeys the same comparison.

[P]: https://github.com/GettysburgResearch/collatz/tree/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213
[B]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/BLOCK.md
[F]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/FLOW.md
[T]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/TRANSLATE.md
[K]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/FORK.md
[N]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/NEIGHBORS.md
[W]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md
