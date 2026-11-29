# Prescribed expanding arms with their true least ancestor in every fixed target cone

**Source-qualified written theorem.** Write \(T\) for the positive shortcut and \(U(x)=(3x+1)/2^{v_2(3x+1)}\) on positive odd integers. Let \(E\) consist of odd-valuation itineraries beginning with 80 ones and subsequently concatenating arbitrary blocks \((1)\) and \((2,1,1)\). There is an absolute \(\kappa>0\) with the following property. Fix **any** positive odd ternary unit \(b\). For all sufficiently large \(X\), every \(k\le\kappa\log_2 X\), and every length-\(k\) prefix \(w\) of a word in \(E\), write \(S\) for its total valuation. At least
\[
                         c_b X/2^{S+1}                                           \tag{1}
\]
odd \(r\in[X,2X]\) have all three properties.

1. The first \(k\) valuations of \(r\) are exactly \(w\).
2. At **every** \(0\le j\le k\), the least positive ordinary integer whose forward path reaches \(U^j r\) is exactly \(r\). Every competing source and every possible arrival date are included.
3. From \(y=U^k r\) the path goes on to the prescribed \(b\). Its first odd hitting time from \(y\) is \(\log(y/b)/\log(4/3)+O_b(\sqrt{\log X})\). Its additional shortcut time is \(2\log(y/b)/\log(4/3)+O_b(\sqrt{\log X})\).

The onset and proportion can depend on \(b\). The exponent \(\kappa\) and collection \(E\) do not. The arm grows by a fixed exponential factor in \(k\), up to an absolute constant, as the complete block gains are \(3/2\) and \(27/16\) and each partial block has bounded loss. In particular some polynomially rising arms of logarithmic length with this unrestricted least-ancestor property are certified to reach 1 within the stated additional time.

The earlier proof at b1515a40 already gives the expanding Cantor family, its common ternary screen and the unrestricted least-ancestor conclusion on a positive fraction of each growing dyadic population. The new conclusion here is simultaneous targeting of an arbitrary specified ordinary cone at a central physical clock, with positive fraction **within the same exact growing prefix**. Weaver also constructed logarithmically delayed first meetings with quantitatively controlled smaller visitors in specified layers. [Original least-ancestor arm theorem](https://github.com/GettysburgResearch/collatz/blob/b1515a40078e41c3be2862eaf53b62f1b42dff2e/research/fixed-floor-shells/CANTOR_COMPLETIONS.md) · [Weaver, Paper 180, Theorem 1 and §3.1](https://rstation.ai/problems/collatz/papers/180/v1)

## A fixed-width endpoint progression with a central return clock

Use the genuine ternary exact-total and bounded-intercept floor, the \(Q=1\) case of (4)–(5) of the PR215 arithmetic-progression proof. There are absolute \(F,\delta,c>0\). At each large odd depth \(n\), each integer \(|s-2n|\le\sqrt n\), each \(h\le\delta n\), each odd unit target \(a\) and each class \(v\bmod 3^h\), it supplies
\[
                    \gg \frac{2^s}{3^n3^h\sqrt n}
\]
distinct odd sources \(y\equiv v\bmod3^h\), reaching \(a\) in \(n\) odd departures of total \(s\), for which \(y=2^s(a-\beta)/3^n\) and \(0\le\beta\le F\). The proof prescribes the class \(a-3^n2^{-s}v\bmod 3^{n+h}\) of \(\beta\), a unit when \(n\ge1\). It recovers positive ordinary sources by exact inverse legality. This analytical input is separately sourced. [PR215, exact mixed-conductor floor and ordinary realization](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)

Choose a fixed odd nonperiodic ternary unit \(a>100(F+1)\) with one odd transition to \(b\). The positive integral parents \((2^e b-1)/3\) include unboundedly many units, by varying \(e\) in the appropriate class modulo two and then modulo six. At most one parent is periodic. An earlier visit to \(b\) on a path continuing through \(a\) and then back to \(b\) would put \(a\) on a cycle.

For large \(Y\) and \(0\le h\le\delta'\log_2Y\), each class \(v\bmod3^h\) contains \(\gg_b Y/3^h\) odd \(y\in[5Y/4,3Y/2]\) with the required clocks into \(b\). Here \(\delta'>0\) is absolute. Put \(\alpha=\log_2 3\) and \(n_*=\log_2(Y/a)/(2-\alpha)\). For \(|n-n_*|\le c_0\sqrt{n_*}\), use the integer \(s\) when
\[
                    1.30\le \frac{2^s a}{3^nY}\le1.40.
\]
A positive proportion of this interval of \(n\)'s works uniformly over its initial phase. The fractional parts of \(n\alpha+\log_2(Y/a)\) follow an irrational rotation, and visits to the fixed open arc of acceptable fractional parts have bounded gaps uniformly in phase. Choose \(c_0\) small. Then \(|s-2n|\le\sqrt n\), and \(h\le\delta n\) for large \(Y\) after choosing \(\delta'\) small. The bounded real intercept puts each source in \([5Y/4,3Y/2]\). Each working slice contributes \(\gg_b Y/(3^h\sqrt{n_*})\) sources. The \(\gg\sqrt{n_*}\) depths are disjoint because \(a\) is nonperiodic. Summing proves the assertion. Also \(n=\log(y/b)/\log(4/3)+O_b(\sqrt{\log Y})\) and \(s=2n+O(\sqrt{\log Y})\). The fixed step from \(a\) to \(b\) changes the clocks by fixed constants.

