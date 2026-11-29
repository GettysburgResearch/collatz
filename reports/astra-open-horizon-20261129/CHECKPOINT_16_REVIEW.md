# Checkpoint 16: primes on protected arms and signed Gibbs fibers

## Exact scope

This review freezes explorer B's local commit 157935fabe6edf4220b4f4500a3a6f7f3df6d0dd and explorer C's Gibbs source at ba8ab6b8e05553dc0b208b924b452a41592c6f0d. C's separate prime cross-review is taken at 4caa4201af935eb4b6134713da3ae8f3d8a669b0. The source fingerprints identify the exact bytes. The coordinator reconstructed the arguments and freshly compiled and separately imported five selected Lean roots.

Verdict: **VERIFIED within the source-qualified written scope.** The prime theorem uses the externally verified Dirichlet-GRH theorem, the prior exact-total predecessor floor, the counted merger estimate, and the existing unrestricted least-ancestor screen. The Gibbs theorem is conditional on an ordinary escaping component and uses its established corrected height and reciprocal packing. Neither packet settles full Collatz convergence.

The scientific sources are [primes on protected arms](../../research/astra-open-horizon-20261129/explorer_b/PRIMES_ON_PROTECTED_ARMS.md) and [Gibbs real stress and sign](../../research/astra-open-horizon-20261129/explorer_c/GIBBS_REAL_STRESS_AND_SIGN.md). C's independent review of both prime packets is [recorded separately](explorer_c/PRIME_GRANDPARENT_CROSS_REVIEW.md).

## 1. A prescribed growing path with actual prime observations

The protected word family begins with 80 valuation-one steps and then concatenates blocks (1) and (2,1,1). All its prefixes expand relative to the original source, and their total affine correction stays below two. Prior work already gives a common positive-measure ternary screen on which the original source is the true least ancestor of every displayed waypoint, after deleting a power-saving set of unrestricted late competitors.

The new theorem fixes a target b and a number m of prime observations, then permits every prescribed word of length r at most kappa log2 X, with kappa fixed sufficiently small. It gives two distinct conclusions:

* Many banks of m prime originals follow that word. Every original is the least positive ancestor of each of its own waypoints. Their endpoints subsequently merge with equal raw and odd clocks, then first hit b at the same clocks.
* In any requested fixed-length window of phases along the word, many original starts have m distinct actual prime states on that one physical orbit segment. The window can move with the word and scale. The selected prime indices within it are not prescribed.

The multiple-prime count is (X/2^S)^(1-o(1)), uniformly in the permitted word and window. A separate single-prime argument gives the stronger expected-order lower bound X/(2^S log X). Prime banks have diameter at most a fixed constant times 2^S; this grows with the prescribed word and is distinct from checkpoint 15's bounded-diameter theorem. The bank primes need not be consecutive.

The target b can be one. Thus the entire prescribed rising segment, its true unrestricted ancestor protection, and either collection of prime observations can occur in genuinely terminating paths. These properties alone cannot distinguish escape.

## 2. The growing coefficients are explicitly paid

For each fixed low-trit screen class z, the original source and endpoint are

x_z(t)=c_z+g t, with g=2^(S+1)3^L,

y_z(t)=d_z+A t, with A=2 times 3^(r+L).

Both intercepts are bounded by constant multiples of the respective slopes. Parameter length N is X/g, and A N is the true endpoint scale Y. The previous exact-total progression floor supplies at least gamma_b N endpoints in a central subinterval of [Y,2Y] that first hit b at the stated central clocks. Its gamma_b is independent of the low-trit precision L, class, word and scale within the conductor budget. The coordinator reread the earlier protected-arm proof and its pinned PR215 arithmetic-progression source, including the full ternary cost 3^(r+L), summation over disjoint nonperiodic inverse depths, and the nonperiodic parent that ensures first hits.

For a bank, the prime forms are x_z(t+h_i), with fixed admissible offsets h_i. For observations on one path, phase i has form a_i+g_i t with g_i=2^(S+1-s_i)3^(L+i). At every positive phase the intercept is a ternary unit; the screen also makes the initial intercept a unit.

