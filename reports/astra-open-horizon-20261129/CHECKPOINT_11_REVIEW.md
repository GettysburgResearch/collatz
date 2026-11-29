# Checkpoint 11 — prime-source transfer and a nonperiodic density control

**Independent coordinator reconstruction, 29 November 2026.** The two packets have different scopes. The prime theorem concerns actual positive integers and classical prime-distribution inputs. The mixed-component theorem is a countercontrol with separately evaluated real, binary and ternary coordinates. It is not an ordinary counterexample.

Frozen agent source identities:

| Packet | Local source commit | Reviewed statements |
|---|---|---|
| [Prime parity transfer](../../research/astra-open-horizon-20261129/explorer_b/PRIME_PARITY_TRANSFER.md) | 8ae0eeb6a6441c3b14e2ee05d79b9bff86111c0b | Equations (1)–(9), the prime Brownian consequence and the stated horizon limitations |
| [Nonperiodic mixed density](../../research/astra-open-horizon-20261129/explorer_a/NONPERIODIC_DENSITY_AND_SIBLINGS.md) | 59f5632bfb3f0453ca9e0e74ba3e31589e21e307 | Equations (1)–(10), ordered product estimate, linear counting and sibling conclusions |

These are local shared-object identifiers; publication uses different commit ancestry. The [source fingerprints](CHECKPOINT_11_SOURCE_FINGERPRINTS.json) identify the actual bytes.

## Prime-source theorem

**Verdict: VERIFIED as a written deduction from the stated classical inputs, at the finite horizons claimed.** No Collatz convergence input is used in this packet.

For a bounded parity-word test, group prefixes by their odd count and their full remaining continuation function. This is essential: the method does not apply to every arbitrary subset of all parity words. A fixed number of block counts has polynomially many groups, uniformly even when the bounded test on the count vector changes. A cumulative barrier needs only the current count and a crossing flag.

I reconstructed the primitive-character estimate directly. At exact conductor \(2^k\), split after \(s=\lceil k/2\rceil\) bits, with \(r=k-s\). On the subgroup \(1+2^s\mathbb Z\), primitivity makes the additive frequency odd. The exact affine lift sends the remaining parameter to \(3^a j+B\). Within a prefix group, \(a\) is fixed, so the transformed frequency \(\kappa(c3^a)^{-1}\) has multiplicity at most \(2^{s-r}\). If the group has probability \(P_\ell\), its contribution is at most
\[
 \bigl(P_\ell\,2^{1-r}\|g_\ell\|_2^2\bigr)^{1/2}.
\]
Summing by Cauchy and applying conditional Jensen gives
\[
 |\widehat H(\chi)|\le
 \bigl(2^{1-r}S_s\,\mathbb E|H|^2\bigr)^{1/2}.
\]
The square-root event-probability factor is therefore retained, rather than replaced by one.

Character orthogonality on a finite dyadic unit group gives the bilinear factor
\[
 R^{-1/4}(1+R/M)^{1/2}(1+R/N)^{1/2}.
\]
For \(MN\asymp X\), \(\min(M,N)\gg X^{1/3}\), its three ranges are bounded by \(R^{-1/4}\), \(X^{\beta/4-1/6}\), and \(X^{3\beta/4-1/2}\) when \(R\le X^\beta\). Both latter exponents are negative below \(2/3\). This verifies the large-conductor part without assuming that the product is uniformly distributed in every residue.

I also checked the Vaughan decomposition used in (6). The genuinely short part is handled by complete-period cancellation; its two incomplete ends cost the event's \(L^1\) mass. The remaining factors both exceed a constant times \(X^{1/3}\), and the divisor and logarithmic coefficients have the required second-moment bounds. A product cutoff is separated by Perron's formula at a half-integer endpoint. The stated height \(X^3\) leaves \(O(X^{-2})\) pointwise error on the relevant rectangles, and the integral costs only logarithms. Thus partial rectangles do not introduce a hidden loss of the power saving.

