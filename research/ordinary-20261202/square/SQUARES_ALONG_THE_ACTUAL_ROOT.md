# One prime square and the squares along a positive length of its actual root trajectory

Write \(T(x)=x/2\) on even inputs and \((3x+1)/2\) on odd inputs, and let \(Q_k(x)\) count odd departures in the first \(k\) shortcut ticks. Set \(c=10^{-3}\), \(L=\log P\) and \(K=\lfloor cL\rfloor\). For each \(0<\epsilon<1/10\) there are constants \(b,\xi>0\) such that, for every sufficiently large \(P\) and every positive ternary unit \(y\le P^\xi\), at least \(bP/(y\log P)\) primes in \((P,2P]\) have the following property.

There is a set \(S_p\subseteq\{0,\ldots,K\}\) containing zero and at least \((1-\epsilon)(K+1)\) of the dates. Write \(x_k=T^k(p)\). Every square \(x_k^2\), \(k\in S_p\), first enters \([1,y]\) at precisely \(y\). If \(u\) is the first-entry time of \(p^2\) and \(a=Q_u(p^2)\), then on these actual square paths the corresponding times and grades are
\[
           u-2k,\qquad a-2Q_k(p).                                      \tag{1}
\]
They have already met one common ordinary state with exactly these calendar shifts before the final target continuation. The root satisfies \(x_k<p^{1-10^{-5}}\) for every \(K/2\le k\le K\) at sufficiently large \(P\). For the fixed target y=1, a positive fraction of every large prime octave admits a power reduction of the root that preserves both components, with component one specified on the square. For a moving target, the asserted lower proportion is a constant times 1/y. The component of the root itself is not specified.

The fixed-degree, common-leading polynomial theorem gives one target and one common calendar to fixed families on a prime. Its growing-neighborhood variant treats a positive fraction of preselected polynomial perturbations. Here the sampled arguments are squares of actual successive shortcut states, the polynomial and the two clocks change with the observed root prefix, and the number of tested root dates is proportional to \(\log P\). The target continuation uses PR225's uniform inverse supply. [Prime-polynomial theorem](https://github.com/GettysburgResearch/collatz/blob/12607d9ac28c84e42eb45525cbdb57e8e09963ac/research/astra-unbounded-20261130/explorer_b/POLYNOMIAL_VALUES_AT_PRIMES_REACH_MOVING_TARGETS.md) · [Target-uniform first entry](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md)

## An exact common leading term on each physical fibre

