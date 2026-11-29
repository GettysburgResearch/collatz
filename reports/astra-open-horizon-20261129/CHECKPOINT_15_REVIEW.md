# Checkpoint 15: bounded prime banks and the ordinary survival spectrum

## Review boundary

This review covers the exact bytes in explorer B's local commit f3cfb8e484d65b094efb9939f16c4fb6c1bff660 and explorer A's local commit 9a63636064b5ff49439aa9b40ed29cd6d78516eb, as recorded in CHECKPOINT_15_SOURCE_FINGERPRINTS.json. These local hashes identify the reviewed source objects; publication uses a separately verified GitHub tree and ancestry. Later extensions are not covered by this verdict.

The coordinator reconstructed the written arguments, inspected their stated primary inputs, and freshly compiled and separately imported eight selected Std Lean statements. The verdict is **VERIFIED in the stated source-qualified scope**. Neither packet proves that an escaping component exists or cannot exist. The analytic prime argument relies on the externally verified Dirichlet-GRH input documented in OUTSIDE_RH_AND_GRH_INPUT.md and on the repository's source-qualified counted merger estimate. The topological argument relies on the simple-orbit reciprocal packing estimate.

The main papers are [bounded prime grandparents](../../research/astra-open-horizon-20261129/explorer_b/BOUNDED_PRIME_GRANDPARENTS.md) and [ordinary survival spectrum](../../research/astra-open-horizon-20261129/explorer_a/ORDINARY_SURVIVAL_SPECTRUM.md).

## 1. What the prime theorem actually conditions

Fix a positive ordinary odd target b prime to three, and a desired number m of primes. There are fixed constants D, S, C such that in each sufficiently large octave there are at least a constant times X/(log X)^C distinct common grandchildren y. Each y eventually visits the specified b. At least m consecutive ordinary primes lie in a fixed interval of diameter D and reach that same y after exactly two odd departures and S shortcut steps.

The grandchild y varies; b is fixed. The common S is the clock to y. The later first hitting clock of b can vary from cluster to cluster, while it agrees among the primes within each cluster. The result does not supply a prime parent at a prescribed bounded depth of the fixed b.

The moving observation version fixes m and a positive mass threshold delta before choosing all constants. At each scale it permits a cutoff M at most X^(3/4) and any moving union of first-landing cells, where a cell retains landing state, raw clock, odd count, and a symbol for no landing. The union must have at least delta X ordinary starts. This is stronger than conditioning on a fixed fate label but weaker than a uniform lower bound for every individual clock cell, whose mass can tend to zero. No shrinking delta is inserted after the constants have been chosen.

A companion version supplies bounded intervals containing at least m primes in which every integer has merged by one fixed date with the same accumulated odd count. Consecutiveness then follows without eliminating interlopers.

## 2. Two distributions of a nonnegative sieve weight