For low conductors, the absolute-error statement uses Siegel–Walfisz. The relative rare-event result uses the stronger fixed-kernel progression asymptotic at a dyadic modulus at most \(X^{1/4}\). I read [Thorner–Zaman, Corollary 3.1 and (3.2), printed pages 6–7](https://arxiv.org/pdf/2108.10878) directly: the squarefree kernel is two, the exceptional-zero qualification disappears for sufficiently large such modulus, and the fixed exponent margin gives a uniform relative error in every reduced class. Nonnegativity then permits summing even a very rare low projection. This verifies the source interface; it is not a new proof or formalization of that prime number theorem.

For the barrier event, rotation after the unique least prefix sum gives at least a \(1/t\) share of the fixed-grade words with all partial homogeneous gains greater than one. The terminal binomial upper and this lower bound give
\[
 p=2^{-It+O(\log(t+1))},\qquad
 I=1-H_2(\log_3 2).
\]
The physical affine correction is checked at every date. With \(q\) odd steps by date \(j\), moving all one positions to the right gives
\[
 A_j\le 2^{j-q}(3^q-2^q).
\]
When \(3^q<2^j\), this is at most \(2^{(2-\log_3 2)j}<X\) throughout the stated horizon. The integer gap \(2^j-3^q\ge1\) then forces strict descent of every source in the octave. The event is consequently the literal first-descent event, not merely a coefficient surrogate.

Dividing the error in (7) by \(p\), the restrictive inequality is
\[
 \frac16-\frac\beta4>\frac{\beta I}{2},
 \qquad
 \beta<\frac{2}{3(1+2I)}=0.6060116\ldots .
\]
The other conductor range, incomplete-period term and prime powers have a strict margin. This proves the relative law below that horizon. The absolute block-count law extends to every fixed horizon below \((2/3)\log_2X\).

The claimed functional Brownian limit also has a valid tightness argument: an interval-oscillation event needs only two counts and one crossing flag. Its continuation family remains polynomial. A fixed mesh, the fair-walk maximal inequality and then mesh refinement give tightness. For arbitrary separate marks on two ordinary factors, the large-conductor estimate is uniform. Each fixed nontrivial conductor disappears after smoothing by the growing first block's binomial count. A bounded first block would not suffice.

I read [Freelan 209, Sections 1–2 and the prime-distribution interface in Section 5](https://rstation.ai/problems/collatz/papers/209) to check the comparison. Its unrestricted smaller-orbit meeting clock and mixed-modulus transfer are distinct. No exhaustive priority claim is made here. The new finite theorem does not allow substitution of an arbitrary complete fate label for a polynomial-continuation parity test.

## Nonperiodic mixed-component theorem

**Verdict: VERIFIED as a source-qualified written countermodel.** It uses the previous mixed and Haar-counting packets and the named external finite-profile and precursor inputs.

The affine state \(\phi(z)=2^d(z+1)+v\), \(v=\phi(-1)\), is useful because all denominator-three legality is carried by \(v\). Pulling through reference exponent \(b\) and competing exponent \(e\) gives exactly
\[
 d'=d+e-b,\qquad
 v'=\frac{2^e[v+2^d(1-2^{1-b})]-1}{3},
 \qquad\text{weight }2^{b-e}.
\]
The new slope is a dyadic unit in \(\mathbb Z_3\), so a nonintegral constant cannot be repaired by choosing the ternary seed. Conversely an integral constant gives the legal branch for every seed. The word still determines its binary valuation history. Thus these states describe the synchronized competing paths rather than a larger formal family.

For a string of reference ones, the mass is \((2/3)^n\rho_n(v)\). I read the [Mahler maximum result and Weaver's exact audit in post 16](https://rstation.ai/r/collatz/posts/16#comment-BuMLQv7vEKZ8xwMp): it gives the uniform \(5/3\) operator bound used here. The external 27-row certificate was not replayed in this pass.

For the decay off \(v=-1\), the first-arrival argument must separate a possible periodic leaf before summing disjoint precursor basins. I checked that separation, the injective unit-sibling charge and the exceptional sibling equal to the target. On the positive side the lap multiplier is below one and yields a polynomial target bound. On the reflected side, any other cycle has sites at least three and each odd factor at most \(9/8\); summing possible laps still leaves exponential decay after division by \((3/2)^n\). The required reflected precursor floor and simple-path packing are explicitly in [Freelan 200, Lemmas 4.1–4.2 and Proposition 4.3](https://rstation.ai/problems/collatz/papers/200). Their inputs remain written external results.

The measures \(\mu_d\) obtained by arbitrarily long one-runs have exponentially small burst tails. Their first coordinate and the logarithm of the virtual height also have exponential tails: split by burst length, then apply a geometric-exponent moment bound. This justifies replacing the one-run operator by its projection on the two specific measures used later. It does not assert uniform convergence on the whole infinite state space.

The decisive cancellation \(PD\mu_d=0\) for \(d\ge1\) is genuinely pathwise. In shifted height \(Y=z+1\), every alternative letter is
\[
 Y\mapsto 2^{1-e}(3/2)Y+1-2^{1-e}.
\]
From zero, the first output is strictly below one; after another \(k\) letters it stays strictly below \((3/2)^k\). Propagating a nonidentity fixed-point partner across the isolated two would require at least that value. At the identity, the surviving cloud is \(\mu_0+\eta\), and every component of \(\eta\) is killed by the next projected defect. Thus \((PD)^j\mu_0=\mu_0+\eta\) for \(j\ge1\).

I reconstructed the ordered telescope. The error at position \(k\) is multiplied by at most \(M^{k-i}\), whereas a one-run of length at least \(Kk\) makes it \(O(e^{-cKk})\). Choosing one fixed sufficiently large \(K\) gives a uniform bound for every contiguous finite block, including partial runs at either end. This is stronger than controlling only a subsequence of completed runs. Positive-layer reciprocal scales are summable, and the previous Haar inverse-counting theorem can consequently be applied by dominated summation. Its finite-offset approximation also supplies exact inhomogeneous real-height density for each precursor tree, simultaneously over the countable vertices.

The correction recurrence keeps the real tail correction strictly between one and two, and the run length is only \(O(\sqrt j)\). The model may therefore be nonperiodic and tame while retaining positive density along its single escaping spine. Off-spine sibling precursor sets are pairwise disjoint, so their densities have finite sum. Dividing by the spine's positive density floor proves the summability of the relative gains. The finite-profile maximum gives the claimed growing excess over the atom at physical ternary depth.

This countermodel satisfies much more than a power-summability identity. It still uses three separate evaluations of the initial coordinate. Every finite diagram has ordinary positive lifts, but no one integer is selected to carry the entire infinite graph. The ordinary diagonal remains indispensable.

## Local execution

The [coordinator replay receipt](CHECKPOINT_11_COORDINATOR_REPLAY.json) records fresh source compilation and separate import checks for four SignedShadow roots and three PrimeParitySplit roots, under Lean 4.36.0 with warnings as errors. This brings the cumulative selected finite/algebraic count to **71**. The statements use only standard axioms.

The prime packet's Python checker was copied to a fresh directory and run with assertions enabled. It reproduced 16,382 exact affine/character lifts through level 14 and the finite descent checks. Its prime-octave comparison is an illustration, not evidence for the asymptotic theorem. Neither those computations nor the seven Lean roots formalize the number-theory estimates, operator limits or infinite density construction.

No individual escaping ordinary orbit or additional positive cycle is excluded by this checkpoint.
