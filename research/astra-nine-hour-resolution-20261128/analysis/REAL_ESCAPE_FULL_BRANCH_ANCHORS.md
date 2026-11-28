# Full central histories of the real map eventually shadow one integer orbit

Use the real map, the high unit cells and the central full branches of REAL_ESCAPE_REQUIRES_MICROSCOPIC_RETURNS.md. The latter file and REAL_CELL_ENTRANCE.md prove, for the actual survival set

    S_R={x : f^k(x)≥R at every k≥0},    sup_(j≥R) |I_j ∩ S_R| ≤ C R^(−b).

All cell indices below are at least R, a sufficiently large fixed integer. Endpoints and their countably many inverse images may be removed.

**Claim.** Among real orbits escaping to infinity, almost every one satisfies at least one of these alternatives.

1. There are a date K and a positive integer m such that |f^(K+k)(x)−T^k(m)|<1 for every k≥0. Necessarily the corresponding ordinary integer orbit escapes.
2. Infinitely often the real trajectory is in the discarded collar just left of a high even integer m. Its next value is in [T(m)−C/m,T(m)].

Thus in the absence of an escaping ordinary integer, almost every escaping real trajectory must visit this particular one-sided critical source infinitely often. These are the critical minima of the positive real map. The corresponding critical maxima have a different exact implication.

## A nested-cylinder observation

Fix one starting cell. A finite history using only complete central branches is a starting interval, on which the iterate is a diffeomorphism onto its specified final unit cell. Suppose a point in the infinite all-high, all-full event has infinitely many dates k at which the conditional fraction of S_R in its full-history starting interval is at most a fixed θ<1. Such points form a null set. Indeed, at a Lebesgue density point of that event, if the nested intervals shrink to a point, the proportions of S_R tend to one. If their lengths tend to ℓ>0, the interior of their intersection has length ℓ and follows exactly the same all-high cell itinerary, so lies in S_R. Since the interval lengths tend to ℓ, the corresponding proportions again tend to one. The argument also applies to any measurable subset of the all-high, all-full event for which the stated good dates occur.

At every interior transition the three-cell Schwarzian argument in the microscopic-return note bounds that fraction by 4C R^(−b). Thus almost every infinite high full itinerary has finitely many interior transitions, without any derivative lower bound along the selected point.

## A change of integer anchor resets the distortion

An extreme full transition chooses the unit output cell adjacent to one endpoint T(m) of the full central image, where m is an endpoint of the input cell. Call m the anchor of that transition, irrespective of whether its actual domain endpoint is m itself or the nearby central level crossing at height T(m). Take two consecutive extreme transitions. The anchor of the latter transition is either T(m) or the opposite endpoint of the current output cell. Call the latter case a switch.

The following local estimates hold for every extreme branch with anchor m. Orient output distance s from its anchor image T(m), with 0<s<1. Orient input distance u into the starting unit cell from m, and let u₀≥0 be the crossing where the central branch first reaches the integer level T(m). If the input cell is even, u₀=0. If it is odd, u₀=O(1/m). On the portion 0≤s≤1 one has uniformly

    u−u₀ ≍ (sqrt(1+m s)−1)/m,    |du/ds| ≍ (1+m s)^(−1/2).             (1)

Here are details covering both extremal anchors. If B(u) denotes the signed distance into the central image, B(0)=0 and B′(0) equals +λ_m on an even input cell and −λ_m on an odd input cell, where λ_m is 1/2 or 3/2. The explicit formula for f″ shows B″(u) is between cm and Cm on 0≤u≤1/8, with absolute positive constants: at the left or right end, the orientation makes the leading cosine term positive in both cases. On an odd cell B has a second zero u₀, with u₀≍1/m. Moreover B′(u₀)≍1: if z is its intervening minimum then z≍1/m and −B(z)≍1/m by convexity and the curvature bounds, whence u₀−z≍1/m and B′(u₀)≍1. On an even cell B′(u₀)=λ_m. Integrating curvature gives B′(u₀+d)≍1+m d and B(u₀+d)≍d+m d² until it reaches 1; that happens inside u<1/8 for large m. These facts imply (1), including its derivative assertion. In particular the selected starting interval has length comparable to m^(−1/2), and the pushforward of uniform probability on that short interval has density ≤C/sqrt(s) on its unit output cell.

Consider the entire inverse history through the **first** extremal transition of the pair. It is defined on the selected unit cell and at least its next two neighbors directed away from the anchor image: the last monotone central branch covers all three inside its image; its inverse stays in the one prescribed input cell, where all earlier inverses are defined. By the Schwarzian chain rule, its inverse absolute derivative to power −1/2 is positive concave on the extended interval. In the switch case the source strip selected by the **second** transition lies in the far quarter of the first output unit cell, by (1). In coordinates measured away from the first anchor, this is [3/4,1] inside [0,3]. Positive concavity gives an absolute ratio bound for derivative values on this strip, independent of history length. For example the two distances to the ends are ≥3/4 there and the secant bounds give a ratio ≤2 for the concave function, hence ≤4 for the inverse absolute derivative.

The conditional density in the second output cell of uniform measure on the whole two-step-extended starting history is therefore at most C/sqrt(s): the preceding inverse derivative is comparable throughout the short selected strip, and the last inverse satisfies (1), normalized by the strip length. A measurable subset of that output cell of length q consequently receives mass at most 2C sqrt(q), by integrating the decreasing rearrangement. In particular the conditional S_R fraction at a switch is at most C′ R^(−b/2), uniformly below one for large R. By the nested-cylinder observation, almost every infinite high full itinerary has finitely many switches as well as finitely many interior transitions. After its last one, the chosen anchors satisfy m_(i+1)=T(m_i) exactly, and its successive real points lie within one of those same integer sites. This proves alternative 1 for eventually full histories.

## The two partial collars

At an odd input cell's left endpoint m, an odd integer, the discarded collar maps into [T(m),f(c_m)], where c_m is its unique nearby critical maximum. Lygeros–Rozier Lemmas 2.1 and 2.2 give c_m∈J_m and f(J_m)⊆J_(T(m)), with J_m=[m,m+7/(2π²m)]. Thus the **whole image** of this collar already lies in J_(T(m)); some of its source need not lie in J_m. Every future image stays within the successive actual J intervals. A visit to such a collar by an escaping orbit supplies alternative 1 directly.

At the right endpoint m of that same odd cell, m is even. The discarded collar maps into [f(c_m),T(m)] with c_m the nearby local minimum, and its length in target or source is O(1/m) by the Taylor formula at m. If it is visited only finitely often, either a left-end maximum sends the orbit into a right-sided J interval or all sufficiently late steps are full. Countably many starting times are harmless since f is Lebesgue nonsingular. This completes the claim.

[Lygeros–Rozier, Lemmas 2.1 and 2.2, with their own even-critical numerical qualifications in §3](https://www.eiris.it/ratio_numeri/ratio_26_2014/RM_26_5.pdf)