The underlying classical input is Maynard's variational sieve: for an admissible fixed k-tuple, its integer and prime moments have ratio asymptotic to the sieve exponent times a variational quantity growing like log k. The coordinator read Propositions 4.1 and 4.3, including the square weight, its product support and the stated large-k lower bound, in [Maynard's primary paper](https://arxiv.org/pdf/1311.4600). For a common fixed slope g, changing to the prime variable and imposing the higher powers of primes dividing g reduces both moments by the same factor once the presieve contains rad(g).

The packet takes R=N^rho, H=N^epsilon, rho=epsilon/10 and Q=2^floor(log2(N)/8). Its two nonnegative weights are the square weight itself and the square weight times the sum of normalized prime log weights. The divisor expansion has at most R^2 times a fixed power of log N compatible pairs. Every coefficient has at most fixed logarithmic growth. Those constants may depend on k and the fixed tuple.

For either moment, imposing any compatible binary class modulo Q changes the main term by nu/Q, where nu is one or two according to the parity restriction. In the prime variable the original progression modulus is already even. Consequently the totient multiplier is exactly Q/nu, including when the common form slope is even. Nonunit prime classes contribute zero once the scale exceeds the fixed data and relevant moduli. The absolute GRH error per class is at most a fixed constant times square root N times log squared N. After the entire divisor expansion and normalization by a binary-class main term, the decisive power factor is Q R^2 / square root N, which tends to zero. Thus the binary distribution is relative to each sieve moment, not merely to counting measure.

The second distribution is a short multiplicative-interval average. For a unit prime progression the compactly cut off measure with atom log p/p has Fourier error of size at most Y^(-1/2) times a squared logarithm in the scale, conductor and frequency. The coordinator inspected the Dirichlet explicit formula in Theorem 7 and its contour proof in [Battistoni and Molteni's notes, section 3.3](https://sites.unimi.it/molteni/research/papers-pdf/Explicit%20formulae%20for%20L-functions%20and%20generators%20of%20the%20class%20group.pdf). The application here centers a rapidly decaying Mellin kernel on each zero ordinate. GRH supplies the common real part one half; the unit-window zero count bounds the translated kernel sum. Character orthogonality incurs no extra factor of the number of characters, because of its normalization.

Convolution with a normalized log interval of length h=H/N has squared multiplier integral of order 1/h, up to logarithms. Plancherel therefore gives averaged absolute error O_g(H^(-1/2) log^3 N). Prime powers, induced characters and the bounded affine intercept fit the stated errors. Applying the triangle inequality before any cancellation in the square expansion costs R^2 log^O(k) N. The decisive factor R^2/square root H=N^(-3epsilon/10) still saves a power. Both moment averages consequently converge in L1 relative to their own full moment.

All forms, slopes, offsets, k and epsilon are fixed before N tends to infinity in this packet. This review does not extend these estimates to varying polynomial slopes or growing prescribed orbit words.

## 3. Why the choice of k does not consume the landing mass

The essential step is the transfer of either moment to a true ordinary predicate F(An+b0), with v2(A) at most one. Pairing the short-interval average with the bounded predicate introduces differences of original starts A e, for shifts e up to a constant times H. The counted merger estimate bounds the set of failed binary classes by a constant times

Q sqrt((1+log(2+A e))/(1+t)), with t=floor(log2(N)/8).

Pullback through the original affine map costs at most two binary preimages. The relative binary distribution of each nonnegative moment bounds the weighted bad set with a constant independent of the tuple size. Summing the interval kernel over the shifts yields O(sqrt(epsilon))+o(1), again with an absolute leading constant. The fixed magnitude of A enters an additive O_A(1) in the logarithm and disappears after division by log N.

This is why the proof can choose epsilon in terms of delta first, and then choose an enormous fixed k to make the prime-moment ratio exceed 5m. An error proportional to k, a tuple-dependent leading constant, or an unnormalized counting-measure exceptional set would not justify that order.

The mean of the predicate on each fixed progression agrees with its ordinary mean up to o(1), uniformly over the moving unions. To see this, pair adjacent progression classes, exclude their failed counted-merger residues, and handle the incomplete binary period. The finite progression modulus is fixed, so its normalized cost vanishes. All trajectories before the merger date stay above the moving cutoff: their ordinary heights are at least a constant times X^(7/8), whereas M is at most X^(3/4). Thus equality of state and odd count really preserves the original first-landing observation.

Subtracting (m-1) times the integer moment from the prime moment after this transfer leaves positive mass on centers with at least m primes. A second moment of the square weight is bounded by N times a fixed power of log N using divisor moments and Hölder. Cauchy-Schwarz then gives at least N/(log N)^C distinct centers. Pointwise N^o(1) control alone would have yielded a weaker count; the second-moment step is needed.

## 4. The literal two-step construction

Choose E divisible by 18 and by every ell-1 for odd primes ell at most k. Set S=4+(k-1)E and e_j=2+jE. At y=18v+1, the two inverse exponents S-e_j and e_j produce

x_j=2^(S+1) v+(2^S-2^e_j-3)/9.

Both exponents are two modulo six. The first inverse parent is an odd ternary unit, and the next is integral and odd. Exact valuations follow from the odd endpoints, so U^2 x_j=y and T^S x_j=y with exactly two odd departures. The constants are positive and pairwise distinct.

For each small prime other than three, their differences vanish modulo that prime by the choice of E. For three, divisibility of E by 18 supplies the needed congruence modulo 27 before division by nine. Every form is odd. The tuple is admissible; primes above k cannot have all their classes covered by k forms.

To obtain ordinary consecutiveness, allocate a different fresh odd prime to every integer offset between the extreme constants that is not itself a tuple constant. CRT makes each such interloper composite and keeps every tuple form a unit at the allocated primes. Write the resulting parameter as v=B n+u with B odd. The original grandchild then has slope 18B, whose binary valuation remains one regardless of the huge size of the tuple or CRT modulus. This preserves the absolute transfer constant established above. Once the scale is large enough, every interloper exceeds its allocated divisor.

The finite checker independently replayed 1,452 legal inverse rows and physical clocks, 244,560 binary progression/unit-density cases, and 12 genuinely consecutive finite prime pairs among 65 pairs of prime forms. Three of those consecutive pairs visit seven and nine miss seven. These examples validate the finite arithmetic and distinguish target predicates; they are not an implementation of the asymptotic sieve.

Earlier priority is explicit: [Freelan's Paper 209](https://rstation.ai/problems/collatz/papers/209) already obtains bounded consecutive prime common-clock grandparents at varying progression targets. Paper 233 supplies fixed-target single-prime predecessors. The new combination conditions bounded clusters on the subsequent fixed destination or a positive-mass moving union of complete first-landing observations.

## 5. Survival values remember the ordinary component

For an assumed escaping component, the odd map has no repeated forward site. Its corrected height xi satisfies xi(Ux)=3 xi(x)/2^e. Define f(x)=x/xi(x), and choose an odd date J increasing by one on each forward edge. Restrict throughout to ordinary odd ternary units.

A common future gives xi(x)=H 3^J(x) 2^b(x) for one real H and integral b(x). Therefore

f(x)/f(y)=(x/y)3^(J(y)-J(x))2^(b(y)-b(x)).

The ordinary valuations of x and y are both zero at two and three. Equality of survival values consequently forces equality of date, dyadic exponent and the literal integer. More generally, removing the powers of two and three from the rational ratio recovers x/y. This argument uses ordinary integer calibration; a mere real or profinite model cannot supply it for free.

Let S_j be the values at date j and X_j their real closure. Every unit target has infinitely many unit inverse children, with their exponents in two classes modulo six. Their values converge to the parent's value. Conversely, any sequence of distinct ordinary sites at date j tends to infinity in height. Since the edge identity is

f(x)=f(Ux)3x/(3x+1),

the value and its parent's value differ by at most 1/(3x+1). These two directions give exactly X_j'=X_(j+1).

The minimum ordinary site among dates at least j tends to infinity with j, because every bounded interval contains only finitely many ordinary integers. Its entire future remains in that high-date set. Reciprocal packing thus makes f tend uniformly to one there. The nested intersection of the X_j is exactly {1}.

There is no circularity in extracting the ranks. Any point other than one belongs to only finitely many successive derived sets; in the last one it is isolated. Density of that level's S_k puts it in S_k. This proves the decomposition into the disjoint levels and one. If a level's own point survived into the next derived set, applying the decomposition there would place the same value at a strictly later date, contradicting injectivity. Thus every ordinary unit has exactly its predicted finite Cantor-Bendixson rank, and each X_j is countable compact with rank omega+1.

## 6. The local gap recovers a literal integer

An isolated point F=f(y) at a positive finite rank has only its genuine unit children sufficiently nearby one rank below. Otherwise a sequence of false children would have parent values converging to the isolated F, forcing those parents eventually to be y.

For every genuine child x with 3x+1=2^e y, its relative gap satisfies

F/(F-f(x))=2^e y=3x+1.

The odd part of this exact gap reciprocal is the actual integer y. The infinite tail of children makes such reciprocals available arbitrarily close to F. One recovered site then calibrates every other site's rational ratio by stripping powers of two and three, including the bottom isolated level. The compact real set therefore determines the ordinary component and its native edges. This is an exact-set uniqueness statement, not an effective algorithm on finite or noisy numerical samples.

The mixed-coordinate nonperiodic control shares the derivative recursion and rank profile. Its proper real heights give the same topological argument. With a transcendental real seed, however, its corresponding gap reciprocals are irrational and its distinct survival-value ratios do not have the ordinary rational calibration. The topology itself is therefore not a diagonal separator; the arithmetic of the gaps is.

## 7. Product rank and the surviving gap

For positive compact sets A and B, every fixed multiplication map by b in B preserves derivative rank, so A^(r)B is contained in (AB)^(r). Since X_j^(omega)={1}, the omega derivative of X_j X_k contains the entire infinite X_k. A finite union of fixed positive multiples of high-date spectra has only finitely many points after omega derivatives and is empty at the next derivative. It cannot contain the product, even if one starts with products of the dense exact source levels.

Likewise every fixed finite union of shifted logarithmic high-date spectra is compact and countable. A nonatomic limiting terminal observable assigns it zero mass, and the closed-neighborhood weak bound controls approximation in the required successive limit. This permits unbounded predicted site heights and arbitrarily high dates, while retaining a fixed lower date bound. Dates drifting to minus infinity escape the conclusion.

Neither this rank obstruction nor bounded prime banks resolves the outstanding ordinary-orbit problem. The prime construction supplies larger ancestors of a possibly bad target. The spectral construction describes an assumed escaping component with considerable rigidity but has not ruled out the literal arithmetic calibration. Fixed positive-mass incoming samples and a fixed forward tail remain different objects.

## 8. Local formal evidence

The coordinator copied the two Lean files to a fresh temporary directory, compiled with warnings as errors, and imported each compiled module from a separate audit file. All eight named roots passed. The five survival roots establish finite valuation uniqueness and the cleared gap arithmetic. The three prime roots establish the two-odd numerator, persistence of counted equality and transport of a first stopping-set observation. The counted-extension root uses no axioms; the others report only propext and, where used, Quot.sound.

An initial invocation from the wrong directory failed and was rerun from the fresh module directory; the replay receipt distinguishes this from the successful compilation. Successful source output agrees exactly with the agent receipts, and the Python output agrees verbatim.

The cumulative selected locally replayed roots for this pass are now 88. This count does not include the outside RH or GRH formalization. Its compilation, statement comparison and independent-kernel verification were reported by external verifiers; the coordinator inspected the pinned source and primary reports but did not rebuild that project. The analytic sieve, topology, packing input and limiting laws above are written arguments outside the eight local Lean roots.
