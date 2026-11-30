# Moving paired power blocks and a common tangent obstruction

Use the one-halving map \(T(x)=x/2\) for even \(x\), \(T(x)=(3x+1)/2\) for odd \(x\). Write \(Q_t(x)\) for the number of odd departures in the first \(t\) steps. Logarithms are natural unless their base is displayed. A random odd binary integer has the form \(n=2u+1\) for binary Haar \(u\).

**Written results.** For any fixed distinct positive degrees, the law of two simultaneously observed late blocks of length \(k\) satisfies a squared-mass estimate within a polynomial factor of \(4^{-k}\). This yields exponential concentration of fixed parity-pattern frequencies and an ordinary and prime transfer to a small positive fraction beyond the input's binary horizon, for each fixed accuracy. In the opposite direction an explicit rare set shows that even a growing tower of powers can all have abnormally high grades at a rate independent of the tower height. This obstructs using the unrestricted Haar tail and an individual residue count to reach the ordinary minimum clock. Only the growing-tower lower bound uses an outside Collatz input, the scalar counted-fusion tail.

**Priority.** The native pair normality and the finite-family independent Brownian grade limit for powers were already established in this pass in [Polynomial diagonal](../explorer_b/POLYNOMIAL_DIAGONAL.md), including the larger class of nonconstant polynomial derivative ratios. The two-line intersection argument has a prior affine occupation application in [PR212, commit 42a7493](https://github.com/GettysburgResearch/collatz/blob/42a7493a35ba43ae3f72f92e69d4b4cdee14b5a4/research/astra-global-20261128/cycles/MULTIPLIER_BERNOULLI_JOINING.md). Here the power derivative controls direction multiplicities at each single date. The fixed-tolerance exponential estimate, post-native transfer and growing-tower obstruction are the statements under examination.

## A single moving rectangle of bits

Fix distinct positive integers \(d,e\). For \(i=d,e\) set \(v_i=v_2(i)\) and \(c_i=1+v_i\). At aligned date \(m\) consider
\[
 X_i=T^{m+c_i}(n^i),\qquad q_i=Q_{m+c_i}(n^i).
\]
The following applies for \(1\le k\le m-\max(v_d,v_e)\). Set \(u=r+2^m w\), \(0\le r<2^m\), and \(n_0=2r+1\). The first \(m+c_i\) bits of the \(i\)-arm, hence its grade, are fixed when \(r\) is fixed. Indeed \(n^i-n_0^i\) is divisible by \(2^{m+c_i}\), by the binomial expansion or the lifting-the-exponent formula. The exact affine identity on each parity cell followed by expansion gives
\[
 X_i\equiv a_i+3^{q_i}(i/2^{v_i})n_0^{i-1}w\pmod {2^k},
 \qquad a_i=T^{m+c_i}(n_0^i).                                      \tag{1}
\]
Each term of index \(j\ge2\) after division by \(2^{m+c_i}\) contains at least \(2^{m+1-v_i}\). Both linear coefficients are odd, so conditional on \(r\) the pair is uniform on an affine line of slope
\[
 \alpha=C_{d,e}\,3^{q_e-q_d}n_0^{e-d}\pmod {2^k},\qquad
 C_{d,e}=(e/2^{v_e})/(d/2^{v_d}).
\]
The intercept may depend arbitrarily on the complete prefix.

For each odd target class modulo \(2^h\), \(1\le h\le k\), the proportion of prefixes whose slope lies in the class is at most
\[
                \min(1,C(m+1)2^{-h}).                                  \tag{2}
\]
There are \(O_{d,e}(m+1)\) possible grade differences. For any one value, bound its contribution by keeping all \(n_0\) that satisfy the resulting power congruence. The map \(x\mapsto x^{e-d}\) on odd units has kernel of size at most \(2^{1+v_2(|e-d|)}\), as follows from the cyclic decomposition of the odd units modulo \(2^h\), with the two smallest moduli immediate. Also \(n_0\) is uniform on odd classes modulo \(2^h\). This argument requires no independence between the grade difference and the derivative.

Let \(P_{m,k}\) be the joint law of the two parity words of length \(k\) starting at the aligned date. Use two independent input samples and condition on both low prefixes. The first coordinates meet modulo \(2^k\) with probability \(2^{-k}\); their common coordinate on that event is uniform. The second coordinates then meet with probability at most \(2^{-k}2^{\min(k,v_2(\alpha-\alpha'))}\), by solving one linear congruence. After averaging, (2) gives
\[
 \sum_W P_{m,k}(W)^2\le C(m+1)(k+1)4^{-k}.                             \tag{3}
\]
Indeed \(2^{\min(k,v)}=1+\sum_{h=1}^k 2^{h-1}1_{v\ge h}\). The passage from states to words preserves squared mass since the first \(k\) parities permute the residue classes separately in each coordinate. In particular every family \(E\) of paired words obeys
\[
 P_{m,k}(E)\le \{C(m+1)(k+1)P_{\mathrm{fair}\times\mathrm{fair}}(E)\}^{1/2}. \tag{4}
\]
If an event \(A\) in the original probability space has mass \(\delta>0\), its conditional word probabilities are bounded individually by \(P_{m,k}(W)/\delta\). Thus the Shannon entropy, in nats, conditioned on this **event** is at least \(2k\log2-\log[C(m+1)(k+1)]-2\log(1/\delta)\), by (3) and the Shannon/collision entropy inequality. Conditioning instead on the **sigma-field of all low \(m\) bits** reveals the line, and its joint entropy is then exactly \(k\log2\). The second estimate cannot be replaced by the first one with a typical low prefix treated as an event of fixed probability.

## Exponential concentration and the ordinary clock

Fix a \([0,1]\)-valued test of a pair of words of length \(\ell\), and let \(\mu\) be its mean under two independent fair streams. In the aligned clocks the average over starting dates \(0\le m<t\) differs from \(\mu\) by more than \(\epsilon\in(0,1)\) with probability at most
\[
                  \exp[-b t],\qquad b=\epsilon^3/(2^{15}\ell),          \tag{5}
\]
for all sufficiently large \(t=t(d,e,\epsilon,\ell)\), meaning beyond a threshold depending on these quantities.

To see this, let \(k=\lfloor\epsilon t/16\rfloor\). Drop the first \(2k\) starting dates, divide the remaining dates into full consecutive blocks of length \(k\), drop the final incomplete block, and keep only windows wholly inside their own block. At most \(3k+O_\epsilon(\ell)\le\epsilon t/2\) starts are removed eventually. A deviation above \(\epsilon\) forces one retained block mean to deviate by more than \(\epsilon/2\). In the independent model split its starts by their class modulo \(\ell\). Within a class the windows are disjoint and independent; for large \(k\) each class has at least \(k/(2\ell)\) starts. The usual bounded-variable Hoeffding inequality and a union bound give at most \(2\ell\exp[-\epsilon^2 k/(4\ell)]\). Apply (4) to this block's event, then sum over the bounded number of blocks. The polynomial factors are absorbed by the conservative displayed \(b\). The allowed range for (1) holds since every tested block starts after \(2k\). For the original clocks at a common physical date, apply this result to aligned words of length \(\ell'=\ell+|c_d-c_e|\), reading subwords with the appropriate fixed offsets. The independent reference mean is unchanged. The fixed initial dates can be discarded explicitly, or by applying the stronger intermediate estimate above with accuracy \(\epsilon/2\); even this loss leaves (5) with \(b=\epsilon^3/(2^{15}\ell')\) for all sufficiently large \(t\).

For a parameter uniform on positive odd \(n\in[X,2X]\), this physical test costs at most \(C(1+2^{t+\ell}/X)\) times its odd Haar probability, by direct counting of residue classes. For a uniform prime in the same octave the cost is at most an additional \(C\log X\), by the ordinary prime number theorem and simply counting all integers in the event. In particular with \(b=\epsilon^3/(2^{15}\ell')\) and \(\eta=b/(4\log2)\), the exceptional fraction is a negative power of \(X\) uniformly in
\[
                 \log_2 X\le t\le (1+\eta)\log_2 X.                    \tag{6}
\]
This is a fixed-accuracy word-frequency transfer for either source. The value of \(\eta\) depends on the test length and accuracy. No fixed fractional extension for the centered Brownian scale follows from (5).

## A positive tangent with one common fair suffix

Now take \(M\) even, \(T_*=2M\). Let \(J=J_M\) be any nonnegative integer sequence with \(J=o(\sqrt M)\). For every fixed \(1/2<p<3/4\), the actual unconstrained odd-Haar law satisfies
\[
 \liminf_{\substack{M\to\infty\\M\ {\rm even}}}
 \frac1{2M}\log\Pr\{Q_{2M}(n^{2^j})\ge2Mp\text{ for every }0\le j\le J_M\}
 \ \ge -\tfrac12\big[\log2+D(2p-\tfrac12\Vert\tfrac12)\big],           \tag{7}
\]
where \(D(a\Vert1/2)=a\log(2a)+(1-a)\log(2(1-a))\).

Condition on \(n=1+2^M z\), an event of mass \(2^{1-M}\) under odd Haar. For all \(j\) simultaneously,
\[
 (n^{2^j}-1)/2^{M+j}\equiv z\pmod {2^{M-1}}.                            \tag{8}
\]
The linear term is exact. For \(2\le l\le2^j\), the valuation of \(\binom{2^j}{l}\) is \(j-v_2(l)\), since \(\binom{2^j-1}{l-1}\) is odd. Thus the normalized \(l\)-term has a factor of valuation at least \((l-1)M-v_2(l)\ge M-1\). This calculation permits growing \(j\).

The first \(M+j\) departures agree with those from 1, hence have grade \(M/2+\lceil j/2\rceil\). Put \(w=3^{M/2}z\), still Haar, and \(c_j=1\) for even \(j\), \(c_j=2\) for odd \(j\). By (8) and the common-prefix affine identity,
\[
 T^{M+j}(n^{2^j})\equiv A_j(w)=3^{\lceil j/2\rceil}w+c_j
                         \pmod{2^{M-1}}.                                \tag{9}
\]
Adjacent model arms have the form \(Y,3^gY+a\) with \(Y\) Haar, \(g=0\) or 1 and \(|a|\le5\). The scalar counted-fusion theorem therefore bounds the probability an adjacent pair has yet to fuse by date \(b\) by \(C/\sqrt b\) uniformly over \(j\). A successful prefix certifies equality at a common clock and for all lifts. Choose \(b\to\infty\), \(J^2=o(b)\), \(b=o(M)\). A union bound gives a set of \(b\)-bit prefixes of \(w\) of total mass \(1-o(1)\) on which every model arm agrees at date \(b\). The certificate is a prefix event; the high bits of \(w\) remain fresh. For the input \(A_0(w)=w+1\), the common model endpoint at date \(b\) is a binary odd-slope affine function of these fresh bits. Its subsequent word of length \(r=M-1-b\) is fair. By (9), every real power arm executes that same word at its respective dates \(M+j+b,\dots,2M+j-2\). The integer power arms need only agree through this bounded precision. [Leen, scalar counted-fusion estimate, Paper 21/v2, equation (23)](https://rstation.ai/problems/collatz/papers/21/v2) · [PR222 mixed affine families, source-qualified scalar statement](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).

At the common physical clock \(2M\), these words may overrun the deadline by at most \(J\) bits. Ignoring the burn and counting the initial \(M/2\) odd departures already suffices whenever the common word has at least \(\lceil (2p-1/2)M+J\rceil\) ones. Its required fraction tends to \(2p-1/2<1\), since \(r=M-o(M)\). The probability of the single binomial atom at that integer is \(\exp[-M D(2p-1/2\Vert1/2)+o(M)]\) by Stirling's formula. Multiplying by the tangent-cell mass and the successful-prefix probability proves (7).

For comparison, put \(\nu=\log2-\frac12\log3\). At \(t=\log X/\nu\), the individual-residue loss \(2^t/X\) has exponential rate \(\log2-\nu=\tfrac12\log3\) in \(t\). At the zero-multiplicative-drift threshold \(p=\log2/\log3\), the right-hand rate cost in (7) is less than \(0.42\), whereas \(\frac12\log3>0.54\). Thus a strategy requiring an unrestricted Haar upper tail for these simultaneous grades strong enough to pay that individual-residue loss cannot work. This calculation also applies to every smaller fixed \(p>1/2\). For \(M=t/2\) here, \(2^M>X\) by a fixed power, and the octave \([X,2X]\) contains no representative of the tangent cylinder for all large \(X\). The construction locates a specific large contribution outside the ordinary source range. An upper tail exploiting that real restriction, or some other deterministic comparison of actual fates, remains open.

The common-clock obstruction (7) concerns final grade thresholds on all arms at a single date. A square has twice its root's initial logarithmic height; using its own terminal clock changes the event. No claim about a high-grade tower observed at its separate terminal dates is made.

**Finite checks.** The [exact replay](check_power_arm_tangencies.py) gave identical ordinary and optimized Python output for 14,880 aligned lifts, 150 exact two-line collision ceilings, 5,456 tangent endpoints, four simultaneous 12-bit certificates for the first five model arms, and 20 additional lifted certificates. These tests concern the finite identities and do not establish the asymptotic estimates.
