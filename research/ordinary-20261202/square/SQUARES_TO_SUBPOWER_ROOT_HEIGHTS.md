# Transferring an actual square target to a subpower descendant of its prime root

Write \(T\) for the shortcut map, \(Q_k\) for its accumulated odd grade, \(m(x)=\min_{j\ge0}T^j(x)\), \(L=\log P\) and \(\nu=\log 2-\tfrac12\log 3\). Fix \(0<\Delta<1\), \(0<\epsilon<1/10\), and put \(K=\lfloor(1-\Delta)L/\nu\rfloor\). There are \(b,\xi>0\) depending only on these two parameters such that for every sufficiently large \(P\), every \(1\le y\le P^\xi\) coprime to three has at least \(bP/(yL)\) prime parameters \(P<p\le2P\) with the following properties.

* There is a set of dates \(S\subseteq[0,K]\) containing both endpoints and at least \((1-\epsilon)(K+1)\) of the dates. For \(k\in S\), the squares of the true roots \(x_k=T^k(p)\) all first enter \([1,y]\) at \(y\) and all meet a common ordinary state during their continuation. If the first-entry time and grade of \(p^2\) are \(u,a\), the corresponding time and grade are exactly \(u-2k,a-2Q_k(p)\).
* The root obeys \(\log x_k=\log p-\nu k+O_{\Delta,\epsilon}(\sqrt L)\) for every \(0\le k\le K\), so \(x_K=p^{\Delta+o(1)}\). For each successful date, including \(K\), one has the actual equalities \((m(p),m(p^2))=(m(x_k),m(x_k^2))\).

In particular there are arbitrarily large primes whose squares reach one and whose actual root trajectories contain an unbounded descendant \(x=p^{o(1)}\) with \(x^2\) reaching one as well. The root and descendant have the same full minimum. To obtain this sequence let \(\Delta\downarrow0\) along reciprocals of integers, fixing the earlier parameters at each stage and taking the octave large enough that \(x_K\ge P^{\Delta/2}\ge 1/\Delta\) and the asserted upper comparison holds. The standard component of the root remains an open issue.

The early-root proof in [Squares along the actual root](SQUARES_ALONG_THE_ACTUAL_ROOT.md) reads the root's initial chronological residue directly. At the present stopping date there may be more than \(\log_2 P\) chronological bits, so an individual input residue no longer supplies a growing unread interval. We count actual roots on an intermediate linear scale and use counted fusion to bound the number of surviving affine labels before examining their squares.

## Parameters and linear root control in each prescribed square fibre

Choose \(0<\beta<\min(\Delta/20,1/100)\). Define \(t=\lfloor(2-\beta)L/\nu\rfloor\), \(j_*=\lfloor t/2-R\sqrt L\rfloor\), \(\alpha_*=3^{j_*}2^{-t}\), \(Y=\alpha_*P^2=P^{\beta+o(1)}\) and \(I_v=\{z:v\le\alpha_*z^2<v+1\}\), \(Y\le v<2Y\). Each full interval has length \(M\asymp P/Y\) and \((1+o(1))M/L\) primes. For lengths beyond the upper exponent in the cited short-interval PNT subdivide into equal pieces of length between \(P^{.96}\) and \(P^{.98}\). All comparison constants below can be chosen independently of the final fixed amplitude \(R\), although the starting height may depend on it.

