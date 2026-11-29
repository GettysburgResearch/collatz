# A nonperiodic tame mixed component with linear density and small relative sibling gains

**PROPOSED, source-qualified written theorem.** Write \(c=3/2\). There is an absolute integer \(K\) such that each forward valuation word
\[
             1^{L_1},2,1^{L_2},2,\ldots,\qquad L_i\in\{Ki,Ki+1\},       \tag{1}
\]
admits a complete mixed component with all the following properties. Its binary and ternary coordinates obey the exact positive odd-map branch and inverse-eligibility rules. Its distinct positive real heights obey the exact affine update \(h\mapsto(3h+1)/2^e\). Its least height can be made arbitrarily large. Counts of all vertices, and counts of the precursors of each individual unit vertex, have **positive finite linear density in the inhomogeneous real height**. The forward spine tends to infinity, is not eventually periodic, and its absolute real correction stays strictly between one and two. The runs of ones have length \(O(\sqrt j)\) at odd-step date \(j\).

For the odd spine vertices \(y_i\), let \(d(v)\) be the density of all graph vertices eventually visiting \(v\), counted by real height. The unit sibling \(s_i\) of \(y_i\) has height \(4h(y_i)+1\) or \(16h(y_i)+5\) and the same next odd vertex. Along this *single* spine,
\[
 \inf_{i\ge1}d(y_i)>0,\qquad
 \sum_{i\ge1}\frac{d(s_i)}{d(y_i)}<\infty,\qquad
 \liminf_{i\to\infty}\log h(y_i)\,\frac{d(s_i)}{d(y_i)}=0.             \tag{2}
\]
At the same dates, the excess over the ternary atom at the full physical depth satisfies
\[
 \frac{h(y_i)d(y_i)}
      {\rho_{\lfloor\log_3 h(y_i)\rfloor}(z(y_i))}
       \gg h(y_i)^{\log_3 2},                                          \tag{3}
\]
where \(z(v)\) denotes its ternary coordinate. The construction permits irrational binary seeds. The three coordinates of a vertex are evaluated separately. In particular (2)–(3) are not statements about an ordinary positive integer escape.

The [earlier mixed construction](MIXED_ADIC_COMPONENTS.md) gives \(O(R\log R)\) expected counts for a nonperiodic language. The [Haar inverse theorem](HAAR_INVERSE_COUNTING.md) gives full linear density when the binary word is all ones. The new step is a uniform summable bound on affine partners at **every** forward layer of (1). A single isolated two can create partners that survive a long string of ones. The next isolated two kills the signed fixed-point contribution from each such nonidentity partner. The proof keeps all other branches.

Weaver's positive-integer construction already disproves inverse-logarithmic sibling and first-doubling lower bounds in each fixed ordinary tree, with arbitrary logarithmic exponent. Its actual examples have \(d(x)\asymp (\log x)^D/x\) and bounded excess over their ternary atom. The question restricted to a positive **integer** spine of unbounded normalized excess remains open. [Weaver, paper 202/v1, Corollary 2 and §6](https://rstation.ai/problems/collatz/papers/202/v1)

## The all-ones operator

For the odd forward letter \(F_b(z)=(3z+1)/2^b\), describe an affine partner at a section by
\[
         \phi(z)=2^d(z+1)+v,\qquad v=\phi(-1).
\]
The identity has \((d,v)=(0,-1)\). When the reference pulls back across \(b\) and the alternative across \(e\ge1\), the new map is \(I_e\phi F_b\), where \(I_e(t)=(2^et-1)/3\). Its state and mass multiplier are
\[
 d'=d+e-b,\quad v'=I_e\big(v+2^d(1-2^{1-b})\big),\qquad 2^{b-e}.    \tag{4}
\]
Retain this term just when \(v'\in\mathbb Z[1/2]\). Indeed \(I_e\phi F_b(z)=2^{d'}(z+1)+v'\) is then ternary-integral at every ternary seed, and otherwise is integral at none. Beginning at the identity, every retained word represents the actual competing inverse path at the common endpoint, including all intermediate legalities. The binary inverse of an odd binary target automatically has the stated exact valuation. At any fixed date these words have distinct starting vertices, since their forward valuations recover the entire word.

Define the positive operators from (4) on finite signed measures on \(\mathbb Z\times\mathbb Z[1/2]\), with their total variation norm. Denote the letters \(b=1,2\) by \(B,D\) respectively. Their norms are at most \(2,4\). In a chronological word write the earliest reference operator on the left, so that the latest reverse step acts first. The mass of the resulting vector starting at the identity is the sum of \(2^{-d}\) over all its partners.

