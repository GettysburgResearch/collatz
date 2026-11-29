# A decidable prime-factor comparison equivalent to ordinary convergence

**PROPOSED, source-qualified written consequence.** Define the finite bit
\[
 F(u)=\mathbf1_{\{\exists\,0\le i\le 5(1+\lfloor\log_2 u\rfloor): T^i(u)=1\}} .
\]
Sample uniformly among the squarefree semiprimes \(n=pq\in(Y,2Y]\) with smaller prime \(p\in(\exp((\log Y)^a),\exp((\log Y)^b)]\), where \(2/3<a<b<1\). Denote probabilities under this actual sampling by \(\mathbb P_Y\), and let \(b_1\) be the ordinary natural convergence density provided by the cited minimum law. Put \(s_Y=\mathbb P_Y(F(p)=1)\). Then
\[
 \mathbb P_Y\{F(pq)\ne F(p)\}
   = b_1(1-s_Y)+(1-b_1)s_Y+o(1).                                    \tag{1}
\]
The error goes to zero without RH or any prime marginal limit. In particular
\[
 \text{Every positive source reaches 1}
 \quad\Longleftrightarrow\quad
 \liminf_{Y\to\infty}\mathbb P_Y\{F(pq)\ne F(p)\}=0 .                 \tag{2}
\]
Under convergence the limit in (2) exists and is zero. A single counterexample forces a discrepancy fraction at least \(\min(b_1,1-b_1)>0\) asymptotically in every sufficiently large octave (meaning that its liminf is at least this constant). Both observations in (2) are finite and computable. The proof leaves the displayed vanishing criterion open.

## The ordinary and semiprime clocks

Use the joint ordinary minimum-and-clock theorem as in PR217. For an input taken uniformly up to \(Z\), its first date attaining its true global minimum is \(\mu\log Z+O_P(\sqrt{\log Z})\), \(\mu=2/\log(4/3)<5/\log2\). Its minimum is 1 precisely on the known basin, which has density \(b_1\). The same tightness applies on \((Y,2Y]\), or on \((Y/2,3Y]\), by bounding each bad count by the corresponding count up to \(3Y\). It follows that for either common deadline
\[
 K_- =5(1+\lfloor\log_2 Y\rfloor),\qquad
 K_+ =5(1+\lfloor\log_2(2Y)\rfloor)
\]
the ordinary fraction of the octave hitting 1 by that clock tends to \(b_1\). Basin members failing to hit by \(K_-\) are contained in the vanishing late-minimum event. Sources outside the basin can never hit. [PR217, original limit and precise source hash](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/collision/CRITICAL_TAIL_WITHOUT_PACKING.md) · [Leen, *Fate–clock invariance principles*, primary source](https://doi.org/10.5281/zenodo.23269488).

Apply [weighted semiprime sampling](WEIGHTED_SEMIPRIME_SAMPLING.md) at \(D=1\) to these two fixed-deadline visit bits. Each has normalized mean \(b_1+o(1)\) and is asymptotically independent of every bounded weight depending only on the exact smaller prime. The two common bits are nested, so their difference has mean \(o(1)\); between them lies the actual variable-deadline \(F(pq)\). Thus this actual product bit is also within \(o(1)\) in total variation of its independent product with the smaller-prime coordinate. Taking that coordinate's bit \(F(p)\) proves (1).

## The forward implication in (2)

Assume full convergence. Then \(b_1=1\). The mean for \(F(pq)\) tends to one by the preceding proof. The fact that \(F(p)\) also tends to one needs extra care: full convergence gives some finite time at each prime, while the bit tests a specified logarithmic deadline.

On a prime octave \((Z,2Z]\) use the common deadline \(K_-(Z)\). The fraction \(e\) of ordinary inputs in \((Z/2,3Z]\) failing it tends to zero by the same first-minimum clock bound and \(b_1=1\). The event of failing a common visit to 1 is constant on every early-fused pair from \((Z,2Z]\) and its positive shifts up to \(Z^{1/2}\). In fact all members stay greater than 1 through \(t=\lfloor(\log_2 Z)/4\rfloor\). PR220, equation (3) with its multiplier \(D=1\), gives failure proportion \(O(e^{1/3}+(\log Z)^{-1/2})=o(1)\) among primes in \((Z,2Z]\). That proof uses a two-sided interval upper bound and a sparse failure charge; it needs no prime lower bound in short intervals. The variable prime deadline is at least the common one. [PR220, exact upper sampling and its hypotheses](https://github.com/GettysburgResearch/collatz/blob/330dc8f7f1f7e970ad52b2835bf151cc71e44030/research/semiprime-factor-clocks-20261128/README.md).

Consequently the reciprocal mass of slow smaller primes in the selected factor band is \(o(\log\log Y)\). To see uniformity, bound each complete dyadic block by its prime-octave failure proportion times \(O(1/\log Z)\) and sum. The supremum of those proportions for \(Z\ge\frac12\exp((\log Y)^a)\) tends to zero. The two boundary blocks may be included in full. The relevant dyadic reciprocal upper sum is \(O(\log\log Y)\). For each \(p\), the prime count for \(q\) is \(O(Y/(p\log Y))\); the unmarked family has order \(Y\log\log Y/\log Y\). Hence \(1-s_Y=o(1)\). This proves the forward implication.

If a counterexample exists, the basin of 1 and its complement both have positive lower density by the positive-predecessor theorem. An orbit in the complement contains an odd positive unit, whose full predecessor set lies in the complement. Thus \(0<b_1<1\), and the right side of (1) is at least \(\min(b_1,1-b_1)+o(1)\) independently of \(s_Y\). This proves the reverse implication. [Mazur, positive predecessor density, Theorem 1.1](https://www.proofatlas.ai/papers/positive-lower-density-collatz-predecessors/paper-v1.pdf).

The symmetric mismatch in (1) is essential here. For a counterexample we have not proved that \(s_Y\) stays positively away from both endpoints. The RH-based Paper 233 treats a wider prime-factor population, identifies prime marginals, and obtains the one-direction mismatch \(b_1(1-b_1)\). Its finite five-binary-digit budget is used here with the same shortcut convention. [Paper 233, §§1–4](https://rstation.ai/problems/collatz/papers/233).

## A corresponding critical-grade target

Counted fusion preserves *both* the endpoint at the common time \(t\) and the total odd departures up to \(t\). Thus two counted-fused sources have equal endpoints and equal grades at every common clock \(h\ge t\). The proof of (1) in the sampling note consequently applies to any bounded function of the joint actual grade and endpoint, including a scale-dependent test. Each deterministic fixed final clock is permitted; no independence of its future steps is asserted.

For example fix \(z>0\), take \(h=\lfloor\mu\log(2Y)\rfloor\), and test the event \(2(a_h-h/2)/\sqrt h\le-z\) on this octave. Its semiprime fraction differs by \(o(1)\) from its ordinary octave fraction even after conditioning on any smaller-prime selection carrying a positive fraction of the band. A cutoff-through-\(X\) consumer must assemble whole octaves at the *same* terminal \(h_X\), or prove a clock-stability estimate; the sampling theorem permits a common \(h_X\) on each of finitely many upper octaves, but separate moving deadlines cannot be silently identified. This does not evaluate the critical tail itself.

The possible source of a zero upper bound in (2) would be a genuine cancellation theorem for the actual product and factor trajectories at their own deadlines. Factoring \(pq\), the proved negative-drift first passage below its larger factor, and independence of initial residues are insufficient to imply that upper bound.
