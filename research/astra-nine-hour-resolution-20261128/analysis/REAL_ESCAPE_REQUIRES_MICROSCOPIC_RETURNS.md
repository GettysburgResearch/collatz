# Almost every escaping real orbit revisits microscopic integer neighborhoods

Let f(x)=x+¼−(x/2+¼)cos(πx) on the positive real half-line. There are absolute constants C,R₀ such that, for every integer R≥R₀, the set of real x satisfying, at all forward dates,

    f^k(x)≥R and |f^k(x)−m|>C/m for every positive integer m

has Lebesgue measure zero. In particular almost every x with f^k(x)→∞ enters the two-sided union of intervals [m−C/m,m+C/m] infinitely often. The exceptional set is one Lebesgue-null set on the half-line. This is an ordinary deterministic-orbit statement. No uniform distribution of phases is assumed.

## Genuine downward entrance from a full cell

Write I_n=(n,n+1). Let S_R be the set of real starts whose entire forward orbit stays at or above R. The exact lower kernel in REAL_CELL_ENTRANCE.md yields

    sup_{n≥R} |I_n ∩ S_R| ≤ C₁ R^(−b)                                  (1)

for large integers R, with b>0 absolute. In detail use the normalized kernel Q, stop at the first index i≤R/2, and retain each transition with its original row mass. Negative log drift gives almost-sure entrance and the inverse-moment telescope bounds the probability of losing a transition beforehand by C₁R^(−b). A retained history represents a true lower submeasure on the successive full cells. Equivalently, the actual eventual-hit fractions for [0,R) satisfy the lower-kernel inequality until i≤R/2, where those fractions equal one for R>2. This proves (1). It does not assert almost-sure return from the full cell by itself.

## Full branches and distortion

On every high even cell f is strictly increasing from T(n) to T(n+1), both integers. On every high odd cell there is a central decreasing interval which maps exactly onto the interval with the same two integer endpoints. The omitted parts are two collars of length O(1/n) at its ends. To check this directly, put A=x/2+¼. Then f'=1−½cos(πx)+πA sin(πx) and f''=π sin(πx)+π²A cos(πx). On an odd cell the derivative is strictly negative outside fixed C₂/n end strips. It decreases strictly in an initial quarter and increases strictly in a final quarter for large n. For m integral and |u|≤½ the exact formula is

    f(m+u)−T(m) = λ_m u + (−1)^m ((m+u)/2+¼) (1−cos(πu)),

with λ_even=½ and λ_odd=3/2. At u=C₂/n on the left of the odd cell the value has fallen below T(n), while near its right end at x=n+1−C₂/n it lies above T(n+1), for large fixed C₂. Since the derivative at each integer is positive, the central branch has the two required level crossings. Its discarded collars fit inside the microscopic union after increasing C. Each retained monotone interval partitions into full branches mapping diffeomorphically onto complete unit cells. Boundary points and their preimages form a countable null set.

The global negative Schwarzian assertion on the positive half-line, at noncritical points, is recorded in Lygeros–Rozier §2, equation (2.3), attributing it to Chamberland. Only high intervals are needed here. Directly, f'''=(3π²/2)cos(πx)−π³A sin(πx), and

    f'f'''−(3/2)(f'')²
      =−π⁴A²(sin²(πx)+(3/2)cos²(πx))+O(A+1)<0

uniformly for large x. The Schwarzian of a composition of these monotone branches is negative by its chain rule. [Lygeros–Rozier, §2, equations (2.1)–(2.3)](https://www.eiris.it/ratio_numeri/ratio_26_2014/RM_26_5.pdf)

Call a transition interior if the last monotone interval's image contains both unit neighbors of its selected output cell. At any such transition, the inverse of the **entire full-branch history** extends to the interval consisting of that output cell and its two neighbors. Indeed the last inverse maps the extended interval inside the previous single cell, and each earlier inverse was defined on its whole prescribed output cell. If F is this inverse, its Schwarzian is positive. Thus |F'|^(−1/2) is positive concave, by twice differentiating. For a positive concave function on (j−1,j+2), any two values on (j,j+1) have ratio at most two, by the secant inequalities with the endpoints. Hence |F'| has ratio at most four throughout the selected output cell. This distortion estimate costs no factors for the number of preceding transitions.

Finally, for x in a high cell at distance d from the nearest integer m one has |f'(x)|≥2πA d−3/2. Choose C above large enough that |f'|≥Λ>4 at every such x outside all the C/m neighborhoods.

## The two itinerary cases

Fix large R with 4C₁R^(−b)<1 and let B_R be the set in the statement. A point of B_R follows full branches at every step. If a Lebesgue density point x of B_R has infinitely many interior transitions, take its intervals of full starting histories through those dates k. At each selected date the distortion bound and |(f^k)'(x)|≥Λ^k imply that the initial interval has length at most 4Λ^(−k). The fraction of that interval lying in B_R is at most four times the fraction of S_R in its current output cell, by change of variables. This is less than one uniformly by (1), contradicting density at x. The Lebesgue density theorem applies to arbitrary shrinking intervals containing the point on the line.

If instead there are only finitely many interior transitions, start after the last of them. From any fixed current cell there are at most two noninterior complete output cells, the two touching the ends of the full image. There are therefore at most 2^k possible full histories of k consecutive noninterior steps. In each monotone history, restrict to points avoiding every microscopic neighborhood before the k-th image. The derivative of its k-step iterate has absolute value at least Λ^k on this restricted set, while its whole image is contained in a unit interval. Change of variables bounds its measure by Λ^(−k). Summing the histories and taking k→∞ proves the finite-interior alternative has measure zero. Countably many initial dates and cells cause no loss, since a nonconstant real analytic map is nonsingular for Lebesgue measure. This completes the proof.

For an orbit tending to infinity while visiting the tubes finitely often, some forward iterate would belong to B_R. Countable nonsingular pullback proves the asserted infinite-return conclusion. Each high tube entrance also supplies a growing initial shadow window: writing v=m|x−m|, the displayed Taylor formula gives v_next≤K(v+v²) at the true integer image as long as its deviation is below ½. Along t steps the integer heights are at least m/2^t. Starting from v≤C, this implies true nearest-integer shadowing, for example for all t≤½log₂log m for sufficiently large m, with a uniform choice of onset.

Lygeros–Rozier's narrower, right-sided J_m=[m,m+7/(2π²m)] remains forward invariant along the corresponding integer orbit. If an integer escapes its entire J_m therefore escapes, consistently with the microscopic returns here. The present proof leaves unresolved the Lebesgue mass of escaping real orbits that make these returns. It does not establish boundedness of every real or integer orbit, or exclude an additional integer cycle.