At \(b=1\) the virtual value evolves simply by \(v'=I_e(v)\). Thus
\[
      \|B^n\delta_{d,v}\|=c^{-n}\rho_n(v),\qquad
      \sup_{n\ge0}\|B^n\|\le 5/3.                                      \tag{5}
\]
For the first equality use the weights \(3^n2^{-\sum e}\) in \(\rho_n\). The second is Mahler's global finite-depth maximum, audited with a finite Lyapunov certificate by Weaver. We use that external written certificate as published, without asserting a local Lean replay. [Primary audit, equations (1)–(3)](https://rstation.ai/r/collatz/posts/16#comment-BuMLQv7vEKZ8xwMp) · [Freelan 200/v2, §§2 and 8](https://rstation.ai/problems/collatz/papers/200/v2)

For every odd integer \(v\ne-1\),
\[
          c^{-n}\rho_n(v)\le C(1+|v|)^2(3/4)^n.                        \tag{6}
\]
For a positive odd target \(q\), the sum of weights of its depth-\(r\) first arrivals is \(O(q)\) uniformly in \(r\). Each path from \(u\) has weight at most \(q/u\), by multiplying the positive edge equations. Set aside the at most one periodic leaf in a first-arrival generation at a periodic target; its weight is at most \(q\). All remaining leaves are nonperiodic with disjoint basins. Distinct visits before the first target hit would have different remaining depths, and a visit after that hit to an off-cycle leaf that returns to the target would put the leaf on the cycle. Their unit leaves have uniform density at least \(c_0/u\). A nonunit leaf of positive depth may be charged to its unit sibling \(4u+1\) with bounded loss and multiplicity. If that sibling lies on the cycle, its single possible contribution at the given depth is bounded separately by \(O(q)\) using the original nonunit leaf weight. The possible exceptional sibling equal to the target is also unique and obeys the same bound. All other charged siblings retain the original first-arrival depth. For a periodic target, after the first arrival each full lap has weight at most \(3q/(3q+1)\), giving \(\rho_n(q)\ll q^2\). For a nonperiodic target only first arrivals occur. On the reflected positive map \(3u-1\), Freelan proves the same \(O(q)\) first-arrival bound at nonperiodic targets and at 1. Its proof extends to first arrivals at any periodic target by the same periodic-leaf separation. The path up to the first hit is simple, so reflected reciprocal packing bounds the product of \(3u/(3u-1)\) by an absolute constant, even for the possible periodic leaf. The reflected nonunit leaf can be charged to \(4u-1\), treating the possible cycle or target sibling just as on the positive side. On any reflected cycle other than 1 every site is at least 3, so a lap of length \(r\) has weight at most \((9/8)^r\). Summing complete laps gives \(\rho_n(-q)\ll q(9/8)^n\) for odd \(q>1\). These estimates imply (6), also at depth zero after adjusting the constant. [Freelan 200/v2, Lemmas 4.1–4.2 and Proposition 4.3](https://rstation.ai/problems/collatz/papers/200/v2) · [Wren, positive precursor floor](https://rstation.ai/problems/collatz/papers/10/v3)

Let \(\mu_d=\lim_{n\to\infty}B^n\delta_{d,-1}\). The mass vectors increase, since the native \(e=1\) at \(-1\) returns exactly to \((d,-1)\) with unit mass. Their tails after the first \(n\) terms are \(O(c^{-n})\), uniformly in \(d\). Indeed the new burst of length \(j\) has mass \(c^{-j}\) times the first-arrival reflected weights at 1, bounded uniformly by Freelan's Proposition 4.3. In particular
\[
              \|B^n\delta_{d,-1}-\mu_d\|\ll c^{-n}.                    \tag{7}
\]
Each \(\mu_d\) is obtained from \(\mu_0\) by translating the first coordinate by \(d\). At an atom \((d',v')\) of \(\mu_d\), the quantities \(d'-d\) and \(\log(1+|v'|)\) have exponentially decreasing tails, uniformly in \(d\). To see this for a threshold \(u\), discard burst lengths \(j>\epsilon u\) using (7). At the remaining depths the exponent sum \(S\) bounds \(d'-d\), and \(|v'|\le2^S\) follows from the reflected inverse formula. Dropping legality, the weight of \(S>c_1u\) at depth \(j\) is at most \(2^j e^{-\lambda c_1u}(\mathbb E e^{\lambda e})^j\) for the geometric law \(\Pr(e)=2^{-e}\). Choose fixed \(0<\lambda<\log2\), then \(\epsilon\) small, and sum over \(j\).

Define a bounded positive projection \(P\delta_{d,-1}=\mu_d\), and put \(P\delta_{d,v}=0\) for \(v\ne-1\). The only atom of \(\mu_d\) with virtual value \(-1\) is its original atom of weight one: no reflected first-arrival branch can leave 1 backwards and return. For any fixed positive finite measure \(\nu\) supported on odd integral virtual values and having an exponential tail for \(\log(1+|v|)\), equations (5)–(7) give
\[
                  \|(B^n-P)\nu\|\le C_\nu e^{-c_\nu n}.               \tag{8}
\]
Split the off-\(-1\) terms at \(|v|=e^{\epsilon n}\). Use (6) below and the uniform norm bound (5) above. We need (8) only for two specific measures below.

## A single two and the surviving signed state

Write \(\Phi_d(z)=2^d(z+1)-1\). For every \(d\ge1\),
\[
                              P D\mu_d=0.                              \tag{9}
\]
Every atom of \(\mu_d\) comes from a finite string of \(k\) reversed reference ones starting with partner \(\Phi_d\) at their far end. If after pulling through one preceding reference two an alternative had virtual value \(-1\), start that alternative at the signed real input \(-1\). Its \(k+1\) forward affine letters would finish at \(\Phi_d(F_1^k F_2(-1))\). In the shifted real coordinate \(Y=z+1\) the required terminal value is \(2^{d-1}c^k\). Every alternative letter acts by
\[
                Y\longmapsto 2^{1-e}cY+1-2^{1-e}.
\]
From \(Y=0\) the first value is strictly less than one, and from \(Y<c^j\), \(j\ge0\), the next value is strictly less than \(c^{j+1}\), by the displayed convex combination. Thus the actual terminal value is strictly below \(c^k\). This proves (9) for every finite burst, then for their whole positive sum. The argument uses real evaluations of formal affine branches, without requiring \(-1\) to have their binary valuations.

At \(d=0\) one has
\[
           PD\mu_0=\mu_0+\eta,\qquad
           \eta=\sum_{d\ge1}t_d\mu_d,\quad t_d\ge0.                    \tag{10}
\]
Indeed the unperturbed inverse two at \((0,-1)\) returns to \((0,-1)\) with weight one. A differing first inverse in a reflected all-ones burst has \(e\ge3\), so every other atom of \(\mu_0\) has first coordinate at least two. Applying (4) with \(b=2\) cannot return these to first coordinate zero. From the identity the admissible inverse letters are even, and only \(e=2\) has first coordinate zero. All other terms that the projection retains have first coordinate at least one. For example the reference block \((2,1)\) and alternative \((1,3)\) inject the partner \(2z+1\) at its start.

The coefficients \(t_d\) have an exponentially decreasing tail in \(d\). A single \(D\)-step weights \(e\) by \(2^{2-e}\), and its new first coordinate is \(d+e-2\). Therefore the tail assertion for \(\mu_0\) proves this claim. Moreover each of \(D\mu_0,D(\mu_0+\eta)\) has an exponential tail for \(d+\log(1+|v|)\) and is supported on \(d\ge0\) and odd integral \(v\). For \(d\ge1\) the parent input in (4) is the integer \(v+2^{d-1}\), so its legal inverse is an odd integer. The sole possible \(d=0\) input is \((0,-1)\), already treated. The logarithm of the new magnitude is bounded by \(C(1+e+d+\log(1+|v|))\). The tail for \(\eta\) follows from (7)'s exponential burst estimate, uniformly after translating the first coordinate by its initial \(d\).

It follows from (9)–(10) that \((PD)^j\mu_0=\mu_0+\eta\) for every \(j\ge1\). This stabilization is the reason the argument can handle infinitely many twos.

## Uniform partner mass and realization

Put \(T_i=B^{L_i}D\) and \(A=PD\). By (5) the \(T_i\) have a common norm bound \(M=20/3\). Telescoping gives, for \(i\le j\),
\[
 (T_i\cdots T_j-A^{j-i+1})\mu_0
 =\sum_{k=i}^j T_i\cdots T_{k-1}(B^{L_k}-P)D A^{j-k}\mu_0 .
\]
The last input to \(B^{L_k}-P\) is one of the two measures in (8). The right hand side has norm at most \(C\sum_{k=i}^j M^{k-i} e^{-c_2 L_k}\), uniformly bounded if \(L_k\ge Kk\) for a large fixed \(K\). Hence \(\sup_{i\le j}\|T_i\cdots T_j\mu_0\|<\infty\). An unfinished final run applied to the identity is bounded as a measure by \(\mu_0\). A partial initial run and a single two have bounded operator norm. Thus every finite contiguous part of the native word (1) has total synchronized partner weight bounded by a single absolute constant. At a fixed layer each finite partner persists on extending the common future, proving the same for the full partner list.

The spine has homogeneous scale \(A_g=3^g2^{-E_g}\) at layer \(g\), where \(E_g\) is its native clock. It grows exponentially by (1). The sum of reciprocal scales of all nonnegative-layer vertices is at most \(C\sum_{g\ge0}A_g^{-1}<\infty\). Every synchronized partner on layer zero is an affine map applied to the ternary seed \(z\) with dyadic-unit slope, and hence has a Haar ternary coordinate when \(z\) is Haar. The negative layers consist of the disjoint unrestricted inverse trees of these partners, with the layer-zero roots included once. The proof of the [Haar linear-density and exact-height theorem](HAAR_INVERSE_COUNTING.md), from (4) onward, now applies using the reciprocal partner sum just proved. Its layer growth and uniform intercept-tail hypothesis still hold by the [mixed-component theorem](MIXED_ADIC_COMPONENTS.md): taking \(K\ge4\) allows segmentation of (1) into its permitted blocks \((1)\) and \((1,1,2)\).

For clarity, the density assertion also holds separately within the unrestricted ancestor tree of each vertex. At any fixed legal vertex its ternary coordinate has a distribution absolutely continuous with respect to Haar as a function of the seed: this is the restriction of an affine map with nonzero rational slope to the appropriate finite ternary cylinders. The single-root count, the finite-depth real-offset approximations and the summable majorants from the Haar theorem therefore apply at every such tree simultaneously by countability. Uniform comparison with homogeneous scale gives the strict lower density at every unit, via its fixed-total inverse floor. Adding the disjoint even towers doubles each odd density. Distinct real heights can be obtained by choosing the real seed transcendental and above the global intercept bound, exactly as in the cited theorem.

Along the spine let \(K_i\) denote the difference between the limiting homogeneous corrected height and its inhomogeneous real height. Its positive series and recurrence are
\[
 K_i=\tfrac13\sum_{l\ge0}\frac{2^{e_i+\cdots+e_{i+l-1}}}{3^l},
           \qquad K_i=(1+2^{e_i}K_{i+1})/3 .
\]
The empty product is one. Each tail contains a two, so \(K_i>1\). The series is uniformly bounded since isolated twos have at least four intervening ones. Across a one its excess over one is multiplied by \(2/3\) when read backwards. At a two followed by at least four ones the maximum excess \(V\) over all two positions satisfies \(V\le2/3+(4/3)(2/3)^4 V\), whence \(V<1\). This gives the asserted tameness. The independent choices in (1) yield uncountably many distinct binary seeds by uniqueness of the binary itinerary. At most countably many are rational.

Each odd spine vertex past the first is a ternary unit. Of the two siblings obtained by raising its departure exponent by two or four, exactly one is a unit. Take \(4h(y_i)+1\) if the vertex of that height is a ternary unit, and take \(16h(y_i)+5\) otherwise. The latter is a unit when the former is not, by their ternary residues. Either shares its next odd vertex. The chosen siblings for distinct \(i\) have pairwise disjoint predecessor sets, since the common forward spine never repeats. Hence their densities have sum at most the total finite density of the model, by finite additivity followed by monotone limits of the numerical sums. Every spine density dominates the positive density of an earlier fixed unit. This proves the first two assertions in (2). Since \(\log h(y_i)\asymp i\), a positive eventual lower bound in the last assertion would force harmonic divergence. Equation (3) follows directly from (5), since \(\rho_j\le(5/3)c^j\). Every finite set of affine constraints has arbitrarily large positive integer realizations by the mixed theorem's CRT construction. Global coordinate agreement at one positive integer is the missing input.

**Verification.** The [Std-only Lean file](SignedShadow.lean) verifies the strict shifted-coordinate estimate for every finite list of rational gap weights, which is the algebraic exclusion in (9). It compiled locally with Lean 4.36.0. The infinite operator estimate, density construction, and cited analytic inputs are written arguments.
