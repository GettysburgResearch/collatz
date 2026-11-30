# The complete moving-target visiting law from the first global minimum

**Source-qualified written theorem.** Let \(w\) be uniform over \([X,2X]\cap\mathbb N\). For each positive integer target \(y\), let \(H_y(x)=\inf\{j\ge0:T^j x=y\}\), with infinity for no hit. Let \(\pi_m\) be the limiting probability that the all-time shortcut minimum is \(m\). Write \(L=\log X\), \(\mu=2/\log(4/3)\), and take the first-minimum Gaussian standard deviation \(\sigma=(\log3)\sqrt\mu/(2(\log2-(\log3)/2))\). Uniformly for every way that \(X,y\to\infty\), and every real deadline \(t\),
\[
 \Pr_X\{H_y(w)\le t\}
  =\sum_{m:H_y(m)<\infty}\pi_m
       \Phi\!\left(\frac{t-\mu L-H_y(m)}{\sigma\sqrt L}\right)+o(1).     \tag{1}
\]
For the unrestricted all-time event, the formula is
\[
 \Pr_X\{H_y(w)<\infty\}
                 =\sum_{m:H_y(m)<\infty}\pi_m+o(1).                    \tag{2}
\]
The errors are uniform in \(t\) for (1) and require no relationship between the target height and the source octave. The right sides involve the *actual* forward orbits of minima. They need not be effectively computable. These formulas identify the possible large visiting mass; they do not prove its disappearance.

Suppose an actual positive orbit \(y_j=T^j b\) escapes. Let \(\pi(\mathcal C)\) be the ordinary probability mass of its component, the set of sources whose future meets the ray. Then for **any** \(j=j(X)\to\infty\),
\[
 \sup_{s\in\mathbb R}\left|
   \Pr_X\{H_{y_j}(w)\le\mu L+j+s\sqrt L\}
                 -\pi(\mathcal C)\Phi(s/\sigma)\right|\longrightarrow0.
                                                                         \tag{3}
\]
The full visiting probability tends to \(\pi(\mathcal C)\). In particular delaying the clock by the actual index \(j\) allows even extremely remote points on a hypothetical escaping orbit to retain that same ordinary mass.

## Vanishing of the preminimum atom, uniformly in the input octave

Write \(m=m(w)\) and let \(\tau\) be its first date. We claim
\[
    \lim_{R\to\infty}\limsup_{X\to\infty}\sup_{y\ge R}
       \Pr_X\{y\text{ occurs at or before }\tau\}=0.                   \tag{4}
\]
The outside input is the first-hit inverse ray law in [Weaver, Paper 175, §6, including the ray identification and cylinder information exponent](https://rstation.ai/problems/collatz/papers/175). It supplies the conditional limiting odd inverse path law on each positive-mass minimum cell, with almost-sure positive cylinder information rate \(\log(4/3)\). Hence this law is atomless. Its terminal-word events have natural densities for the ordinary sources (invariance under initial halvings above a fixed height also gives the ordinary and odd versions of the fixed suffix law). Taking differences of natural counts gives the octave version. The proof uses these outside statements, not a local kernel check.

Insert the raw halvings in each odd inverse gap. Infinite sequences of finite positive odd gaps have unique expanded raw rays, so their law remains atomless. For clarity, for a fixed depth \(k\), finite-source raw suffixes have the claimed limiting law: specifying the first \(k\) complete odd gaps determines at least \(k\) raw symbols. Each odd-prefix mass converges, and the countable limiting masses sum to the full minimum-cell mass. Approximating by a finite collection with arbitrarily large total mass proves convergence of every fixed raw-cylinder probability. This also pays for sources with too few odd departures to expose those gaps.

On this binary, finitely branching raw tree the greatest depth-\(k\) cylinder mass tends to zero for any atomless probability measure. Otherwise a nested subsequence of the ancestral prefixes of cylinders of mass at least \(\epsilon\) defines one ray with mass at least \(\epsilon\), by continuity from above. Fix a desired error. By tightness truncate to finitely many minimum labels, retaining positive-mass cells; omitted mass is small in both the limit and every sufficiently large octave. Choose one fixed \(k\) making every retained cell's depth-\(k\) atom small, then take \(X\) large enough for all their finitely many empirical masses.

If \(y\) occurs on the prefix to the first minimum \(m\), then the deterministic forward orbit of \(y\) first reaches \(m\) after \(H_m(y)\) ticks. If that length is at least \(k\), the raw suffix of length \(k\) at \(m\) is forced by \(y\). Otherwise \(y\) belongs to the finite inverse tree of depth \(k\) at one of the finitely many retained minima. Hence this latter case is impossible for all sufficiently large \(y\). The former has at most the chosen maximum raw-cylinder mass on each retained cell. Weighting by their cell probabilities and letting the error decrease proves (4); the bound is on the maximum probability of a *single specified* target, not on the probability of a union of all high targets.

## The remaining visit is on the deterministic continuation

Except on the event in (4), a hit of \(y\) occurs precisely at \(\tau+H_y(m(w))\) when that latter term is finite. The true minimum distribution on an octave converges in total variation to \(\pi\): its individual atoms converge and \(\sum_m\pi_m=1\). Thus this identity already proves (2).

The [ordinary Gaussian first-minimum clock, independent of its label](MEAN_PARITY_IN_A_FIXED_DIFFUSIVE_WINDOW.md), gives, for every fixed positive-mass \(m\), convergence of the conditional distribution function of \((\tau-\mu L)/\sqrt L\) to \(s\mapsto\Phi(s/\sigma)\). This convergence is uniform in the threshold since the limit is a continuous distribution function. On finitely many retained labels one can consequently substitute all the moving thresholds \((t-\mu L-H_y(m))/\sqrt L\) simultaneously, with zero contribution when the hit is absent. Tightness controls the omitted labels uniformly in \(y,t\). Together with (4) this proves (1).

On one escaping component, for each fixed integer \(m\) in it there are fixed dates \(i_m,j_m\) such that \(T^{i_m}m=y_{j_m}\). Since the ray has distinct states, \(H_{y_j}(m)=j+i_m-j_m\) for every sufficiently large \(j\) (any hits in the finite initial prefix are eventually excluded). Other components never visit any \(y_j\). The sum of \(\pi_m\) over the labels in the component is its ordinary mass, by the total variation minimum law. On a fixed finite truncation the shifts \((i_m-j_m)/\sqrt L\) vanish uniformly, including inside the Gaussian distribution functions at all \(s\). Removing the truncation proves (3).

**Priority and scope.** Weaver already proved that decay of the limiting visiting densities through nonperiodic odd units is equivalent to the absence of divergent orbits, along with a power-ceiling comparison to polynomial orbit heights. [Paper 105 v2, §4](https://rstation.ai/problems/collatz/papers/105/v2). The [PR225 first-entry versus full-cone theorem](https://github.com/GettysburgResearch/collatz/blob/def68702d650c69f778c8e043defcf243273691f/research/astra-open-range-20261130/explorer_c/FIRST_LANDING_VERSUS_FULL_CONE.md) gives large discrepancies even within the standard basin. Equations (1)–(3) concern simultaneous moving heights, the whole first-visit distribution and the ordinary mass attached to each actual forward continuation. A universal vanishing upper bound on the latter contribution remains open.
