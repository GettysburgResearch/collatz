# Checkpoint 20: unrestricted thermal limits and ordinary parity constraints

## Status

**Dated priority clarification, 2026-11-29 UTC.** The one-window Mellin lower bound reviewed in section 4 is a weaker independent elementary calculation. PR223 at 665e998be60f4992765bdfd0094eab3230dbe46e, HIGH_CORRECTED_HEIGHT_MOMENTS.md (5), already implies the strictly stronger lower bound p-1+xi for every p>1, using Wren 67's fixed-barrier estimate with xi>1-h_2(log_3 two). Checkpoint 21 records the direct source review. The binary support theorem and its moving-clock consequence do not follow from that comparison and are unaffected. The exact additive-defect telescope also has prior credit to PR223; later pressure and speed deductions retain that credit.

The coordinator read and independently reconstructed all five new written packets: critical thermal averaging, centered critical ordinary families, binary support of thermal laws, separation at every cyclic shift, and early parity from sparse odd powers. Five finite Lean roots and the two bounded exact checkers passed fresh compilation and separate imports. The cumulative selected local root count is 116. None of the analytic theorems below is claimed to be fully formalized locally.

The new thermal normalization is over the entire hypothetical escaping component at each temperature. This is a genuine change from the selected finite samples constructed earlier. Its conclusions nevertheless leave explicitly identified possibilities of infinite defect and nonperiodic profinite support. The cycle and sparse-power results impose restrictions; they do not force absorption.

## 1. A critical average of the true global ensemble

For an escaping component use its actual homogeneous height H(n), positive loss L(n)=log(H(n)/n), and additive defect d(n)=H(n)-n>1. At fixed p>1, define the Mellin convergence boundary s_* for the sum of n^(-p)L(n)^(-s). The first odd toll makes s_* at least p-1. The previously established reciprocal packing estimate supplies a polynomial lower bound for the genuine partition function Z(q); the Mellin identity then gives a finite upper bound for s_*.

If the series converges at its boundary, the packet explicitly constructs a nondecreasing slow weight h. Its logarithm, in logarithmic scale, has successive slopes 1/j; each next interval is extended until it contributes at least one unit to the boundary series. This is possible because maintaining that slope forever would correspond to an exponent strictly above the abscissa. The resulting h is subpower, preserves the convergence boundary, diverges at the boundary, and has compact-uniform slow variation. Its logarithmic slope never exceeds one.

Normalize q^(s-1)h(q)n^(-p)exp(-qL(n)) over every positive temperature and every ordinary n in the component, and let s increase to s_*. Conditional on q this is exactly the unrestricted component Gibbs law. Changing variables to r=qL(n) leaves a discrete source weight proportional to n^(-p)L(n)^(-s)h(1/L(n)), multiplied by a gamma density and the ratio h(r/L)/h(1/L).

The discrete source law has L tending to zero: every region L at least epsilon has bounded unnormalized mass while the full normalizer diverges. Compact-uniform slow variation and the bound by max(1,r) show that the extra ratio tends to one in gamma L1. This proves total variation convergence to a product, not just a formal change of variables. Hence r has the independent Gamma(s_*,1) limit, n and q escape every bounded set, and no mass is lost at r=infinity.

The defect is compactified to [1,infinity]. Since nL/d tends to one, the physical coordinate v=q/n is exactly r/d in the limit; d=infinity corresponds to v=0. Gamma tightness also controls v. The continuous temperature scaling law follows directly from this product representation. The coordinator checked the order of limits and the global slow-weight domination needed for this argument.

## 2. Native transport at finite and infinite defect

For a native branch y=lambda n+c, the exact identities are d(n)=(d(y)+c)/lambda and L(n)=L(y)+log(y/(y-c)). The first-toll lower bound controls the ratio of the two losses uniformly. Outside negligible bounded or positive-loss sets, their ratio tends to (d(y)+c)/d(y), including the value one at infinite defect. The slow factor ratio tends to one because its arguments differ by a bounded positive factor.

Passing through each clopen branch gives an exact inverse transport for the limiting defect/profinite measure nu. On finite defects theta=d^(s_*)nu has the simple multiplier lambda^(p-s_*). On infinite defect the multiplier remains lambda^p. These orientations matter: the two sectors have different transport equations.

Any positive limiting mass at finite defect forces infinitely many distinct actual positive starts with bounded d. Since nL is at most d, the Mellin series at exponent p then diverges. Thus finite-defect mass forces s_* at most p. This does not show that finite-defect mass exists.

Every periodic point of the full profinite shortcut map is an ordinary integer. Indeed its finite lap solves an affine rational equation, and a rational number integral at every prime is integral. The same reasoning applies to finite ancestors. On a periodic component the infinite-defect mass is zero, because a lap multiplies it by D^p with D not equal to one.

