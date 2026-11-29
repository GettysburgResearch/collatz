# Checkpoint 19: ordinary signed controls and arithmetic exclusions

## Review status

The coordinator read and reconstructed the all-conductor realization, synchronized signed Gibbs samples, true-component extension, and staircase parity packets. Six new finite Lean roots and the exact truncated-series checker passed fresh isolated replays. The cumulative count is 111 selected local roots. The analytic conclusions are written mathematics with explicitly identified imported inputs; the locally compiled kernels prove finite identities and integer inequalities, not those analytic conclusions.

The two directions have different purposes. The signed constructions show how strong limiting statistical patterns can arise from actual ordinary positive sources, including genuine terminating ones. The staircase theorem excludes a class of rational binary addresses using a published p-adic theorem. Neither direction forces an arbitrary positive trajectory to enter one of the controlled regimes.

## 1. Conductor control without an inadmissible last-parent condition

Directly choosing a last parent (2^e-1)/3 of one cannot impose every prime-to-six residue of a signed cycle root a: at a prime dividing 3a+1 that prescription fails. The construction first routes an ordinary x_0 congruent to a modulo M times a suitable power of three into the fixed unit parent five. Its fixed affine word is F_V(x)=Ax+beta, with A=3^h/2^s. The existing bounded-clock progression theorem makes s=O(log(2M)).

Replace the endpoint five by y_e=(2^e-1)/3. The exponent must retain its class modulo the order of two at M and must solve the required ternary logarithm. Since the original route already agrees with the signed source at sufficient ternary precision, the two exponent conditions are compatible. This uses c=1+v_3(ord_M 2), not an assumption that 3a+1 is invertible at M. The exponent classes are nested as the requested ternary precision increases.

The lifted source t=A^(-1)(y_e-beta) has the same exact native valuation word. Its displacement from the old source is divisible by 2^(s+1), and the ternary congruence supplies integrality after division by 3^h. Increasing the allowed exponent makes every proper lifted prefix exceed one, so the product is stopped at a genuine first hit. Its corrected-height defect is the constant A^(-1)(beta+1/3), independent of the final precision and bounded polynomially in M.

For a negative cycle of multiplier D>1, k signed laps and ternary precision (j+1)k give the integer displacement P=D^(-k)(t-a). It is divisible by 2^(sk+1), 3^k, and M. The first-hit height of a+P is P+D^(-k)(a+E_M). The polynomial bound on E_M lets M grow as exp(delta k) while this additive correction vanishes. Taking the prime-to-six part of the lcm of all integers up to a sufficiently small multiple of k gives simultaneous agreement at all those conductors. Binary and ternary precision are already linear in k.

The coordinator reread the pinned PR215 progression theorem and its stated logarithmic routing budget. It is an imported source-qualified written result, including its upstream mixing inputs. This review does not promote it to a locally formalized theorem.

## 2. One temperature for every selected phase

An arbitrary signed scale law requires multiple fundamental phases at one common temperature. Independent choices of large endpoints would not establish that. The actual displacement has the form P(k,e)=D^(-k)(C2^e+B), with fixed C>0 and B during each stage's routing choice. At lap k, legal e form one class modulo a nested modulus L_k.

Choose successive lap counts by irrational rotation of log_2 D modulo the preceding L_k. Each desired difference of exponents is a multiple of that preceding modulus and approximates the required logarithmic ratio of phase sizes. After choosing the finite list of laps, choose one sufficiently large final legal exponent and solve backward for all earlier exponents. Nestedness preserves every congruence. The phase displacements then have the prescribed ratios, and q=s_1 P_1 is one temperature for the whole finite configuration. Rounding q to an integer is harmless.

At a signed ancestor x and a fixed discrete scale ratio R, the genuine source is n=x+RP. The limiting scale-normalized weight is v^p exp(xv), where v=q/n tends to the chosen positive phase divided by R. Distinct signed sites can be separated at one fixed residue modulus; at one signed site distinct fundamental seeds and lap indices have distinct limiting reciprocal heights. Thus the approximation uses a set of distinct ordinary integers, not multiplicities assigned to the same integer.

The sum over all lap scales at a fixed negative x is uniformly O(|x|^(-p)) for p>1. Summing over the distinct signed integer sites therefore converges. Finite-site and finite-scale truncations are uniform in the fundamental phase. Equal-weight empirical measures on distinct phases approximate any finite seed measure, including atoms through nearby distinct phases. This justifies quadrature, normalization, and a diagonal weak limit on the product of the nonnegative real line and the full profinite completion.

In particular the continuous gamma signed law is the limit of exact Gibbs weights on selected finite sets of terminating positive integers. This is not a statement about normalizing over all positive integers.

## 3. The same controls occur inside every fixed true precursor cone

The extension replaces the terminal target one by any fixed positive odd unit b. If b is in a hypothetical escaping component, use its genuine infinite corrected height H(b) and transport it homogeneously along first-hit paths. This gives exactly the original escape height at all actual precursors, rather than an artificial terminal observable.

