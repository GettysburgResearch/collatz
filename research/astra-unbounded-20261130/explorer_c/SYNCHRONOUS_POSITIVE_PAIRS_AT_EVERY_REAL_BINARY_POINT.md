# Two positive rational first visits at one clock above every fixed sum

Fix ordinary integers \(S,n>0\). Use the usual parity extension of \(T\) to rationals with odd denominator. For every \(x\in\mathbb Z_2\), every real \(0<r<S\), every binary precision \(t\) and every real tolerance \(\epsilon>0\), there are two positive rationals \(u,v\in\mathbb Z[1/3]\) such that
\[
 u+v=S,\qquad u\equiv x\pmod {2^t},\qquad |u-r|<\epsilon .
\]
Both paths **first visit the exact integer \(n\) at the same raw clock \(s>t\)**, with the same total odd count \(K\). The reduced denominator of each initial rational is exactly
\[
           3^{K-\delta},\qquad \delta=\mathbf{1}_{3\nmid n}.
\]
Both initial rationals can be required nonintegral. Each incurs exactly \(\delta\) ordinary odd departures before its first visit to \(n\). When \(n\) is an odd multiple of three, their first ordinary odd entries are both \(n\) itself. The denominator is the largest possible under these synchronous constraints. The result uses the finite [two-sided integer-sum steering theorem](TWO_SIDED_ORDINARY_SUM_STEERING.md) for 22-tick and 11-tick word pairs.

Thus the diagonal rational points with these simultaneous first visits are dense in \((0,S)\times\mathbb Z_2\). A single sequence realizes both limits at any specified point. In particular, taking \(S=2a\) and \(r=x=a\in\mathbb N_{>0}\) gives symmetric positive rational brackets at **every ordinary integer**, including any hypothetical escaping source. The common target \(n\) is independently arbitrary.

## Sharp denominator and two asymmetric terminal templates

A length-\(s\), grade-\(K\) parity word has map
\[
           z\longmapsto (3^Kz+C)/2^s,\quad
           C=\sum_{i=1}^K3^{K-i}2^{d_i},
\]
where the \(d_i\) are the odd dates. For two words ending at \(n\), integrality of their starting sum gives
\[
 C_1+C_2\equiv 2^{s+1}n\pmod{3^K}.
\]
For \(K>0\) both carries are units modulo three. If \(3\nmid n\), their sum is nonzero modulo three, forcing both residues equal to \(2^sn\bmod3\). Both starting numerators therefore lose at least one factor three upon reducing their common denominator \(3^K\). For \(3\mid n\) the trivial upper bound \(3^K\) applies. The statement about maximal denominators concerns \(K>0\), which always holds in the construction.

Start with the terminal pair \((2^e n,2^e n)\), which takes \(e\) simultaneous even ticks to \(n\). Prepend a short equal-grade pair as follows.

* For \(3\nmid n\), choose arbitrarily large \(e\) with \(2^{e+5}n\equiv16\pmod9\). This exists because 2 generates the units modulo nine. Use four-tick words of grade two with odd dates \((0,1)\) and \((0,3)\), whose carries are 5 and 11. Their two initial values are \((2^{e+4}n-5)/9\) and \((2^{e+4}n-11)/9\). Their sum is integral. Their numerators have valuation exactly one at three, since \(2^{e+4}n\equiv8\pmod9\).
* For \(3\mid n\), choose any arbitrarily large \(e\). Use the two-tick words of grade one with odd date zero and one respectively. The two initial values are \((2^{e+2}n-1)/3\) and \((2^{e+2}n-2)/3\). Their sum is integral and they both have reduced denominator three.

Every inverse word is valid on every binary endpoint. For all large \(e\), all states through the short template preceding the common halvings are positive and exceed \(n\), by their positive leading multiples of \(2^en\). The first exact visit to \(n\) thus occurs simultaneously. An even tick preserves the reduced ternary denominator; an odd tick removes exactly one factor when that denominator is nontrivial. The number of genuine ordinary odd departures before the landing in these templates is consequently one and zero respectively. In both cases the starting sum \(B_0\to\infty\), and the ratio of the larger starting coordinate to the sum is \(1/2+\Theta(1/B_0)\). Both starting coordinates have denominator three, which ensures every earlier inverse branch still has nontrivial ternary denominator.

