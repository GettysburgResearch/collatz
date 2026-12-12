# A uniform bound for every stopping set

**Proposed written consequence of [EXACT](EXACT.md), using the same inputs.** The bound is uniform over singleton and infinite stopping sets. It concerns one stopping rule at a time.

Use the positive shortcut map of [COVER](COVER.md), let S be any set of positive integers, and take paths to the first visit to S, including the length-zero case. On missing S include the entire path if simple, and otherwise omit the source. Let \(K(S)\) be the closure of their normalized corrections
\[
                     1-\prod_{x\ {\rm odd\ departure}}\frac{3x}{3x+1}.
\]
Then with \(h(r)=r\sqrt{\log(1/r)\,\log\log\log(1/r)}\),
\[
                             \sup_S\mathcal H^h(K(S))<\infty .        \tag{1}
\]
In particular [COVER's zero-measure bound](COVER.md) continues to hold for every fixed S for all gauges that are little-oh of h. The supremum in (1) is over measures of individual sets, not the measure of a union. We also give a bound on each Borel subset by a measure on inverse rays.

## Projection of arbitrary subsets of the inverse tree

Take a nonperiodic odd unit m. Use the space of infinite ordinary odd inverse rays from m with the probability \(Q_m\) in DENSITY. A cylinder through x has probability \(d(x)/d(m)\) and all its continuations project into
\[
                      R_x+(1-R_x)K_x
\]
under the map \(\pi_m\) to the limiting normalized correction. This follows by product concatenation. An infinite ray has only unit states. The coefficient belongs to \((0,1]\). Consequently the upper bound of [EXACT (1)](EXACT.md) gives, for every Borel subset A of rays,
\[
                  \mathcal H^h(\pi_m A)\le C d(m) Q_m(A).            \tag{2}
\]
Indeed the indicated image of each cylinder has cost at most \(C d(x)\), since scaling down does not increase Hausdorff measure for this gauge. Use an open superset of A with probability arbitrarily close to \(Q_m(A)\) and write it as a countable disjoint union of cylinders by selecting shortest prefixes. The probability is regular on this closed subspace of a countable product of discrete spaces. The projection is Borel as a limit of finite-prefix functions. Formula (2) concerns outer measure, so no separate measurability of the image is required. This proof does not need injectivity on atypical rays.

## Splitting according to a minimum before the periodic suffix

Classify each included path by its least **nonperiodic odd departure** m, when one exists. From m the remaining path is prescribed by S, whether finite or infinite. Denote its correction by \(r_m\). Only use m actually occurring in the classification. They are outside S, and no smaller nonperiodic odd departure occurs in that prescribed suffix. If \(3\mid m\), its only arriving sources are dyadic multiples, with zero prefix correction. Such m contribute countably many individual values.

For a unit m let \(C_m\) consist of all inverse rays from m on which every earlier state in forward order is outside S and every earlier odd state is strictly greater than m. The S restriction includes the intermediate even states of the gaps. These are closed conditions on successive finite prefixes. Put
\[
           \psi_m(\omega)=r_m+(1-r_m)\pi_m(\omega).
\]
Up to a countable set, the entire \(K(S)\) is contained in the union of the \(\psi_m(C_m)\).

To prove this, take a convergent sequence of path corrections. When m does not occur or tends to infinity, the prefix through all nonperiodic odd departures has negligible correction, by the simple-path reciprocal estimate in DENSITY. A remaining periodic part lies on one cycle and is simple. If its minimum odd departure tends to infinity it too has negligible correction. Otherwise pass to a fixed periodic departure. Its finite cycle has only finitely many simple segments, so we get at most countably many possibilities including zero.

In the remaining case pass to a fixed m. Its suffix is fixed. In the prefix ending at m, drop initial even halvings. Bounded odd depth gives just countably many values and their countable set of possible limits: at any fixed step a reverse gap tending to infinity gives an inverse state tending to infinity, after which any bounded number of further odd ancestors still tend to infinity by \(X_{i+1}\ge X_i/3\). We spell out also the unbounded-depth case. Extract reverse gaps successively. At each step take either a fixed gap or one tending to infinity. If a gap tends to infinity, **all** more remote odd ancestors on these prefixes have minimum tending to infinity. Otherwise one fixed bounded state would recur on a subsequence, and its unique finite forward path to the nonperiodic m could not contain the varying gap. The reciprocal tail again leaves just a finite-prefix correction in the limit. If all gaps stabilize, pass diagonally to the corresponding infinite inverse ray, necessarily in \(C_m\). The finite-prefix corrections converge to its projection uniformly in all possible extensions by the tail argument in DENSITY, since bounded ancestors have bounded depth at m. This proves the asserted covering statement.

## The sum of the retained probabilities

We have
\[
                          \sum_m d(m)Q_m(C_m)\le1                  \tag{3}
\]
over the retained unit anchors. For any finite subset of those anchors, fix N strictly greater than the odd distance between any two comparable ones on the untruncated forward map. Test starts hitting m with at least N odd departures before that hit, retaining the constraints defining \(C_m\) only on the first N inverse gaps. This event has natural density \(d(m)\) times the corresponding finite-prefix probability by the inverse law in DENSITY. The depth-N distribution converges in total variation, and the starts with fewer than N odd departures have density zero.

These events are disjoint within the chosen finite subset. If the same start visits m and then a different anchor n, the test at n sees m and all steps between them. It forces \(m>n\) and no intermediate visit to S. But then the prescribed path from m has the smaller nonperiodic odd departure n, since neither anchor belongs to S. This contradicts the definition of the retained m. Summing the finite densities bounds the sum by one, and the full constraints only decrease each summand. Exhaust the anchors to prove (3).

Thus for any Borel set F on the line,
\[
        \mathcal H^h(F\cap K(S))\le
              C\sum_m d(m)Q_m(C_m\cap\{\psi_m\in F\}) .
\]
This follows by (2), the Lipschitz suffix maps and the countable exception. Taking the whole line proves (1). The proof makes no assumptions on whether any positive escape or additional cycle exists.