At a finite-defect cyclic integer a, put w=d+a. A lap acts by multiplicative dilation of w, and theta has scale exponent s_*-p. For a positive cycle, its multiplier D<1 pushes the support below the required w at least 1+a, so no mass is possible. For a negative cycle, negative w is similarly excluded. Positive annuli in w, repeated toward zero, contradict local finiteness if s_* is at most p. The only possibility is an atom at w=0, which requires s_*=p. Native transport then gives equal theta masses at every signed site and therefore nu weights proportional to |a|^(-p). The independent gamma variable produces the unique continuous signed gamma law; arbitrary log-periodic seeds have disappeared.

An occupied signed site requires actual positive sources converging jointly to its full profinite residue and to the exact physical defect |a|. In particular full-profinite mass at -1 forces true defects tending to one. At s_*=p, bounded-defect populations have subpower counts, by convergence of the Mellin series at every p-delta. The same witnesses and the uniform lower bound on nL imply s_*(p')=p' for every p' at least p.

This classification concerns a periodic component of the full profinite map. A periodic binary address alone does not make its other prime coordinates periodic. The theorem also does not force any periodic component, individual point, or finite-defect sector to carry mass.

## 3. What infinite centered scale would require of ordinary sources

Assume the specific raw critical limit charges the full signed point -1. Put D(n)=d(n)-1, m=n+1, and centered loss log(H(n)/(n+1)). The defect lower bound along the initial run of h=v_2(n+1) odd steps is D(n) at least (2/3)^h. Consequently the limsup decay exponent gamma of D, measured against n on d at most two, lies between zero and log_2(3/2).

The centered Mellin boundary is exactly p/(1+gamma). On d at most two, the summand is comparable to n^(s-p)D^(-s). Below that exponent it decays with a uniform power, and the already proved subpower source count makes the sum converge. Above it, a subsequence of individual terms grows. On d at least two the raw and centered losses are uniformly comparable, so this sector converges below p. This also handles gamma=0.

If gamma>0, the centered critical law concentrates on the extremal decay exponent and on D tending to zero. Every region with a fixed gap below gamma has a convergent moment at a strictly larger exponent, which absorbs the slow factor. The initial odd run then occupies a positive fraction of the source bit length. If gamma=0, use the same Patterson weight and parameter sequence as the raw occupied limit. The centered/raw normalizer ratio diverges on neighborhoods of d=1, while it stays bounded on every region d at least 1+epsilon. Thus centered mass again has D tending to zero.

The centered temperature variable remains gamma-distributed after multiplying by the centered loss, whereas q/(n+1) tends to infinity. The binary coordinate tends to -1. The exact centered odd-ladder identity simultaneously gives a tight geometric ternary valuation distribution with tail (2/3)^(pk). Thus the centered law does not concentrate at the same full profinite point.

The packet also partitions the whole component into centered ladders. Their top is the even source 2x, with 2x+1=3^t u. Summing the geometric ladder weights identifies the centered Mellin series, up to fixed comparison constants, with the raw one carrying the extra factor (3/2)^(p v_3(2x+1)). This locates the arithmetic concentration at a moving ternary pole without asserting that the concentration forces descent.

The final Diophantine statement is conditional on algebraicity of one actual component height. If d(n)-1 is at most a fixed negative power of n, a bounded ratio of the signed two-three exponents to log n would give an approximation of that algebraic height times a rational S-unit by n+1 beyond the Corvaja-Zannier Main Theorem threshold. Its pseudo-Pisot exceptions are excluded: nonrational conjugates all grow with the same positive rational multiplier, while a rational pseudo-Pisot value has integral trace and would be an integer. Thus the exponent ratio must diverge. Neither algebraicity nor the bounded exponent ratio is assumed available in the underlying Collatz problem.

## 4. A binary support restriction independent of the ternary marginal

The binary-support theorem applies to any finite positive measure on the binary/ternary product with branch domination mu(E) at most lambda^p mu(TE). Actual component Gibbs laws at q at least p satisfy it, as do their joint weak limits and the critical finite- and infinite-defect sectors. No absolute continuity or independence is required.

For a word of length h and odd grade q, write its cleared affine numerator as B_w. At fixed h and q these numerators are distinct, since successive lowest binary valuations recover the ordered odd positions. At a given terminal ternary point, eligibility requires one residue modulo 3^q. If the unscaled affine intercept is at most B, this permits at most 1+B/Lambda_h words, with Lambda_h=3^q/2^h. Summing branch domination over those overlapping images gives a bound by Lambda_h^p+B Lambda_h^(p-1).

At a running low of Lambda, the affine intercept is at most h/2. Summing over grades with Lambda_h at most h^(-A) is a geometric sum, not a factor h loss. It gives O(h^(-Ap)+h^(1-A(p-1))). Borel-Cantelli excludes infinitely many such running lows when A>2/(p-1). Any arbitrarily late violation at a nonrecord date would yield a sufficiently small earlier running low, so the bound holds at all sufficiently late dates.

Every limiting binary address consequently has odd-count discrepancy at least the critical linear term minus A log_3 h. Its lower odd frequency is at least log_3 two. Counting binary words gives support in a universal Haar-null set of Hausdorff dimension h_2(log_3 two). The exact dimension refers to this universal set, not to any particular thermal law. Positive periodic and preperiodic binary addresses are excluded, including across arbitrary auxiliary prime coordinates. Nonperiodic addresses remain possible.

A separate ordinary source count improves the Mellin lower bound. A small original loss at a source of height X keeps the loss small at its h approximately log_2 X forward state. The defect floor then forces that state's size, hence its odd grade. Counting the corresponding parity cylinders gives the stated entropy sublevel bound. Optimizing over the loss exponent yields log_3(2^p-1) below the transition p_0=-log_2(1-log_3 two), and p-h_2(log_3 two) above it. The coordinator independently checked the endpoint and interior optimizer. This still permits s_*>p and does not force finite defect.

## 5. All shifts of a cycle, and sparse-power prefixes

The cycle argument uses shifted integer numerators Z=d(1+x). Equal branches preserve or contract a ratio cap; one orientation of a mismatch increases it by at most three and the other preserves it. The product of the phase ratios is one. Since each mismatch orientation occurs s/2 times, every phase ratio is between 3^(-s/2) and 3^(s/2), without a restriction on the order of the shift.

An agreeing run of length ell forces 2^ell to divide the nonzero numerator difference. Its length is therefore less than the logarithmic shifted height. Passing that run and its next mismatch multiplies the shifted logarithmic budget by at most alpha=log_2 three. Summing the budgets from the minimum phase proves the denominator bound with H_s=sum_(i=0)^s alpha^i. The imported polynomial cycle-minimum estimate gives the logarithmic mismatch lower bound at every nonzero shift. Exact rational certificates give 42 mismatches under the cited nontrivial-cycle period floor, and 134 above period 2^100. The period floor and its Bařina computational input remain external.

The coordinator retrieved Paper 218's exact inputs I2, I5 and I6 and its stated prior shift-order restriction. Paper 245's section 6 entropy conjecture was retrieved through search after its direct page endpoint failed. The new denominator slope exceeds that conjectured slope on the restricted subclass having a shift with at most four mismatches. It is not the full entropy conjecture. Paper 245's separately reported Lean formalization is not used or locally rebuilt here.

For sparse-power starts, clearing a true prefix and a low rational reference leaves a large odd power with two coefficients of logarithmic height O(H+t). The coordinator read Chim's primary Theorem 2.1 and formulas (2.2)-(2.6): over the rationals at two, its normalized exponent parameter is k/M plus a fixed constant, and it enters through one logarithm. Multiplicative dependence is handled separately by elementary lifting the exponent. This bounds each permitted matching piece and yields the stated log(k/H)/log log(k/H) lower count, even with adaptive anchors.

For a bounded sum of mixed odd S-units with subpower coefficients, the S-adic Subspace Theorem gives a sublinear binary valuation for every nonzero sum. The coordinator checked the integer-vector formulation in Varju's Theorem 5. The product of local forms pays only the small coefficients; a contrary sequence lies in a fixed proper rational hyperplane. Eliminating one coordinate and inducting handles exact cancellations and zero subsums. At each sublinear raw date the cleared Collatz residual has the same form, so boundedly many low-height pieces cannot cover a fixed fraction of the source bit length. This does not put every possible escaping trajectory into the sparse-power class.

During review the post-ascent corollary was made explicitly conditional on u not equal to zero; otherwise the signed fixed point -1 would be a false exceptional case. The corrected source is the one fingerprinted here.

## Local and external verification

Fresh Lean 4.36.0 compilation and separate imports checked two ShiftHeightCap roots and three SparsePowerParity roots. Their exact axiom footprints are in the coordinator receipt. Python independently replayed 2,046 primitive positive rational cycles and 24,177 shifts, including 1,303 shifts of order two; it also verified 17,982 moving residuals, 17,969 full rational common prefixes and 445 forced-rise endpoints. The numerical threshold and entropy comparisons use exact integers and fractions.

Chim's p-adic theorem, Schlickewei's Subspace Theorem as stated by Varju, and Corvaja-Zannier's Main Theorem remain external published mathematical inputs. The coordinator read the specified statements and checked their application parameters, not their complete proofs. No external formal build is claimed for them. The global thermal, limiting and measure arguments are written proofs with the stated review scope.