## Templates having prescribed limiting split

For each fixed \(0<\rho<1\) there are integral-sum terminal templates as above with \(V/B\to\rho\), preserving the first visits, equal total grades and exact number of ordinary odd departures. First consider \(1/2<\rho<1\), orienting each seed with its larger coordinate first. Prepend high reverse blocks when the current sum \(B\ge B_0\), and low reverse blocks when \(B<B_0\), as supplied by the two-sided theorem. Each step replaces \(B\) by \((B-b_v-b_w)/\lambda\), where the forward multiplier is either \(3^{14}/2^{22}\) or \(3^6/2^{11}\) and the sum of the two positive intercepts is less than 24. For sufficiently large \(B_0\) all sums stay in \([B_0/2,4B_0]\). Permuting the words leaves the integer-sum test unchanged. Attach the smaller intercept \(b_v\) to the larger coordinate. The exact change in its ratio \(R=V/B\) satisfies
\[
 R^- -R=\frac{R(b_v+b_w)-b_v}{B-b_v-b_w}
       \ge \frac{(R-1/2)(b_v+b_w)}{B-b_v-b_w}.
\]
Both block types have positive odd grades, so their finitely many intercept sums have a fixed positive lower bound. The successive excesses over \(1/2\) grow by a factor of at least \(1+c/B_0\) on each step until \(\rho\) is attained or exceeded. The increment up to that point is \(O(1/B_0)\); hence the first crossing overshoots by at most \(O(1/B_0)\). Both coordinates stay positive, including that last step for large \(B_0\). For \(\rho=1/2\) use the seeds alone; exchange the two arms for smaller ratios. The reduced denominators stay nontrivial upstream of the seed, since an inverse odd step raises their exponent by exactly one there. Every extended template retains its first visits to \(n\); all added steps preceding the seed have nonintegral states and introduce zero new ordinary odd departures.

## Attaching to an arbitrary ordinary sum and binary split

Fix the first \(t\) decisions of \(x,S-x\). At a frontier write \(U,V\) for the two free binary states. The two global inverse scales are \(2^t3^{-g},2^t3^{-k}\), where \(g,k\) are the grades. The nonnegative inverse corrections \(C_u,C_v\) are accumulated in initial coordinates, so \(u=2^t3^{-g}U-C_u\) and \(v=2^t3^{-k}V-C_v\). Their affine relation has the form \(A+3^jB=M\), \(j=|g-k|\), after exchanging the arms and dividing the original sum relation by the smaller scale. Here \(M\) is an **ordinary positive integer**. Integrality follows by substituting any ordinary integer lift of \(x\), with its ordinary complementary lift of the known sum; positivity follows from \(S+C_u+C_v>0\). The two arms have opposite unit slopes as functions of the free binary variable after the indicated power of three. Thus either one parameterizes every binary split on this frontier. Apply the [finite capped balancer](ONE_SHARP_LIFT_OPTIMIZES_REAL_SIZE_AND_TIME.md) to make the actual total grades equal. Its parity choices use only this affine relation and are valid here.

