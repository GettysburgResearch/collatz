# Unbounded clock or grade error at every ordinary terminal corner

**PROPOSED.** Let T denote the positive shortcut map, and q_t count odd departures through t ticks. Fix a positive integer b and an integer c≥−1. At exponents e with y=3^e b+c>0 consider *any* ordinary meeting T^u(b)=T^v(y). Write k=v−u and l=e+q_v(y)−q_u(b). For every fixed D, only finitely many e can have a meeting with |k|+|l|≤D. This permits unrelated clocks and arbitrarily delayed meetings. For a cyclic component the required cost is linear in e. The conclusion applies also when c ranges over any bounded subset of integers at least −1.

The [tripling-tower theorem](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/TRIPLING_TOWER_MERGERS.md) already proves finiteness of each exact adjusted class on the unshifted tower. Here ordinary height gives the stronger statement with both errors bounded, with additive offsets including −1, and with a sharp growth scale on cycles. The analysis concerns certificates for opposite marks. It does not decide whether an unadjusted merger exists.

## The standard component

For x reaching 1, let t_x be its first raw visit and a_x its odd count there. Set d_x=t_x−2a_x. Each odd step is at most a doubling, and each even step is exactly a halving. Thus x≥2^d_x. The potential d_x decreases by 1 on an even step and increases by 1 on an odd step; these identities also hold on the cycle 1,2. Any meeting therefore gives

    d_y = d_b + k + 2(e−l),
    2l−k ≥ 2e−log₂ y+d_b.

The lower bound is (2−log₂ 3)e+O_b,c(1). The exact minimum possible y over all *unrestricted positive y* with a same-clock, exactly adjusted meeting at formal grade e is 2^(2e+d_b) whenever that exponent is nonnegative. The inequality proves the lower bound. At this power of two the trajectory first arrives at 1 with zero odd departures at time 2e+d_b, congruent to t_b modulo two. Advancing both paths to a sufficiently late common visit to 1 gives exactly the required two labels.

## Any positive cycle

Choose an odd point z on the common cycle, with raw period P and odd count r. Positivity of the affine correction gives 2^P>3^r. Use t_x,a_x for the first visit to z and put A(x)=x 2^(−t_x+(P/r)a_x). These quantities can be evaluated at any visit to z. A(x) has a positive lower bound throughout this component. The [cyclic amplitude and protected-minimum theorem](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_c/PROTECTED_DYADIC_TOWERS_CLASSIFY_ALL_POSITIVE_FATES.md) proves this for odd inputs, and removing initial even steps leaves A unchanged. Alternatively direct multiplication gives A(x)=z(2^(P/r)/3)^a times the product of 3u/(3u+1) over the a distinct odd pre-entry sites. The latter is at least exp(−(1+ln(a+1))/3). The positive exponential base strictly exceeds one, which gives the lower bound.

Extend the displayed ordinary meeting by identical steps to z. The identity

    y = A(y) 2^(t_b−(P/r)a_b+k+(P/r)(e−l))

now gives (P/r)l−k≥(P/r−log₂ 3)e−O_b,c(1). In particular an exactly adjusted y grows at least as 2^((P/r)e), with a component-dependent constant. The inputs y=2^(jP)b realize this growth along e=jr by advancing onto the cycle, so the exponent is sharp.

## An escaping component

Use the corrected height H on this fixed positive component, transforming by H(Tx)=3^(x mod 2)H(x)/2. The grade g increases by one on an odd departure and stays fixed on an even one. The physical ratio F(x)=x/H(x) tends uniformly to one as g→+∞; this fact uses the uniform reciprocal tail for simple positive trajectories. [Height construction and uniformity, (2)](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_c/FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md)

If infinitely many meetings have bounded errors, take an infinite subsequence with k,l constant. Then g(y)=g(b)+e−l and H(y)=2^k 3^(e−l)H(b). Thus F(y)→1 and y/3^e→b force 2^k 3^(−l)H(b)=b exactly. In particular H(y)−y=−c≤1. This is impossible: if t_i are the zero-indexed raw times of successive odd departures along an escaping orbit, the positive affine sum gives

    H(y)−y = Σ_(i≥1) 2^(t_i)/3^i > Σ_(i≥1) 2^(i−1)/3^i = 1.

The strict inequality holds since a positive path cannot consist only of odd departures forever (then 2^t divides y+1 for every t).

## Application to the terminal corners

After their respective native clocks the sides of an all-zero dyadic tail at b are b and 3^e b+c with c=1 or 2, and the all-one tail gives b and 3^e b−1. For an alternating tail at odd-denominator-three center b/3, the lower signed seed reaches zero with one odd departure. The upper seed enters the denominator-three numerator cycle 3,6. The resulting normalizations are b and 3^e b+c with c=1 or 2, and the difference of native grades is e. In all cases e grows with address age. [Earlier endpoint formulas](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md)

Even selecting the two address ages independently and allowing unbounded physical lookahead cannot supply arbitrarily late opposite-side mergers with bounded adjusted errors at one fixed ordinary center. Any earlier meeting can be advanced by identical steps until past both native clocks. In particular an equality certified by matching the complete affine functions of a shared free high quotient has both normalized errors zero (compare the exponents of two and three). A proof excluding these corners must therefore use genuinely unbalanced comparisons, or different information.