Among a sufficiently long fixed window, pigeonholing the forbidden root classes at primes from five through k selects k admissible forms. Their pairwise determinants have the form

g_i a_j-g_j a_i=2^(S+1-s_j)3^(L+i) B_ij,

where B_ij is the positive numerator of the subword between phases i and j. Although the window moves and coefficients grow, its length is fixed. Only finitely many subwords of that length occur, so all prime divisors of all B_ij belong to one fixed finite set. Eventually the presieve contains this entire set. This observation is essential to uniformity; a fixed-form Maynard theorem by itself would not suffice.

Outside the presieve each primitive form has exactly one root and different forms have different roots. The integer CRT main terms are consequently the same as those of the shift-tuple sieve. Every slope g_i contains only powers of two and three, already included in the presieve modulus d. Therefore the prime main density satisfies the exact identity g_i/phi(g_i d)=1/phi(d). Both moments use the same coefficient sums, with the prime normalization log(g_i N). The main integer moment is common to all words, screen classes and selected tuples.

Let H=N^epsilon, R=N^(epsilon/10), and Q be the binary power near N^(1/8). All g_i, g and A can be bounded by N^(5 kappa). The absolute long-interval GRH error per compatible progression is O(square root(g_i N) log squared X). Its entire coefficient sum costs at most R squared times a fixed logarithmic power. The additional Q for a relative binary-class estimate is still affordable.

For the proportional short interval, the prime-variable error is O((g_i H)^(-1/2) log cubed X). Returning to t multiplies by g_i. The affine endpoint displacement costs O(g_i log X/H), while replacement of 1/t by g_i/p has only relative O(1/N) error because a_i=O(g_i). Thus the full mean absolute error per progression is at most a fixed logarithmic factor times square root(g_i/H)+g_i/H. After the R squared coefficient cost it remains a power saving when 5 kappa is sufficiently smaller than epsilon.

The normalized binary law now allows one parity of t, since this version fixes t modulo the whole presieve. Its prime totient ratio is Q/2, even though the form slopes themselves are even. This is consistent with the preceding fixed-form packet, which used a different presieve parametrization.

## 3. The target selection and the ancestor deletion coexist

The transfer of either nonnegative moment to F(y_z(t)) loses O(square root(epsilon+5 kappa))+o(1), with an absolute leading constant. The physical differences are A e, not just e. Their logarithm is at most (epsilon+5 kappa) log N plus a constant. The binary pullback costs at most two because v2(A)=1. All intervening physical states are above the fixed target b at the merger clock, so the full first-hit observation is retained.

For a bank, requiring all shifted endpoints to merge to the unshifted endpoint adds at most O(k square root(5 kappa))+o(1) to either normalized moment. This is paid after k is fixed. The parameter order is:

1. Choose epsilon using the target mass gamma_b.
2. Choose the large fixed sieve dimension k to obtain more than 8m in the prime-moment ratio.
3. Choose a sufficiently small outer-screen excess eta, then its finite precision L.
4. Choose kappa small enough for all coefficient, fusion, conductor and late-competitor budgets.

The high-trit deletion is especially sensitive to signed sieve coefficients. At precision M=ceil(0.51 log2 X), each original candidate's short-competitor test is determined modulo 3^M. Put D'=3^(M-L). Every term in the square expansion has exactly one factor of three in its parameter modulus, because all coefficient denominators avoid the presieve. A fixed class modulo D' is therefore either incompatible with the chosen presieve class for every term, or multiplies every main term by exactly 3/D'. Compatibility is independent of the denominator pair. This permits recombining the signed expansion into its positive common main term.

The error for each high-trit class is at most R squared times a fixed log power. The product 3^M R^2/N tends to zero by a power: 3^M is approximately X^0.8084, whereas N is at least X^(1-2 kappa) up to fixed factors. Uniformity and the common moment permit summing over all low-trit classes and all candidate arms. The failed screen costs only a constant times k times the outer-screen excess in the square weight, and at most another factor k in the positive score.