For one signed phase the positive routing theorem can be applied directly at modulus 3^((j+1)k)M. It supplies t in the required class reaching b within O(k) clocks. The displacement P=D^(-k)(t-a) has lower and upper exponential bounds in k. Each fixed finite collection of translated signed sites consequently consists of positive sources of size exp(Theta(k)), with binary and ternary matching depths proportional to log of their sizes. No uniform bound on the additive height defect of t is needed here.

The exact identity is that every weight in this phase equals the same factor [H(t)/(t-a)]^(-q) times n^(-p)(1+x/(RP))^q. That common factor cancels on normalization of the finite phase sample. For multiple phases, use the previous synchronized last-gap construction with y_e=(2^e b-1)/3. The terminal factor is F(b)^q times a residual correction whose logarithm is O(|B|D^(-k)). Choosing the minimum lap count after the finite routing data makes this correction uniformly negligible. Thus every classified signed scale law can also be realized by selected finite samples inside each fixed true escape precursor cone, conditional on an escape component existing.

The packet then evaluates the full cone, which prevents confusing that realization with the unrestricted law. The sources 2^r b have exactly F(n)=F(b). Every other first-hit path has an odd departure at some m no larger than its source n and pays at least exp(-1/(4n)) in F(n)/F(b). Summing n^(-p) exp(-q/(4n)) gives an absolute O_p(q^(1-p)) remainder. The cone partition function is therefore

F(b)^q times [b^(-p)/(1-2^(-p)) + O_p(q^(1-p))].

At fixed b its full conditional law tends in total variation to the ordinary dyadic ladder. The relative error is small when b^p q^(1-p) tends to zero. In an escaping component, every fixed cone has exponentially vanishing share of the global partition function, because a fixed later forward state has strictly larger survival factor. A moving-root estimate that survives this suppression remains necessary. The selected signed laws alone supply no contradiction.

## 4. Exact reduction of growing parity blocks to a p-adic series

For nonempty parity words P_i, fixed bridges D_i and linearly growing repetition counts, center each phase at the rational fixed point c(P_i) of its affine map. The centered stage recursion is exactly

u_(n+1)=A Q^n u_n + sum_i B_i S_i^n,

with Q=3^U/2^L. A coefficient B_i vanishes precisely when the bridge carries the preceding fixed point to the next one. Distinct surviving S_i have distinct binary valuations strictly within one Q-scale interval; their ratios are consequently outside all integral powers of Q.

Dividing by the accumulated stage slope and telescoping in the binary metric gives the source address as a rational constant minus a rational linear combination of f_Q(S_i/A), where f_Q(z)=sum_(n>=0) Q^(-n(n+1)/2) z^n. The final normalized state tends to zero because it is binary integral and the accumulated inverse binary norm grows quadratically in the stage number. No real value of this convergent binary series is substituted.

The coordinator rendered and visually inspected the original Vaananen-Wallisser scan on printed pages 199, 200 and 201. Page 199 gives exactly this series normalization. Pages 200-201 state the rational-q, finite-prime linear-independence measure with pairwise argument ratios outside q to integral powers. The finite-prime bound includes the extra exponent one. The parameter gamma is 1-L log(2)/log(max(2^L,3^U)); the threshold and explicit theta in the packet match the displayed primary theorem at derivative order zero. The original full proof was not reproduced, and no Lean formalization of this external theorem is claimed. The scan's exact SHA-256 is recorded separately.

If l bridge defects are nonzero and gamma is below the stated threshold Gamma_l, the linear-independence measure rules out every rational binary-adic source. Clearing fixed template denominators gives an effective logarithmic bound on how many native bits a rational source of given height can match. In the one-interface case, U at most L makes the threshold automatic. Three exact integer inequalities give the uniform leading constant 49, with a template-dependent additive constant.

When U=0, the repeated words are all zero blocks. Native rational states retain a fixed odd denominator. Their real values at stage starts are bounded because the stage slopes contract and the bridge forcing is bounded. An unbounded leading run of zeros then forces an eventually zero numerator, incompatible with a subsequent odd symbol. For ordinary integer starts a direct contraction estimate also gives the required logarithmic exit bound. This case does not misuse the published theorem's numerator condition.

If every bridge defect vanishes, all phases are native on the same periodic rational orbit. For one repeated word and one bridge, compatibility is exactly the common primitive-period exception. The source packet gives prior credit to the earlier muaijaz single-code Tschakaloff application. The new scope is arbitrary fixed parity blocks, linear ramps and bridges, the exact compatible exception, permitted multiple interfaces and an explicit finite exit bound. Freely perturbed block lengths and unrestricted aperiodic tapes remain outside the result.

## Verification record

The fresh StaircaseAffine build and separate import checked six selected roots: centered affine powers, bridge coordinates, valuation separation, finite telescoping, the integer certificates for 49, and a cleared first-hit difference. The exact checker independently compared truncated series to full finite native inverses for 3,063 rows from 1,021 templates. No finite experiment is used to certify an infinite rational-address exclusion.

The publication includes both checkpoint 18 and checkpoint 19 packets. Checkpoint 18 has its own clean 521-file scientific checkout receipt; checkpoint 19 is validated again after this review and the signed-source additions. These repository checks concern structure, frozen identities and bounded regressions, not proof of the infinite mathematics.