Let \(\nu=\log2-(\log3)/2\), \(t=\lfloor 1.9L/\nu\rfloor\), \(j_*=\lfloor t/2-R\sqrt L\rfloor\), \(\alpha_*=3^{j_*}2^{-t}\) and \(Y=\alpha_*P^2=P^{.1+o(1)}\). The fixed \(R\) is chosen below. For \(Y\le v<2Y\) use the real fibre \(I_v=\{p:v\le\alpha_*p^2<v+1\}\), of length \(M\asymp P/Y\). These disjoint intervals lie within \([P,2P]\), up to at most one clipped fibre. Uniform short-interval PNT gives \((1+o(1))M/L\) primes on each. [PR225's prime-square fibres, §§1–4](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md)

Fix one date \(k\le K\). On a source prefix \(p=r+2^k h\), write \(q=Q_k(r)\) and
\[
 x_k=3^q h+T^k(r)=A p+E,\qquad A=3^q2^{-k},\qquad 0\le E\le(3/2)^k.
\]
For \(k=0\) the formula uses \(r=0\). Uniformly \(E/(AP)\le3^k/P<P^{-.998}\). Hence
\[
 3^{j_*-2q}2^{-(t-2k)}x_k^2
       =\alpha_*p^2(1+E/(Ap))^2\in[v,v+2)                              \tag{2}
\]
on the entire fibre for large \(P\). This is the same physical anchor on every prefix and at every one of the dates.

For a budget \(\delta>0\), choose fixed \(R_0\) so that, on every fibre, all except \(\delta M/L\) primes obey \(\max_{k\le K}|Q_k(p)-k/2|\le R_0\sqrt L\). The Haar maximal binomial bound applies to the \(K\)-bit prime residues with bounded domination by Brun–Titchmarsh, since \(2^K\le P^{.001}\) and \(M=P^{.9+o(1)}\). Initially odd input costs at most two. Retain prefixes with \(|q-k/2|\le R_0\sqrt L\); no future test is imposed on the unread cofactor by this condition at a fixed \(k\).

## The square calculation after a growing prescribed prefix

The upper bounds below are normalized by \(H/L\), \(H=M/2^k\), on each individual odd prefix, with an absolute multiplicative constant independent of \(k,r,R,R_0\). No lower prime number theorem in this progression is needed. For \(k=0\) use the unrestricted prime fibre.

On the first \(s_0=\lfloor L/4\rfloor\) bits each cofactor residue class modulo \(2^{s_0}\) accounts for \(O((H/L)2^{-s_0})\) primes, by Brun–Titchmarsh on the corresponding prime class modulo \(2^{k+s_0}\). The map \(h\mapsto x_k\) permutes the binary residues. Discard cofactor residues with \(v_2(x_k)>V\) at cost \(O(2^{-V}H/L)\), where \(V\) is chosen only in terms of \(\delta\). On the rest the squaring map has at most \(4\cdot2^V\) inverse residues per square class, by dividing out the even valuation and taking odd square roots. Thus for the initial block we may use the existing grade and intercept tests with this fixed Haar domination factor. The discarded mass is paid once per prefix, outside the rest of that date's argument.

For square calendar \(s_0\le s\le t'=t-2k\) and any prospective square grade \(|u-s/2|\le 3R\sqrt L/4\), put \(\alpha=3^u2^{-s}\) and \(Z=\alpha(AP)^2\). At any \(b'\le c_1\min(L,t'-s)\) and arbitrary fixed residue set of density \(d\) modulo \(B'=2^{b'}\), the number of primes for which \(\lfloor\alpha x_k^2\rfloor\) belongs to this set modulo \(B'\) is
\[
                 (H/L)\,[O(d)+O_{N,R,R_0}(L^{-N})]                       \tag{3}
\]
for every fixed \(N\). Here \(c_1\) is an absolute positive constant; take \(R>16R_0+10\). We verify the uniformity which the changing prefix requires.

For any odd sieve modulus \(m\le P^{.0001}\), precisely one congruence class of \(h\bmod m\) makes \(m\mid p\). On this progression the leading quadratic coefficient in the cofactor variable, before multiplying by \(m^2\), is \(\theta=\alpha3^{2q}\). In the high regime \(Z\ge P^{.75}\), for all large \(P\),
\[
 \theta < P^{-.02},\qquad H^2\theta\asymp Z/Y^2>P^{.5}.
\]
The first inequality uses \(s\ge L/5\), \(\alpha\le\exp(-\nu s+O_R(\sqrt L))\), and \(q\le .001 L\). Thus the quadratic second-derivative estimate at Fourier frequency \(j\) on this progression, normalized by \(H/m\), is
\[
 O\big(m\sqrt{j\theta/B'}+(H\sqrt{j\theta/B'})^{-1}+m/H\big).
\]
The linear and constant coefficients are unrestricted. At \(j\le P^{.002}\) and, for example, \(B'\le P^{.0001}\), Erdős–Turán followed by a union over at most \(B'\) grid cells gives \(O(P^{-.001})\) discrepancy for the set of residues.

In the low regime \(Z<P^{.75}\), the continuous image of the cofactor interval has length \(V'\asymp Z/Y\) and its inverse Jacobian varies by a relative \(O(1/Y)\). These follow by differentiating \(\alpha(Ap+E)^2\), using (2) and \(p\asymp P\). Moreover
\[
 \log(Z/Y)=\nu(t'-s)+
       (u-s/2+2(q-k/2)+t/2-j_*)\log3
       \ge \nu(t'-s)+(R/4-2R_0)(\log3)\sqrt L .
\]
Choose \(c_1\log 2<\min(.0001,\nu/2)\). The incomplete periods cost \(O(B'/V')=O(e^{-c_R\sqrt L})\). The endpoint rounding on the cofactor progression costs \(O(m(1+V')/H)=O(m/H+m2^kZ/P)\), a negative power of \(P\). Thus in both regimes the multiples count is \((H/m)(d+O(e^{-c_R\sqrt L}))+O(1)\).

Apply the same nonnegative Selberg square as PR225, now using *odd* indices up to \(P^{.00004}\). Its denominator \(\sum_{d\le P^{.00004},\,d\ \mathrm{odd}}\mu^2(d)/\varphi(d)\gg L\), and the signed main term is its reciprocal. The sum of absolute weights over two indices divided by their least common multiple is \(O(L^5)\); the endpoint cost \(O(P^{.00008}L^2)\) is negligible compared with \(H/L\). This proves (3). No multiplicative constant depends on the amplitude \(R\).

Apply the shrinking-block grade and intercept proof of PR225 §§3–4 on this prefix. Its later tests require exactly (3) on each prospective grade and shift family. The initial block uses the fixed \(4\cdot2^V\) domination after its one discarded fraction. The remaining clock satisfies \(t'=t+O(.002L)\asymp L\); all shrink rates and the maximal-fluctuation summation are uniform. Explicitly the sum of the block grade tolerances is at most \(C_{c_1,\delta,V}(1+\sqrt{\log(2+R)})\sqrt L\), so \(R\) may be enlarged past \(16R_0+10\) to close the \((R/2)\sqrt L\) band. The intercept resets cost an arbitrarily small fixed fraction by the same upper tests. For every retained prefix, except at most \(\delta H/L\) primes after choosing the budgets accordingly,
\[
 \max_{s\le t'}|Q_s(x_k^2)-s/2|\le (R/2)\sqrt L,\qquad
 E_{t'}(x_k^2)\le e^{C\sqrt L}.                                         \tag{4}
\]
In particular the path up to this cut stays above \(P^{.1-o(1)}\), using (2), the lower grade bound and \(2R_0<R/2\).

## One target continuation for the successful dates

For any given \(k\) sum (4)'s losses over the at most \(2^k\) prefixes, then add the root's common maximal-grade exception. Thus at most \(2\delta M/L\) primes per fibre fail the two controls at \(k\). Sum the square-failure indicators over the \(K+1\) dates and apply Markov; discard separately any primes failing at date zero or violating the common root maximum. Choose \(\delta\) sufficiently small relative to \(\epsilon\). On at least half the primes in each fibre, zero and at least \((1-\epsilon)(K+1)\) dates satisfy (4) and the root bound together. This conclusion concerns an actual fraction on each fibre before any target continuation is selected.

At each successful date set \(e=Q_{t'}(x_k^2)+2q-j_*\), so \(0\le e\le C_R\sqrt L\). By (2) and (4), the true square cut is a member of one common rectangle
\[
                 3^e v+d,\qquad 0\le e\le C_R\sqrt L,\quad
                         0\le d\le e^{C'_R\sqrt L}.
\]
Use the target-uniform positive all-arm supply on an interior fixed part of \([Y,2Y]\): for \(y\le P^\xi\), \(3\nmid y\), it gives \(\gg Y/y\) base sites where every arm first meets one common high state at the same additional time and effective grade, then first enters \([1,y]\) at \(y\). Here \(\xi\) is decreased as in that source and in the cited common-polynomial application. The native square paths preceding the cut exceed \(y\). For all the successful primes on those sites the same continuation works at once. A common effective grade adds the difference in the pre-cut values \(Q_{t'}(x_k^2)-e=j_*-2q\), proving (1). The disjoint fibres supply \(\gg P/(yL)\) primes. Finally \(k\ge K/2\) gives \(\log(x_k/p)=-\nu k+O(R_0\sqrt L)+o(1)\) by the original affine formula, and \(c\nu/2>10^{-5}\). This proves the stated root reduction.