The remaining unrestricted competitor count is the existing FS-016 power saving at physical scale at most 4X(3/2)^r. Its exponent remains below the exponent of N when kappa is small; multiplying by the pointwise X^o(1) weight does not exhaust the reserve. The old strict inverse screen plus this deletion covers every positive competitor and every arrival clock. The theorem does not merely test competitors up to the displayed prefix.

The individual-prime result uses the single prime log weight instead of the multidimensional sieve. The high-trit progression modulus is 2^(S+1)3^M, at most X^0.82. Brun-Titchmarsh gives the requisite uniform upper count with a fixed positive logarithmic reserve. This retains a positive fraction of the expected prime population of the growing binary cylinder.

The coordinator and C independently checked these power budgets and the order of choices. The new paper does not claim an arbitrary growing tuple, arbitrary growing phase window, or any decrease of the chosen target b.

## 4. Finite evidence for the prime phases

The exact checker exhausts 254 words of lengths one through seven over valuations one and two, with 16,890 pairwise affine identities at several lifted starts. It independently verifies all tested phase slopes, local positive intercepts, determinant factorizations, and distinctness above the intercept bound.

For ordinary starts below 65,536, an ascending scan records the true least source reaching every visited state by following each smaller trajectory until it joins the already established terminating graph. It finds 12 pairs of protected prime originals with matching tested first-hit clocks and 71 protected starts with multiple prime phases. For example, 3,967 and 4,159 have matched clocks into five; the arm from 127 includes primes 127, 191, 431, 647 and 971. The finite examples use a short all-ones prefix as a control and do not instantiate the asymptotic growing-word theorem.

## 5. Keeping the real scale in a high-moment limit

For a hypothetical escaping component, use the homogeneous corrected height H, survival F=n/H, and weights n^(-p) F^q with p>1 and q tending to infinity. Retain v=q/n and the full profinite residue z.

The odd-source defect d=H-n obeys d(n)=(1+2^e d(Un))/3. If h=v2(n+1), its initial h-1 odd gaps are one and the next is at least two. Unwinding gives d(n) at least 1+(2/3)^h. Even lifts multiply d by the same power of two. In particular both F and the centered mark (n+1)/H are strictly below one at every ordinary start and approach one along the escaping forward tail.

The exponential moment bound is stronger than merely retaining a real coordinate. Following k odd steps gives y=lambda(n+B), with B at least 1-(2/3)^k. The exact weight ratio is lambda^p(1+B/n)^(-(q-p)). For any A<1, choose k so the lower bound for B exceeds A, then discard a fixed finite range of small starts. Multiplication by exp(Aq/n) is absorbed in this ratio. Summing all inverse words costs only [3^p/(2^p-1)]^k. Large even lifts with small fixed odd part require a separate check: their mark remains strictly below one, and their tilted contribution is exponentially negligible compared with one fixed source of higher mark. This establishes tightness and finite exponential moments below one for every limiting law.

The statement allows all mass to concentrate at v=0. It does not assert that an ordinary escape supplies positive limiting mass at positive v.

## 6. The affine constant decides the signed-fiber equation

The even restriction of a limiting law is 2^(-p) times its image under (v,z) to (v/2,2z). The odd restriction is (3/2)^p times the image of its z=2 mod 3 part, with tilt exp(-v/2), under (v,z) to (3v/2,(2z-1)/3). These identities follow from the exact finite ratios, tightness and escape of fixed ordinary starts. The domains are clopen, and the legal divisions are continuous in the full profinite space.

On a fiber z=a for an ordinary signed integer, write Ta=lambda a+c. Conjugating the scale measure by exp(-a v) v^(-p) removes both the branch factor and the affine tilt. The conjugated measures satisfy pure scaling transport. The cancellation uses Ta=lambda a+c exactly; dropping the positive affine constant would change the classification.

On a nonzero cycle the lap multiplier D differs from one. Its fixed-point identity a=D a+B has B>0. Thus D<1 on a positive cycle and D>1 on a negative one. The conjugated scale measure at the root is D-periodic. Any nonzero mass on an annulus repeats at arbitrarily large scales. For a positive root, multiplication back by v^p exp(a v) contradicts finiteness. The zero fixed point is excluded by the v^p factor alone. Every ordinary ancestor of a positive periodic component therefore has zero mass at positive v.