## Paying for the binary prefix and the trit screen together

Use additive Haar mass on \(\mathbb Z_3\). The prior Cantor theorem supplies one measurable \(G\) of mass \(>0.012\) consisting of ternary inputs passing all strict inverse competitor tests, simultaneously for all dyadic words in \(E\). Choose a compact \(K\subset G\) of mass \(>0.012\). For any \(\eta>0\), choose a finite union \(V\) of classes modulo \(3^L\) containing \(K\), with mass of \(V\setminus K\) below \(\eta\). The precision \(L\) will be fixed in terms of \(b\) before \(X\) grows.

For the supplied \(w\), the starts \(r\) occupy one odd class modulo \(2^{S+1}\). Their true endpoint is
\[
                 y=3^k 2^{-S}(r+D_w),\qquad 0\le D_w<2.
\]
The correction bound follows from the prior \(K_0<2\) occupation estimate for \(E\), including partial prefixes. Increasing \(r\) by \(2^{S+1}\) increases \(y\) by \(2\cdot3^k\). For any specified \(z\bmod3^L\), imposing \(r\equiv z\bmod3^L\) makes the endpoint range over one odd class modulo \(2\cdot3^{k+L}\), bijectively as the high integer parameter varies. This pays the full ternary conductor caused by the binary prefix.

Set \(P=3^k2^{-S}\), \(Y=PX\). Every nonempty forward prefix in \(E\) has \(P>1\), and \(P\le(3/2)^k\). The preceding endpoint interval pulls back inside \([X,2X]\). With \(\kappa\) sufficiently small in terms of \(\delta'\), \(k+L\le\delta'\log_2Y\) for large \(X\), uniformly over the words. Each \(z\) in \(V\) supplies \(\gg_b Y/3^{k+L}=\gg_b X/(2^S3^L)\) different original starts going on to \(b\) with the claimed clocks. Summing the disjoint classes gives at least \(\gamma_b\,|V|X/2^{S+1}\) candidates, where \(|V|\) is Haar mass and \(\gamma_b>0\) is independent of \(L,w,X\).