Now choose an infinite sequence of equal-grade high blocks with the frontier sums integral. A successor exists at each step by the one-point forward interval property. This sequence is chosen just to calibrate the real ratio. The common inverse scale \(\sigma_j\) after \(j\) such blocks tends geometrically to zero and the two accumulated global corrections converge to finite \(C_u^*,C_v^*\), because each block contributes at most a fixed constant times its starting inverse scale. This holds even if the cost of the original prescribed binary prefix was enormous. Put
\[
             D=S+C_u^*+C_v^*>0,\qquad
             \rho=(r+C_u^*)/D\in(0,1).
\]
Truncate this auxiliary tail at \(j\). Choose one of the preceding templates of integral sum \(B_j\) and initial split ratio tending to \(\rho\). From the current sum use two-sided forward steering to hit exactly \(2^{d_j}B_j\), then use \(d_j\) common even ticks to reach \(B_j\). All attaching high blocks together add \(O(\sigma_j)\) global correction; the common evens add none. At the attachment frontier the actual common scale \(\sigma'_j\) therefore satisfies
\[
           \sigma'_j B_j \longrightarrow D,\qquad
           C_{u,j}'\longrightarrow C_u^* .
\]
Choose the specified terminal split and invert the whole path. The resulting rational satisfies \(u_j=\sigma'_j V_j-C'_{u,j}\to D\rho-C_u^*=r\) and the exact sum gives \(v_j=S-u_j\). Both are positive for large \(j\). Each agrees with its fixed initial binary prefix. The two new global grade totals are equal, because the caps balanced the original totals and every following pair has equal grades. Nonintegrality persists all the way back from the initial template, so the two exact first visits persist, and the common grade \(K\) minus the common initial denominator exponent is exactly the stated \(\delta\). Taking a sufficiently long attachment ensures \(s>t\). Now repeat for \(t\to\infty\) and any chosen sequence of real tolerances tending to zero.

## Exact binary order and the ordinary lattice

For a fixed ordinary center \(a>0\), prescribe \(S=2a\) and the binary class \(u\equiv a+2^t\pmod {2^{t+1}}\). Then \(v_2(u-a)=v_2(v-a)=t\) exactly, and the real separation from \(a\) may be smaller than any prescribed positive function of \(t\). The two arms exchange to put \(a\) strictly between them. For their common grade \(K\), however, there must be an odd integer \(h\), prime to three, satisfying
\[
                  |u-a|=|v-a|=\frac{2^t |h|}{3^{K-\delta}} .
\]
Consequently \(K\ge\delta+(t\log2+\log(1/|u-a|))/\log3\). A proof that relies on a time- or denominator-dependent improvement must control this actual lattice. Arbitrarily fast real convergence as a function of binary precision, two exact first visits, equal physical clocks and equal native grades already hold at **all** ordinary centers and for **all** prescribed targets. For example the ordinary center 1 never visits 3, yet there are such brackets with \(n=3\) and no preceding odd ordinary state on either arm. This gives a direct positive-integer control for the missing implication.


The coordinator's midpoint argument locates the obstruction on an exact raw date. For the first \(t\) steps both arms take precisely the center's parity. Their midpoint stays \(T^j(a)\) for \(j\le t\). At that frontier their displacements from \(T^t(a)\) are opposite binary units, since the first \(t\) steps multiplied each by \(3^{Q_t(a)}2^{-t}\). Both next parities therefore disagree with the center's. Their midpoint after one more step is \(T^t(a)/2\) if the center was odd, or \((3T^t(a)+1)/2\) if it was even. In both cases it has reduced denominator two. This is the first loss of an integral midpoint. More generally, a pair whose midpoint stays integral throughout has equal parities throughout; its nonzero difference is multiplied only by \(1/2\) and \(3/2\) and it cannot merge.

There are finite *nearest-lattice* controls even at a known positive nonvisit. The pair \(1\pm2/27\) first reaches 3 at the fourth tick, with three odds and no prior ordinary odd departure on either arm. Pull back both arms through \(j\) standard laps of the ordinary center 1. The new inputs are \(1\pm 2^{2j+1}/3^{j+3}\); the common first visit is at \(2j+4\) with grade \(j+3\). Both are positive for \(0\le j\le9\). Their exact binary agreement with 1 lasts \(2j+1\) ticks and they attain \(|h|=1\) in the displayed lattice formula. The center 1 still never reaches 3. The infinite density theorem does not assert \(|h|=1\) at unbounded \(t\). The [exact rational replay](check_synchronous_positive_pairs.py) checks both seed families, these nearest-lattice controls, and additional small positive controls with smaller real errors. [Recorded output](../../../reports/astra-unbounded-20261130/explorer_c/SYNCHRONOUS_POSITIVE_PAIR_REPLAY.md).

The [two-target finite-place theorem](TWO_INDEPENDENT_TARGETS_AT_ALL_FINITE_PLACES.md) gives independently prescribed destinations and arithmetic marks. The concrete nonvisit at 1 concerns the exact target 3. Both ordinary numbers do reach 1. A general convergence-to-one principle for the midpoints of these brackets would imply the full Collatz conjecture.