A negative cycle permits the opposite behavior. Prescribe any finite measure on one multiplicative annulus, repeat it with period D and transport it along the entire component. Multiplication back by v^p exp(-|a|v) gives finite mass. Each negative integer fiber has mass bounded by a uniform constant times |a|^(-p), and the total is finite because p>1.

The scale-invariant choice dv/v produces the explicit gamma-density law proportional to

sum over a in the negative component of delta_a(dz) v^(p-1) exp(-|a|v) dv.

For the component of minus one this satisfies every exponential moment below one, while the critical exponent one diverges already at the minus-one fiber. These laws solve the limiting identities. They are not proved to be subsequential limits of any positive escaping component.

## 7. Why the centered identity does not contradict that law

Centering m=n+1 makes the even shifted branch exactly m to 3m/2. On multiples of 2^k, its k-step ladder maps bijectively to multiples of 3^k and preserves the centered survival mark. For every finite q, the centered ensemble therefore obeys

P(3^k divides m)=(2/3)^(p k) P(2^k divides m).

Conditional on a fixed prime-to-six part and fixed total two-plus-three valuation, the ternary valuation has the corresponding truncated geometric law. Any centered profinite limit has no atom at ternary m=0.

The unnormalized ratio of centered to uncentered weights is (1+1/n)^(q-p), which converges to exp(v) on bounded scale ranges. This is precisely the critical exponential moment not supplied by the tightness theorem. If an uncentered limit has a nonzero minus-one-cycle scale law, that critical moment diverges. Compact truncation and Fatou then force the ratio of normalizations to diverge. Centered mass can leave every bounded v range along the same subsequence. The two valid identities do not apply to the same normalized probability law without an additional uniform bound.

This identifies a concrete missing estimate, while also showing why a claimed contradiction from the two trit behaviors would be invalid.

## 8. Negative cycles admit simultaneous terminating positive realizations

The packet extends, with explicit credit, the earlier PR223 real-scale construction. Fix a negative odd cycle root a, raw period s, odd count j and D=3^j 2^(-s)>1. Choose a large even E so t=(2^E-1)/3 is congruent to a modulo 3^((j+1)k), and put P_k=D^(-k)(t-a).

The primitive-root property of two modulo powers of three permits these choices. P_k is an ordinary positive integer divisible by 3^k and 2^(s k+1), and can be made arbitrarily large. Therefore a+P_k follows k exact copies of the negative cycle's parity word at positive heights, then reaches t and subsequently one. Binary divisibility supplies the full parity budget; ternary divisibility supplies integrality. No earlier one is encountered because all differences from the bounded signed cycle tend to infinity.

Its first-hit corrected height is P_k+D^(-k)(a+1/3). For any fixed signed ancestor x of a and any fixed lap translate, the source R P_k+x has corrected height R times this same expression, with R a positive rational whose denominator contains only two and three. Any fixed finite collection of these paths is realized simultaneously when k is large. At the two finite places these ordinary positive sources converge to their signed labels.

With q=c P_k the unnormalized scaled weight tends to R^(-p) exp(c x/R), exactly the mass of the relevant discrete scale orbit in the signed-fiber model. The result concerns fixed finite pieces and first-hit products. It neither identifies the full normalized ensemble nor supplies convergence at arbitrary other prime conductors. Continuous gamma mixtures remain mathematical solutions of the limiting equations; the concrete realization statement is for one discrete scale orbit at a time.

## 9. Formal and execution boundary

The coordinator freshly compiled PrimePhaseForms and CenteredLadder with warnings as errors and imported their five named roots from separate audit files. All passed. The affine phase-lift root reports propext, Classical.choice and Quot.sound; the other roots report only their displayed standard subsets. The finite Python replay ran with assertions enabled and reproduced the agent's output exactly. The Lean outputs also matched their recorded receipts.

The cumulative selected local root count is 93. The five new roots cover finite affine identities, phase noncollision, and the centered two-to-three ladder. They do not formalize the sieve, outside GRH proof, asymptotic competitor deletion, probability limits, measure classification or terminating realization argument. Outside GRH compilation and independent kernel verification remain explicitly external.