Given a small loss \(\rho>0\), choose \(R_0=R_0(\Delta,\rho)\) so that, on each fibre apart from at most \(\rho M/L\) primes,
\[
 \max_{s\le K}|Q_s(p)-s/2|\le R_0\sqrt L,\qquad
 \max_{s\le K} E_s(p)\le e^{C_0\sqrt L},                    \tag{1}
\]
where \(T^s(p)=3^{Q_s(p)}2^{-s}p+E_s(p)\). To see this, use a first block of length \(\min(K,\lfloor L/4\rfloor)\). Brun–Titchmarsh gives bounded Haar upper domination on all its binary residues. For \(s\ge L/5\) and any prospective grade \(|g-s/2|\le R_0\sqrt L\), test an arbitrary binary residue set of density \(d\) on \(\lfloor A p\rfloor\), with \(A=3^g2^{-s}\), \(B=2^h\le P^{c_0}\). Throughout \(s\le K\),
\[
 P^{\Delta-o(1)}\le AP\le P^{1-\nu/5+o(1)}.
\]
The real image has length \(AM\asymp AP/Y\). On multiples of any odd \(m\le P^{c_0}\) the count divided by \(M/m\) is \(d+O(B/(AM)+m/M+mA)\), via the incomplete periods and one endpoint error per component. Take \(c_0\) sufficiently small in terms of \(\Delta\). Every error saves a fixed power. The odd Selberg square, as detailed in the [early-root proof](SQUARES_ALONG_THE_ACTUAL_ROOT.md#the-square-calculation-after-a-growing-prescribed-prefix), now gives \((M/L)(O_\Delta(d)+O_{N,R_0}(L^{-N}))\) for every fixed \(N\).

Use the grade groups, full-arm maximal scan and intercept reset in [the prime-square fibre proof, §§3–4](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md). Its selection at each block uses only the just-proved bound on tests of the prospective anchor and the exact affine intercept recurrence, equally valid for the linear source \(p\). Take block lengths \(\lfloor c\min(L,K-s)\rfloor\) with \(c\log2<c_0\), stopping for the final \(\le\sqrt L\) dates. Group widths \(\lceil\sqrt h\rceil\) give total allowed grade deviation \(O_{\Delta,\rho}(1+\sqrt{\log(2+R_0)})\sqrt L\), so a fixed \(R_0\) closes the induction. For bounded initial or final uncovered numbers of ticks use their deterministic grade bound as in the source. Intercepts need only be polynomial at the starts of the scanned blocks. Once the grade inequality holds at all dates, every product of suffix multipliers from \(r\) to \(s\) is at most \(\exp(-\nu(s-r)+2R_0(\log3)\sqrt L)\). Summing the affine recurrence with additive term at most \(1/2\) gives the second bound in (1) simultaneously throughout.

Write \(q=Q_k(p)\). On (1), every actual root obeys \(x_k=3^q2^{-k}p+E_k(p)\) with leading scale at least \(P^{\Delta-o(1)}\). In particular throughout every fibre and for every such prime,
\[
 3^{j_*-2q}2^{-(t-2k)}x_k^2
     =\alpha_*p^2\big(1+E_k/(3^q2^{-k}p)\big)^2\in[v,v+2).    \tag{2}
\]
This establishes the common physical anchor at all dates before the square tests.

## Recovering an ordinary long interval with bounded expected label count

Fix \(0<\kappa<\min(.001,\Delta/100)\). At dates \(k\le\kappa L\), the [early-root prescribed-prefix square calculation](SQUARES_ALONG_THE_ACTUAL_ROOT.md#the-square-calculation-after-a-growing-prescribed-prefix) gives the required square grade and intercept bounds with any fixed loss \(\rho M/L\), in addition to (1). Decreasing \(\beta\) improves its grid margins. The clock \(t'=t-2k\) stays between positive fixed multiples of \(L\).

For every remaining date choose \(\eta=\Delta/100\) and then a fixed \(\lambda>0\) so small that
\[
 1000\lambda<\min(\kappa,\Delta),\qquad
 10\lambda\log3<\nu\eta .
\]
Put \(d=m_0+\lfloor\lambda L\rfloor\), \(m_0=\lceil C_1\sqrt L\rceil\) with fixed \(C_1\) sufficiently large below, and \(j=k-d\ge\kappa L/2\) for large \(P\). Let \(g_0=\lfloor j/2-(R_0+2)\sqrt L\rfloor\), \(A_0=3^{g_0}2^{-j}\), \(X=A_0P\), \(z=\lfloor A_0p\rfloor\). Then
\[
 P^{\Delta-o(1)}\le X\le P^{1-\nu\kappa/2+o(1)},\qquad
 z\in J,\quad |J|\asymp X/Y .
\]
Here \(J\) is the ordinary consecutive anchor interval cut out by \(I_v\), including the two possible partial endpoint cells. A single \(z\) has at most \(O_{\kappa}((P/X)/L)\) prime preimages, by Brun–Titchmarsh on an ordinary real interval of length \(1/A_0=P/X\ge P^{\nu\kappa/3}\). Thus prime counts on **any** subset of \(J\) are at most \(C_\kappa M/L\) times its ordinary relative size. Beyond this point we assess square tests with ordinary counts in \(J\).

On (1) the actual \(x_j\) belongs to \(3^e z+D\), \(0\le e\le C_2\sqrt L\), \(0\le D\le\exp(C_2\sqrt L)\), with a single fixed \(C_2(\Delta,\rho)\). Follow the entire rectangle for \(d\) ticks. The mixed-family packing theorem after \(m_0\) ticks bounds the expected total adjacent-pair capacity by \(O_{C_2}(\sqrt L)\). The scalar survival probability over \(\lfloor\lambda L\rfloor\) further dates is at most the capacity times \(O(1/\sqrt{\lambda L})\). As in [the bounded-label calculation](SHARPENED_MINIMUM_TRANSFER.md#a-square-cut-and-finitely-many-surviving-physical-labels), the expected number \(N_r\) of distinct effective-grade and state labels, averaged over all \(d\)-bit anchor prefixes \(r\), is at most \(C_{\lambda,C_2}\). Under the ordinary uniform law on \(J\) each prefix has relative weight at most \(2^{-d}(1+O(2^d/|J|))\), giving the same bounded expectation with a factor \(1+o(1)\). No prefix is selected using its future square behavior.

On prefix \(z=r+2^d w\), every label is \(x=3^a w+b_r\) with \(0\le a\le d+C_2\sqrt L\), where the starting arm's exponent and its following \(d\)-tick grade sum to \(a\). Retain only labels with
\[
                |g_0+a-k/2|\le R_0\sqrt L.                         \tag{3}
\]
The actual label at \(k\) passes, by (1). Put \(q'=g_0+a\), \(A=3^{q'}2^{-k}\), \(X'=AP\). The consecutive integer interval for \(w\) has length \(H\asymp X/(Y2^d)\) with endpoints rounded by at most one. We have \(3^aH\asymp X'/Y\), \(P^{\Delta-o(1)}\le X'\ll P\), and \(x\asymp X'\) across the entire interval, uniformly for every retained label. Indeed, for a representing arm its initial difference from \(3^e A_0 p\), for any real \(p\) in the possibly extended anchor cell of \(z\), is at most \(\exp(O(\sqrt L))\). After \(d\) steps the difference from \(A p\) is \(O((3/2)^d\exp(O(\sqrt L)))=P^{\lambda\log(3/2)+o(1)}=o(X'/Y)\). The real parameters for boundary cells can be taken just outside \(I_v\) by at most \(O(1/A_0)\). They still satisfy \(p\asymp P\). These estimates also hold for the real interval joining the endpoint cofactors.

## Square tests on every retained label

Fix a desired failure rate \(\rho'>0\) on one retained label and its one prefix. On the first \(s_0=\lfloor\eta L\rfloor\) square bits, every cofactor residue has relative weight at most \(2^{-s_0}(1+O(2^{s_0}/H))\); the error saves a fixed power of \(P\). Multiplication by \(3^a\) is odd. Exclude the inputs with \(v_2(x)>V\) at arbitrarily small cost by choosing \(V\) fixed. The map \(x\mapsto x^2\) on the remainder has at most \(4\cdot2^V\) inverse residues for each square class. This supplies fixed Haar domination for the initial grade and intercept tests, with the excluded inputs charged just once.

At later stages \(s_0\le s\le t'=t-2k\), test \(\lfloor\alpha x^2\rfloor\) at a prospective square grade \(|u-s/2|\le3R\sqrt L/4\), with \(\alpha=3^u2^{-s}\), \(Z=\alpha(X')^2\), \(\theta=\alpha3^{2a}\). For every sufficiently small \(c_\Delta>0\), any residue set of density \(d'\) modulo \(B'=2^{h'}\), \(h'\le c_\Delta\min(L,t'-s)\), has relative count at most \(O(d')+O_{N,R}(L^{-N})\) uniformly over the retained labels, for all fixed \(N\). The multiplicative constant and the maximal admissible \(c_\Delta\) are independent of \(R\).

To prove this comparison in the high range \(Z\ge P^{\Delta/2}\), observe
\[
 \theta\le\exp(-\nu\eta L+2\lambda L\log3+O_R(\sqrt L))\le P^{-\nu\eta/2},
 \qquad H^2\theta\asymp Z/Y^2\ge P^{\Delta/2-2\beta-o(1)} .
\]
The ordinary quadratic second-derivative estimate followed by Erdős–Turán and union over the \(B'\) cells saves a fixed power as in the early-root calculation, with no sieve. Explicitly take a positive \(\sigma<\min(\nu\eta/2,\Delta/2-2\beta)/100\), use \(B'\le P^\sigma\) and frequencies at most \(P^{4\sigma}\). The normalized per-frequency error is \(O(\sqrt{l\theta/B'}+(H\sqrt{l\theta/B'})^{-1}+1/H)\). These choices absorb the full cell union and the Fourier logarithm.

In the low range \(Z<P^{\Delta/2}\), the image of the cofactor interval has length \(V'\asymp Z/Y\) and its inverse Jacobian varies by a relative \(O(1/Y)\), since \(x\asymp X'\) and \(3^aH\asymp X'/Y\). Exactly,
\[
 \log(Z/Y)=\nu(t'-s)+\big(u-s/2+2(q'-k/2)+t/2-j_*\big)\log3.
\]
Hence \(B'/V'\ll\exp(-c_R\sqrt L)\) by (3), once \(R>16R_0+10\), \(c_\Delta\log2<\nu/2\). Integer endpoint rounding costs \(O((1+V')/H)=O(1/H+3^a Z/X')\), saving a fixed power since \(3^a\le P^{\lambda\log3+o(1)}\). This completes the comparison.

The same prospective-grade groups, simultaneous intercept resets and geometric shrinking blocks used above now apply to \(x^2\) on this ordinary cofactor interval. Here \((2\Delta-\beta)L/\nu+O(1)\le t'\le 2L/\nu+O(1)\), so \(s_0<t'\), the first block is macroscopic, and the number of subsequent macroscopic blocks is bounded in terms of \(\Delta\) and the chosen grid rate. The total grade budget is again \(O_{\Delta,\lambda,\rho',V}(1+\sqrt{\log(2+R)})\sqrt L\). Choose \(R\), after \(\rho'\), sufficiently large so that, outside at most \(\rho' H\) cofactor values per label,
\[
 \max_{s\le t'} |Q_s(x^2)-s/2|\le (R/2)\sqrt L,
 \qquad E_{t'}(x^2)\le \exp(C_R\sqrt L).                              \tag{4}
\]
The first part alone bounds all intercepts by the same suffix-product argument as in (1). The polynomial resets at intermediate starts justify applying the grade groups.

Choose \(\rho'\) small enough that \(C_\kappa(1+C_{\lambda,C_2})\rho'<\rho/2\). Sum the union of failing labels at each prefix, with weight \(N_r\) times its cofactor length; then average the bounded label count. The integer endpoints in \(H\) have relative error \(O(1/H)\) uniformly. Return to the primes by the ordinary anchor domination. For each \(k\), including the deterministic final \(K\), at most \(\rho M/L\) primes on the common root-good set fail the true square conditions (4). This argument imposes no independence across the choices of the true arm, the root dates or the square tests.

## One continuation and the actual infinite-future minima

Sum the square failure indicators, apply Markov at budget \(\epsilon(K+1)\), and also exclude failures at the two designated dates \(0,K\). Choose \(\rho\) sufficiently small relative to \(\epsilon\). The good set contains at least half the primes in every full source fibre. On that set, for each successful date, (2) and (4) put the true square cut at time \(t'\) in the same rectangle \(3^e v+D\), \(e=Q_{t'}(x_k^2)+2Q_k(p)-j_*\in[0,C_R\sqrt L]\), \(0\le D\le\exp(C_R'\sqrt L)\). All preceding square states exceed \(P^{\beta-o(1)}\), by (1), (2), and the maximal bound in (4). Apply the [target-uniform first-entry continuation](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) to the full rectangle. For \(\xi\) small relative to \(\beta\) and the fixed constants, it supplies \(\gg Y/y\) sites within an interior fixed part of \([Y,2Y]\). Every successful cut at such a site meets a common high state with equal effective grade and then first enters \([1,y]\) at \(y\). The chronological and grade identities follow from \(t'=t-2k\) and the formula for \(e\). Disjoint fibres give \(\gg P/(yL)\) primes.

For their square minima, first entry gives \(m(x_k^2)=m(y)=m(p^2)\). For their root minima, fix any \(s>0\) for which the [uniform prime-root minimum moment](SHARPENED_MINIMUM_TRANSFER.md#prime-root) holds. At most \(O(P^{-s\Delta/2}P/L)\) primes on the entire octave have \(m(p)>P^{\Delta/2}\). Decrease \(\xi<s\Delta/2\). This last exception is then \(o(P/(yL))\) uniformly in the target, and can be removed after site selection. Every root state up to \(K\) exceeds \(P^{\Delta-o(1)}\), so the actual minimum occurs after this whole interval and is inherited by each \(x_k\). This proves the two minimum equalities.
