# A fixed fractional scalar comparison in density one excludes every escape

Fix any real `0<θ<1`. Call a positive odd source `x` successful if some integers `r,t≥0` and `v>0` satisfy
\[
  v<\theta\,3^r x,\qquad T^t v=T^t x,\qquad
  q_t(x)-q_t(v)=r,
\]
requiring `3∤v` when `r>0`. The starts and clocks refer to the ordinary positive shortcut map. [First crossing and the strict-comparison interpretation](LINEAR_CLOCK_OFFSET_WITNESSES.md).

**Theorem.** Conditional on the explicit arithmetic density and simple-path inputs below, successful sources have relative natural density one among odd positive integers if and only if every positive Collatz trajectory is eventually periodic. This holds for each fixed `θ`, however close to one. The criterion allows additional positive cycles.

### A true comparison for deep sources in each cyclic basin

Fix an odd point `b` on a positive cycle of primitive shortcut length `P` and odd count `k`. Let `x` first reach `b` after raw clock `t` and odd clock `q`. Write
\[
 h=\min(\lfloor t/P\rfloor,\lfloor q/k\rfloor),\quad
 r=q-hk,\quad v=2^{t-hP}b .
\]
The comparison makes `t−hP` true even steps and then `h` laps. It reaches `b` at clock `t`, with exactly `q−r` odd departures. The cycle point `b` is a ternary unit. Writing the distinct first-hit odd departures as `u_i` gives
\[
 \frac v{3^r x}
 =\left(\prod_{i<q}\left(1+\frac1{3u_i}\right)\right)
   \left(\frac{3^k}{2^P}\right)^h.
\]
Positivity of the lap correction gives `3^k<2^P`. The product on the right is bounded by an absolute constant on simple paths by [Weaver P28/v3, Theorem 1](https://rstation.ai/problems/collatz/papers/28/v3). Even the elementary polynomial bound `exp((1+log(q+1))/3)` suffices here because `t≥q` makes `h` grow linearly with `q` on this fixed cycle. The comparison ratio therefore tends to zero uniformly over first-hit paths as their odd depth tends to infinity.

For each fixed bound `Q` the odd sources through `X` reaching this `b` in at most `Q` odd steps number `O_(b,Q)((1+log X)^Q)`. Indeed `2^t b≤4^q x` by the ordinary positive path bound, and each valuation tuple into `b` gives at most one such source. Thus the unsuccessful sources in this basin have natural density zero. For any fixed `M`, starts whose actual minimum is at most `M` lie in the finitely many components represented there. If all components are cyclic, their union covers all but a proportion tending to zero as `M→∞`, by Leen's ordinary natural minimum law with `Σ p_m=1`. This yields relative natural density one of successes. [Statement of the imported minimum law, Weaver P175/v1 §1](https://rstation.ai/problems/collatz/papers/175/v1).

### A positive-density set with arbitrarily small possible savings under escape

Assume a positive component escapes. Write `H(n)` for its homogeneous height and `F(n)=n/H(n)`. The uniform reciprocal bound gives an absolute `K` with `1/K≤F(n)≤1`. The function `F` is invariant under removing powers of two and increases at each true odd departure. At every signed grade `g`, let `m_g` denote the minimum of `F` on positive odd ternary units of that grade. The fixed-minimizer theorem gives an attained `m_g`, strictly increasing with `g`. Put `m_*=inf_g m_g≥1/K`. The minimum homogeneous height `h_g` tends to infinity as `g→−∞`. [Explorer C's unit minima](../explorer_c/FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md) · [Homogeneous height and grades](../explorer_a/DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md).

Choose `δ>0` so small that `(m_*−δ)/(m_*+δ)>θ`. Choose `g` sufficiently far negative that `m_g<m_*+δ` and `1/(4h_i)<δ` for every `i≤g`. Take the corresponding physical odd unit minimizer `u`. Every positive odd `x` whose actual trajectory visits `u` has grade at most `g` and `F(x)≤F(u)<m_*+δ`.

If a prospective affine comparison from `x` meets with the prescribed clocks, its positive start `v` belongs to the same component, has grade `g(x)+r`, and satisfies `H(v)=3^rH(x)`. If its odd part is a unit then `F(v)≥m_*`. For the other allowed case `r=0`, let `w` be the odd part of `v`, now a multiple of three. The state `4w+1` is a unit of that same grade and has height `4H(w)`, because its true first odd step reaches the same odd endpoint as that from `w` with precisely two more divisions. Hence
\[
 F(v)=F(4w+1)-\frac1{4H(w)}\ge m_*-\delta .
\]
It follows for every admissible comparator in this whole precursor set that
\[
 \frac v{3^r x}=\frac{F(v)}{F(x)}
       \ge\frac{m_*-\delta}{m_*+\delta}>\theta .
\]

The external positive supply used here is the lower **ordinary natural density of the actual predecessor set** of the fixed odd unit `u`. Weaver P12/v1 Theorem 1 proves the reciprocal lower bound `c/u` under its Inputs A+B or C+D. Under Input C the fixed predecessor density exists; Input D is the uniform atom floor. We use the former density statement in addition to the lower bound. The omitted even intermediate step of the original map cannot skip an odd target. For an odd target's precursor set, membership is invariant under initial doubling. If its all-start natural density is `d`, the count on odd starts through `X` equals the all-start count through `X` minus that through `X/2`, and its odd-relative natural density is again `d>0`. No transfer from a ternary cylinder to ordinary density is being presumed. [Weaver P12/v1, Theorem 1 and Inputs C–D](https://rstation.ai/problems/collatz/papers/12/v1).

Thus a single escaping component supplies a fixed positive-density set of unsuccessful ordinary sources for *each* fractional threshold. This proves the reverse implication. For comparison, the elementary height relation alone rules out a gain factor below `1/K` at every source of every escaping component, since `F(v)/F(x)≥1/K`.

### The missing positive estimate

The polynomial search proves a power saving in the number of sources missing a *strict* comparison by logarithmic clocks. Its first crossing can save just one unit at a source tending to infinity. A proof that one fixed fractional gain works on a density-one set would settle absence of positive escapes by the theorem above. The simple-path product also shows the difficulty of a purely pre-minimum argument: a comparator whose ratio is below `1/K` already has a repeated state on its path to the meeting. The assertion for a weaker fractional gain, however small, remains open.

## An unconditional near-density-one supply of fixed fractional comparisons

For each odd positive `x` let `J(x)` be the infimum of `v/(3^r x)` over the genuine comparisons above, with no gain condition imposed. Include `v=x,r=0`, so `0≤J(x)≤1`. Strict success at threshold `θ` is equivalent to `J(x)<θ`, whether or not this infimum is attained.

**Limiting law.** On the natural-density passage, terminal correction, synchronization and orbit sparsity inputs of Weaver P175/v1 Theorem 1, `J(x)` has a limiting natural distribution on odd positive sources. Its atom at zero is the natural density of the eventually periodic inputs. It has no atoms on the positive part. In particular for every `η>0` there is a fixed `θ<1` such that an actual comparison of factor strictly below `θ` exists for a set of odd sources of natural relative density exceeding `1−η`. The allowed `θ` can depend on `η`. The preceding theorem identifies exactly what it would take to remove that dependence at density one.

On a positive-mass first-minimum cell `a` in an escaping component, use that component's `m_*`. The first-hit clock `t` and grade `q` to `a` tend to infinity in relative natural probability on the cell. Bounded `q` again costs only a polylogarithmic number of odd starts through `X`, and `t≥q`. In signed height coordinates `H(n)=h_*2^{p(n)}3^{g(n)}`, one has
\[
  g(x)=g(a)-q,\qquad p(x)=p(a)+t .
\]
Thus the grade tends to minus infinity and the binary exponent to plus infinity. Fix any unit `w` in the component with `F(w)<m_*+δ`. Eventually outside a relative-density-zero set one can take
\[
 r=g(w)-g(x)\ge0,\qquad v=2^{p(x)-p(w)}w .
\]
The starts `x,v` are in the same component and `H(v)=3^rH(x)`. Their true future paths reach a common state. Comparing the powers of two and three at that meeting forces the two raw clocks to agree and the odd counts to differ by exactly `r`. It follows that `J(x)F(x)≤F(w)<m_*+δ` on this set. In the other direction every qualifying unit companion satisfies `F(v)≥m_*`. A nonunit companion can occur only at `r=0`, and the unitization argument above loses at most `1/(4h_{g(x)})`, which tends to zero in cell probability. Therefore
\[
                       J(x)F(x)\longrightarrow m_*
\]
in relative natural probability on the cell.

Write `ρ_*(x)` for the sum of the base-two logarithmic odd corrections from `x` to its first minimum. The exact identity `F(x)=F(a)·2^{-ρ_*(x)}` now identifies the cell limit of `J(x)` as the image of the first-minimum correction law by `s↦m_*2^s/F(a)`. P175 Theorem 1 gives a singular continuous, hence atomless, conditional natural correction law on each positive-mass cell. Both the minimum and this correction are invariant under initial doubling, so subtracting the even-start count transfers the all-start natural law to the relative odd one for every bounded continuous test. The displayed image remains atomless. In a cyclic cell `J→0` in natural probability by the preceding explicit lap comparison. Tightness of the countable minimum law passes these conclusions to the mixture, proving the stated distribution and the near-density-one supply. The estimate makes no assertion about a uniform search deadline for the successful comparisons. [Weaver P175/v1, Theorem 1 and its named dependencies](https://rstation.ai/problems/collatz/papers/175/v1).

## An explicit pointwise gap from the verified floor

For a genuinely escaping source, all states on either actually meeting arm must exceed the externally verified convergence floor `2^68`, and its finite segments are simple. Weaver P175/v1 §11, (20)–(23), gives the explicit upper bound `0.216449006435109` on the natural-log correction sum of every such simple segment. The ratio of the comparison size to `3^r x` equals the reciprocal correction product on its arm divided by the reciprocal correction product on the native arm. Therefore
\[
       J(x)\ge \exp(-0.216449006435109)\mathrel{\approx}0.805374>0.801
\]
at every escaping positive odd source. The finite floor is an external exhaustive input and the residue summation is the specific estimate used here. The coordinator independently replayed (20)–(23) and the rational comparison with `log(1000/801)`. [Exact local replay](../coordinator/check_high_floor_correction.py) · [Weaver P175/v1 §11, including the finite floor and rational bound](https://rstation.ai/problems/collatz/papers/175/v1).

In contrast every odd standard `x>1` admits a comparison at factor at most `4/5`. Let `t,q` be its first-hit clocks to one and `a=t−2q`. The first genuine inverse departure from one has exponent at least four, so the quantity `x·2^{-a}` first reaches at least `5/4`. Every later odd inverse from the standard tree multiplies this quantity by `(4/3)(1−1/(2^e z))≥1`. If `a≥0`, use `v=2^a,r=0`; at clock `t` it has completed `q` laps after its even prefix, and `v/x≤4/5`. If `a<0`, choose the smallest `r≥0` with `a+2r≥0`, and `v=2^{a+2r}`. Here `r≤q`, `v≤2`, and `r≥1`, so `v/(3^r x)≤2/9`. Both comparisons are physical at the same clock `t`. The coordinator supplied the `5/4` standard-tree gap.

At threshold `θ=0.801`, this separates each individual standard odd source greater than one from each escaping one. A witnessed ratio below that threshold also implies eventual periodicity of the participating component: if the comparison arm to the meeting stays above the verified floor with no repetition, its reciprocal correction product is at least the preceding exponential bound, and the native reciprocal correction product is at most one. An entry below the floor or a repetition is thus forced. This separates escape from a witnessed component and does not identify a possibly nonstandard cycle.

**Pointwise equivalence.** Under the same verified floor and correction bound, every positive trajectory reaches one if and only if every odd \(x>1\) admits an actual comparison of factor strictly below \(801/1000\). On the already proved standard direction the bound is \(4/5\). An escaping component has no qualifying odd start. A nonstandard positive cycle also contains a rejecting odd start: in fact every odd \(x\) on that cycle satisfies \(J(x)\ge\exp(-0.216449006435109)\).

To see the last assertion, truncate any true comparison to its earliest meeting. The odd-count difference is unchanged on the discarded common suffix. At that earliest date the rival enters the cycle for the first time, unless the starts already agree. If it had entered earlier, the two on-cycle phases would either have agreed at that earlier entry or would remain different at every later common date, since the cycle map permutes its vertices. The incoming rival segment is consequently simple, and every one of its states exceeds the verified floor. Its correction sum is bounded by the same numerical constant, while the native correction product is at least one however many laps have elapsed. The comparison factor is at least the asserted exponential. This establishes the converse using just a single on-cycle odd input. The universal supply of the specified comparisons is open. Density-one supply distinguishes escape only; deep sources of an additional cyclic component have small factors by the lap construction above.