Take \(M_X=\lceil0.51\log_2X\rceil\). For each \(w\) the earlier short-competitor passing set \(G_{w,M_X}\) is a union of trit classes modulo \(3^{M_X}\) and contains \(K\). The loss from \(V\setminus G_{w,M_X}\) on our binary class is at most
\[
                   \eta X/2^{S+1}+O(3^{M_X}).
\]
This upper deletion requires no independence from the target-hit selection. The error is \(o(X/2^{S+1})\) uniformly for \(k\le10^{-6}\log_2X\) since \(S\le2k\). Choose \(\eta<0.003\gamma_b\). On the passing set the original affine and integer-gap argument excludes every smaller competitor of total valuation at most \(M_X\). The old all-comparable-first-hits bound removes at most
\[
 O\!\left((1+\log X)^2[4X(3/2)^k]^{1-1/20000}\right)=o(X/2^{S+1})
\]
further original starts and handles unrestricted arriving clocks. This last estimate uses injectivity of \(r\mapsto U^j r\) on the prefix for each \(j\). It is also an absolute upper deletion. Taking \(\kappa\le10^{-6}\) proves (1). [Original affine gap, ternary projection and final long-competitor deletion](https://github.com/GettysburgResearch/collatz/blob/b1515a40078e41c3be2862eaf53b62f1b42dff2e/research/fixed-floor-shells/CANTOR_COMPLETIONS.md) · [FS-016 and its quantitative reserve](https://github.com/GettysburgResearch/collatz/blob/b1515a40078e41c3be2862eaf53b62f1b42dff2e/research/fixed-floor-shells/QUANTITATIVE_PRESSURE.md)

## Ordinary cones with an arbitrarily high floor

For any \(M\), there is a fixed nonperiodic odd unit \(b\) that reaches 1 and whose **entire** positive precursor set misses \([1,M]\). The \(b_j=(4^j-1)/3\), \(j\ge2\), are distinct and reach 1 in one odd transition. Infinitely many are ternary units. Each of the finitely many starts \(n\le M\) either misses 1 and cannot visit any \(b_j\), or reaches 1 after finitely many transient states and can visit only finitely many \(b_j\). Choose one remaining unit \(b_j\). Its full precursor indicator has precisely the one defective shortcut departure at \(b_j\), while its natural density is positive by the fixed-target theorem.

The construction above works for **every** requested word and growing clock inside this one fixed terminating cone. The precursor cone of each protected waypoint \(U^j r\) has actual minimum exactly \(r\), including the final waypoint before the return to \(b\). On the cone of \(b\) the real first-hit mark obtained by multiplying \(3v/(3v+1)\) before that hit belongs to \([\exp(-O_\eta(M^{\eta-1})),1]\) for any \(H_2(\log_3 2)<\eta<1\). The uniform simple-path occupation estimate gives this by summing reciprocals on dyadic shells. Its corrected heights along the cone lie in \(b\,2^{\mathbb Z}3^{\mathbb Z}\). This genuine positive-integer control has one exceptional outgoing edge and a fixed positive total density. [Uniform orbit occupation](https://rstation.ai/problems/collatz/papers/28/v3) · [Ordinary rooted correction laws and fixed-target dependencies](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md)

A separate elementary observation accommodates arbitrary finite rooted **acyclic** templates. Take a finite collection of actual raw shortcut paths ending at one ordinary \(y_0\) and identify shared vertices. Let \(K\) be the maximum number of odd departures on a path to \(y_0\). The direct odd parents \(a_j=(2^{e_0}4^j b-1)/3\) of the fixed \(b\) visit every residue modulo \(3^K\), since \(2^{e_0}b\equiv1\bmod3\) and \(v_3(4^d-1)=1+v_3(d)\) for \(d>0\). Choose arbitrarily large \(a_j\equiv y_0\bmod3^K\). Each original vertex \(v\), at remaining raw length \(t\) and odd grade \(q\), becomes
\[
                      v'=v+2^t(a_j-y_0)/3^q .
\]
The unchanged word leads from \(v'\) to \(a_j\). Shared paths agree, and distinct vertices stay distinct after excluding finitely many \(a_j\). Affine lines of unequal slopes meet at most once, and distinct original vertices distinguish equal slopes. Every transplanted vertex lies in the same fixed known terminating cone above \(M\). For the finite displayed paths the first-hit marks at \(b\) tend uniformly to one as \(j\to\infty\): the corrected height is \(2^t3^{-q}(a_j+1/3)\), and the actual height is the displayed expression. Template transplantation alone does not assert least-ancestor status. The quantitative theorem supplies that stronger feature for \(E\).

The roots and starting integers in (1) can change with \(X,k,w\); all arms constructed in the known terminating cone subsequently descend to \(b\). Macroscopic precursor mass at every point of **one fixed unbounded forward ray** is a stronger demand. Full ordinary convergence is **OPEN**.

The [Std Lean kernel](ProtectedArms.lean) checks the raw-word lift for every parity word and every integral nonnegative displacement, its binary displacement cost, and the direct-parent halving clock under Lean 4.36.0. The finite Python replay checks 2,942 exact prefix/progression projections, 4,425 physical paths in 231 transplanted graphs, and 5,153 protected waypoint/target incidences by following every smaller candidate through the standard cycle. The analytical atom floor, unrestricted growing inverse screen, approximation and density argument are written mathematics. [Local replay receipt](../../../reports/astra-open-horizon-20261129/explorer_b/protected-arms-replay.txt)
