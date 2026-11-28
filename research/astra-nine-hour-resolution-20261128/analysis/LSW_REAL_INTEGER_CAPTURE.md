# Almost every start in [1,∞) of the Letherman–Schleicher–Wood map shadows an ordinary integer orbit

This statement concerns the h=0 entire map of Letherman, Schleicher and Wood, restricted to [1,∞). Write

    G(x)=x+1/4−(x/2+1/4)cos(πx)+(1/2−cos(πx))sin(πx)/π.

It agrees with the ordinary shortcut T at positive integers. Almost every real x≥1 eventually enters a trapping neighborhood of a positive integer m. From that entrance the normalized error (1+T^k m)|G^k(x_enter)−T^k m| tends to zero doubly exponentially. Thus almost-everywhere absorption of [1,∞) into the real basin of {1,2} is equivalent to the full ordinary Collatz conjecture. Positive Lebesgue measure of the escaping set in [1,∞) is equivalent to existence of an escaping ordinary integer. The classification below does not decide which ordinary components exist.

The authors' original complex-dynamical result puts every integer in the Fatou set, and an integer that fails to become periodic in a wandering domain. Our target is Lebesgue-almost-every real source for their explicit map. This differs from Chamberland's map, whose derivatives at integers are positive. [Letherman, Schleicher and Wood, Experimental Mathematics 8 (1999), 241–251](https://doi.org/10.1080/10586458.1999.10504402) · [Schleicher, Dynamics of Entire Functions, Question 8.12 and Remark 8.13, pp. 333–334, full text](https://www.math.stonybrook.edu/~bishop/classes/math627.S13/DynamicsEntireOverview.pdf)

## Full cells, microscopic capture, and positive probability in every cell

Let I_n=(n,n+1), n≥1. Direct differentiation gives

    G′(x)=sin(πx) B(x),       B(x)=π(x/2+1/4)+2sin(πx)>0  for x≥1.

Each whole unit cell is monotone, mapping onto the interval between the integers T(n),T(n+1). Its image has length D_n=n+2 for even n and n for odd n. A full branch is the preimage inside one cell of a complete open unit output cell. Points on branch boundaries and their countably many preimages may be dropped. For complex |z|≤1/2 the derivative formula and integration give

    |G(m+z)−T(m)| ≤ C(1+m)|z|².

Since 1+T(m)≤2(1+m), there is a fixed K for which the normalized deviation v=(1+m)|z| obeys v_next≤K v². Choose 0<a<min(1/4,1/(2K)). The complex disks |z|<a/(1+m) track the exact next integer at every step, with v_k≤K^(−1)(K v_0)^(2^k). Let A be the points of [1,∞) eventually entering one of these disks. A is completely invariant since the union of the disks is forward invariant. A captured real point follows only extreme full branches anchored at the corresponding true integers after its capture, apart from the discarded countable boundaries.

There is an absolute η>0 such that |A∩I_j|≥η for **every** j≥1. To see this, REAL_CELL_ENTRANCE.md, equations (3)–(4), applies verbatim at high cells: G differs from Chamberland's map by a uniformly bounded function with uniformly bounded first two derivatives. Thus after normalization the same C¹ comparison to R_n(t)=1−(−1)^n cos(πt)/2 has O(n^−1) error; the trimmed inverse-derivative bound and physical curvature bound carry over. Its normalized exact lower kernel has a negative log drift and a positive negative-moment drift. Stop at a sufficiently large fixed integer threshold M, as in the earlier note. The chain reaches a cell j∈[M/2−1,M] almost surely and retains mass at least 1−O(M^−b)>1/2 through the true lower kernel. Each of these finitely many cells contains a positive-length integer disk segment. Applying the backward inequality for A gives the asserted η uniformly above M, and taking the minimum over the remaining finite cells handles every source. The same argument with one prescribed high target, as in the earlier note, gives positive limiting high-cell mass to the captured basin of every fixed ordinary component (use a dyadic ancestor in the component).

## Schwarzian and the two kinds of refreshed full histories

At every noninteger x≥2, G has negative Schwarzian. Indeed write w=log|G′|=log|sin(πx)|+log B. Its first summand has second derivative −π²/sin²(πx). If sin(πx)≥0, B″≤0. If sin(πx)<0 on this range, x≥3 and B≥7π/4−2>2, so (log B)″≤2π²|sin(πx)|/B<π². Thus w″<0 and SG=w″−(w′)²/2<0.

Consider a full history whose input cells all have index ≥2. At an interior transition the two neighboring unit cells are also inside the last monotone image. The entire history inverse extends to those two cells, since the last inverse stays in its designated input cell and all preceding inverses are defined on their whole output cells. As in REAL_ESCAPE_FULL_BRANCH_ANCHORS.md, the inverse has positive Schwarzian, and its absolute derivative to power −1/2 is positive concave on this three-cell extension. The conditional output density of normalized length on the full starting cylinder is therefore between 1/4 and 4. Consequently a fraction at least η/4 of that starting cylinder belongs to A.

At either extreme output cell of one transition let m be its input integer anchor. Let u≥0 be distance from that anchor into the input cell and s(u) the positive output distance from T(m). For all input cells n≥2, the portion 0≤s≤1 satisfies the uniform bounds

    u≤5/12,     c(m+1)≤s″(u)≤C(m+1).                                 (1)

Here is an elementary verification. On either oriented edge,

    s′(u)=sin(πu)[b_0+αu+βsin(πu)],     b_0=π(m/2+1/4),
    α=+π/2 at the left endpoint, −π/2 at the right,
    β=+2 on an even input cell, −2 on an odd input cell.

Put v=5/12. On an even input cell b_0+αu≥5π/4; at v the integral of s′ is at least (5/4)(1−cos πv)+v−1/(4π)>1. On an odd cell at its left endpoint, the lowest possible b_0 is 7π/4. A lower bound at v is (7/4)(1−cos πv)−v cos(πv)/2+sin(πv)/(2π)−v+1/(4π)>1. On an odd cell at its right endpoint b_0+αu≥2π for 0≤u≤v, giving the lower bound 2(1−cos πv)−v+1/(4π)>1. Hence the branch reaches s=1 before v. Differentiating s′ gives

    s″=πcos(πu)[b_0+αu+2βsin(πu)]+αsin(πu).

For even cells this is positive uniformly, since πcos(5π/12)(5π/4)>π/2. For odd left ends use b_0+αu≥7π/4>4 and α>0. For odd right ends use πcos(5π/12)(2π−4)>π/2. At high m its leading term has size comparable to m uniformly on [0,v], so the stated positive lower and upper bounds hold for all m. This proves (1).

In particular s≍(m+1)u², s′≍(m+1)u, and the inverse density after normalization on this extremal source branch is bounded below by c/sqrt(s) and above by C/sqrt(s) for 0<s<1. If two successive transitions are extreme and the second anchor differs from the image of the first anchor, call this a switch. As D_n≥3 for n≥2, the first history inverse extends from its selected unit output cell to two neighbors directed away from its anchor image. Its inverse absolute derivative has bounded ratio on the opposite source strip of the second transition: in coordinates away from the first anchor this lies in [7/12,1] inside [0,3], by (1) and positive concavity as above. The conditional output density after the switch is therefore bounded below by an absolute constant on the entire newest cell. A fraction at least cη of the whole starting cylinder then belongs to A.

A real orbit remaining in cells indexed ≥2 with infinitely many interiors or switches cannot meet that condition on a positive-measure subset outside A. Indeed, at these dates the fraction outside A in its nested full-history cylinders is bounded away from one. At a density point outside A this is impossible if the cylinder lengths shrink to zero. If their lengths tend to a positive limit, the interior of their intersection follows the same infinite itinerary; its infinitely many refreshed dates exclude any captured point because capture eventually aligns all of its extreme anchors. The outside-A fractions then tend to one again. This proves that only eventual alignment needs further treatment.

## Persistent alignment and the first cell

After the last interior or switch, a full-history tail in cells n≥2 is uniquely specified by its first cell and chosen anchor. All successive anchors are its true integer images. Two points on this same aligned history at initial distances 0<u<v from the anchor have their distance ratio separated at each step. Indeed (1) and integration give

    u s′(u)−s(u)=∫_0^u t s″(t) dt ≥ c(m+1)u²/2,
    s(u)≤C(m+1)u²/2,      so   d log s(u)/d log u ≥ κ=1+c/C>1.

Thus the smaller orbit's deviation at step k is at most (u/v)^(κ^k), since the larger orbit stays within one of its own successive anchors. Those integer heights plus one grow by at most a factor two per step. The smaller point therefore enters a trapping disk. For each aligned history, at most its farthest surviving point can fail capture. There are countably many initial cells, anchors and possible entry times, and G is nonsingular. This accounts for all tails avoiding I_1.

The remaining first cell maps decreasingly onto itself. For H=G²−id the accompanying exact-integer interval checker proves H′<0 on [1,1.05] and [1.95,2], H<0 on [1.05,1.45], H′>0 on [1.45,1.63], and H>0 on [1.63,1.95]. The checker uses outward-rounded fixed-point arithmetic, Machin's identity with alternating remainders, and Taylor polynomials with rational remainder bounds. As H(1)=H(2)=0, there is exactly one interior fixed point of G². The unique fixed point of decreasing G is that point. Iterates of increasing G² move monotonically toward 1 on its left and 2 on its right. Hence all other points in I_1 eventually enter a trapping disk. Countably many pullbacks of the interior fixed point are negligible. This completes the almost-everywhere theorem on [1,∞).

Every captured real point lies in the complex Fatou set: a complex neighborhood of its first capture tracks the same integer orbit uniformly by the disk estimate. An integer orbit either enters a finite cycle or escapes to infinity, giving normality in either case. In particular the intersection of the Julia set with [1,∞) has one-dimensional Lebesgue measure zero. The interval [1,∞) can still meet uncountable exceptional sets. The proof admits any number of ordinary orbit components, each possessing its positive-measure captured basin. It gives no argument forcing all this mass into the component of 1.

For the positive-integer part of Schleicher's Question 8.12 the converse implication follows as well. If a complex wandering domain W meets [1,∞), its open real slice contains an interval meeting the full-measure capture event. For any captured point therein, some image of W therefore meets the trapping disk of an actual positive integer m, hence lies in the Fatou component containing m. If m were eventually periodic, that component would be eventually periodic because m's cycle is superattracting. This contradicts wandering. Thus a wandering component meeting [1,∞) implies an escaping positive integer. The converse is the original authors' wandering-domain theorem for the escaping integer itself. This equivalence does not address wandering domains disjoint from [1,∞) or establish their absence. All absorption and measure assertions here have the same [1,∞) source domain; G also fixes 0 with G′(0)=0.

There is also a single countably additive high-cell law on the set of actual ordinary components. Assign a captured point the component of any integer that it shadows after capture. If two integers were eligible at different dates, their later ordinary sites would be at distance tending to zero, so they coalesce and define the same component. This label is invariant. Each union of component labels therefore gives an invariant measurable event, using the same convention on the null set of uncaptured points. The high-cell oscillation bound from REAL_CELL_ENTRANCE.md applies uniformly to all such unions, with the same C¹ comparison for G established above. Consequently the probability vectors of these labels on I_n form a Cauchy sequence in total variation as n→∞. Completeness of ℓ¹ on the countable component set gives a probability limit, and the fixed-target minorization above gives every existing component positive limiting mass. The resulting law is a real-source distribution and its support can have multiple ordinary components.
