# A finite two-prime lower bound for the complete cycle denominator

**PROPOSED.** This is an explicit inequality on individual words. Both clocks and the comparison lag can vary. The earlier [sparse-window theorem](https://github.com/GettysburgResearch/collatz/blob/505d3fe782922904e86477990cc5d41e9110edda/research/astra-infinite-descent-20261127/cycles/WINDOW_DENOMINATORS.md) already proves asymptotic exponential exclusion at fixed sparse budget with unrestricted heights and a full exponent at coprime clocks. The calculation here gives a direct finite certificate, including words with a nonzero discrepancy at every date, with an explicit price for the actual signed coefficients. It makes no claim to improve the earlier asymptotic result for bounded support.

Let a primitive positive rational odd cycle of odd period (number of odd steps) p have odd states x_i, complete common denominator c, positive valuations a_i, cumulative sums E_i extended with E_0=0 and E_{i+p}=s+E_i. Thus 2^{a_i} x_{i+1}=3x_i+1 and D=2^s−3^p>0. The reduced numerators are odd and c is prime to six. Fix a proper lag 0<h<p and integer B. Write θ=s/p, b_i=⌊(i+1)θ⌋−⌊iθ⌋. Put d_i=E_i−⌊iθ⌋ and f_i=E_{i+h}−B−⌊iθ⌋. Subtract a common integer t=min_i(min(d_i,f_i)). Define

    A_i = 2^(d_i−t),  F_i = 2^(f_i−t),
    P_i = F_i−A_i,    Z_i = F_i x_{i+h}−A_i x_i.

The packet P is nonzero. Otherwise a homogeneous recurrence around the lap gives Z_i=0, impossible because equality of dyadic lifts identifies the odd numerators and violates least period. For the same reason Z_i is nonzero at *every* cut. Transporting the two true arms gives

    2^b_i Z_(i+1) = 3 Z_i + P_i.

Let g be the largest divisor of gcd_i |P_i| prime to D, and use H_i=P_i/g and V_i=Z_i/g. The identity

    D V_i = Σ_{j=0}^{p−1} 3^(p−1−j) 2^L(i,j) H_(i+j),
    L(i,j) = ⌊(i+j)θ⌋−⌊iθ⌋

follows by unrolling. Also cV_i is integral. Indeed cZ_i is integral and g divides D cZ_i by the unrolled identity before scaling. Since g is prime to D it divides cZ_i.

At each cut define, with v_l(0)=∞,

    U_i = min_j [L(i,j) + v_2(H_(i+j))],
    W_i = min_j [j + v_3(H_(i−1−j))],     0 ≤ j < p.

Both are finite. Each summand of D V_i is divisible by 2^U_i and 3^W_i. Since D is prime to six, the nonzero integer cV_i is divisible by their product. On the real side, 2^L(i,j) ≤ 2 (2^s)^(j/p) and 2^s>3^p, giving

    |V_i| ≤ 2 ||H||_1 / [3(1−3^p/2^s)].

Therefore every specified word satisfies the finite bound

    c ≥ 3(1−3^p/2^s) max_i(2^U_i 3^W_i) / [2 ||H||_1].                 (1)

If m entries of H are nonzero, there is an arc of at least ceil(p/m)−1 consecutive zeros. At its end W_i is at least that length, so (1) yields c ≥ (1−3^p/2^s) 3^ceil(p/m)/(2||H||_1). The precise test (1) can be stronger. In the primitive word (2,3), take h=1, B=4. H=(−3,−2) has no zero. Formula (1) returns 207/160>1. The exact denominator is 23. This is a check on the simultaneous divisibilities rather than a record for cycle enumeration.

The [checker](check_clock_defects.py) compares (1) with exact rational denominators on all primitive cyclic representatives of lengths 2–6 with valuations in {1,2,3} and positive D. It tests every proper lag at four nearby nominal clocks. 3,028 comparisons passed; 1,536 give a lower bound above one, including 751 with noncoprime clocks. Counts refer to comparisons and can reuse a word. The argument remains valid when the clock gcd is arbitrary. Its present obstacle is forcing a useful weighted gap at some lag in *every* primitive candidate.
