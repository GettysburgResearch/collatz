# A subquadratic synchronization word for every affine rectangle

**Source-qualified written theorem.** There are absolute constants \(\delta>0\) and \(C<\infty\) such that, for every \(H\ge2\), a single ordinary binary prefix of length at most \(CH^{2-\delta}\) synchronizes **all** affine inputs
\[
          3^e v+c,\qquad 0\le e\le H,\quad 0\le c\le \exp(H),                    \tag{1}
\]
where the indices are integers. On every positive completion of that prefix all the states at its terminal shortcut date agree exactly, as do their effective odd grades (initial \(e\) plus actual subsequent grade). The constants can be enlarged for small \(H\). The theorem asserts existence of a finite cylinder and imposes no lower probability at a fixed fraction of the diffusive time \(H^2\) beyond the mass of the constructed cylinder.

This strengthens the [sequential superdiffusive forcing bound](FORCED_SUPERDIFFUSIVE_FUSION.md). The new ingredient is to select the nearest pair in grade and restore small centered residuals across the whole surviving family before each new choice. The initial compression uses [PR222's centered packing recurrence](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) and [the adjacent-pair scalar tail and diameter argument](ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md#compression-to-boundedly-many-arms). Finite fusion words for a fixed pair were already given by [Lean Assurance Lab, Paper 212, “A translation on a prescribed class”](https://rstation.ai/problems/collatz/papers/212). [Paper 225, “Steering the two odd counts”](https://rstation.ai/problems/collatz/papers/225/v1) also uses prescribed mixed steps.

## The initial retained family

Let \(j=\lceil H^{2-\delta}\rceil\), with \(0<\delta\le1/2\) to be fixed after an absolute exponent below is available. At a prefix \(v=r+2^j z\), a retained label \((q_i,c_i)\) denotes the state \(3^{q_i}z+c_i\). Keep the centered real quantities
\[
                       R_i=c_i-3^{q_i}r/2^j
\]
relative to the **original input** at every subsequent stage, using the current full prefix and its length in this formula. Under a new digit the exact update is \(R_i'=(3^b R_i+b)/2\), where \(b\in\{0,1\}\) is this arm's actual departure parity. Each marginal \(b\) is fair under an unread Haar bit. Identical retained labels can be combined permanently.

At the initially shorter burn \(m_0=\lceil C_0 H\rceil\), expected residual weight \(\sum_i(1+|R_i|^{1/2})\) is \(O(H)\) by the packing recurrence, and the sorted adjacent grade differences sum to \(O(H)\). Applying the scalar absorption-tail estimate to each such adjacent pair for the next \(j-m_0\) dates gives
\[
  \mathbb E M_j\ll 1+H/\sqrt j,
  \qquad \mathbb E D_j\ll H,\qquad
  \mathbb E\sum_i(1+|R_i|^{1/2})\ll H+j,
\]
where \(M_j\) is the remaining number of distinct labels and \(D_j\) is their grade diameter. The second inequality is the simple-walk lower-survival and Fatou argument of the cited diameter proof applied to the pairs at \(m_0\). The last follows directly from the recurrence and the trivial intermediate grade range \(H+j\). All constants are absolute for \(j\ge2m_0\). Thus some \(j\)-cylinder has
\[
             M_0\ll 1+H^{\delta/2},\qquad D_0\ll H,\qquad
                       \max_i |R_i|\le H^{10}.                                    \tag{2}
\]
For example one can demand all three with positive fixed Haar probability by Markov, since \(j\le2H^2\). The index zero in \(M_0,D_0\) now refers to the start of the controlled merging.

## Merging a nearest pair and resetting all other arms

Assume the surviving count is \(J\ge2\), the diameter is \(D\), and every \(|R_i|\le H^{10}\). Sort the grades and select adjacent labels of gap \(d\le D/(J-1)\), including gap zero if available. On the unread tail use the lower-grade state as \(X\). The upper state equals \(3^dX+a\), with integer
\[
                       a=R_{\rm high}-3^dR_{\rm low},
                 \qquad \log(2+|a|)=O(d+\log H).
\]
The [valuation-controlled sign choice](FORCED_SUPERDIFFUSIVE_FUSION.md#a-deterministic-branch-toward-resonance) reaches equal slopes within \(O(d)\) digits. Indeed at positive gap \(k\), the first mixed departure can be chosen no later than \(v_2(3^k-1)\), in the direction decreasing the gap; the sum of those valuations plus one through \(d\) is \(O(d)\). At the tie, the difference \(b\) is an integer with \(\log(2+|b|)=O(d+\log H)\) by cancellation of the initial common \(X\) coefficient. The deterministic equal-slope words of Paper 212 reduce an even offset by halving and reduce odd absolute offsets at least three in two steps to at most \((3|b|+1)/4\). Magnitude one merges in three steps. The two labels therefore fuse in a specified extension of length \(t\le C_1(d+\log H)\). All previously fused labels stay fused.

For every arm, the absolute centered residual after this forced extension is at most \((3/2)^t(H^{10}+1)\). Now use fresh fair bits for a deterministic number \(t_r=\lceil C_2(t+\log H)\rceil\) of reset dates. For each of the at most \(M_0\) arms and its own marginal fair parity,
\[
  \mathbb E(|R_i'|^{1/2}\mid\mathrm{prefix})
        \le \chi |R_i|^{1/2}+C_3,\qquad
        \chi=(2^{-1/2}+(3/2)^{1/2})/2<1.
\]
Iterating marginally with \(C_2\) sufficiently large gives an absolute bound on the expected square root at the end of the reset, uniformly in the preceding forced word. No independence between arms is used. The union bound gives probability \(O(M_0 H^{-5})<1\) of any residual exceeding \(H^{10}\). Choose one reset extension satisfying the renewed bound. The total number of newly spent dates is at most
\[
             C_4(d+\log H)\le C_4(D/(J-1)+\log H).                               \tag{3}
\]
The survivor count decreased by at least one and the diameter increased by at most the number of spent dates, because each grade increments by zero or one at every date. The same cap \(H^{10}\) is used in every round; the update relative to the original input is what allows the simultaneous reset.

## Summing the cost

Let \(S=D_0+1+\) (total dates spent since (2)), so \(D\le S\). Equation (3) gives
\[
         S_{\rm next}\le (1+C_4/(J-1))S+C_4\log H .
\]
The visited integer counts \(J\ge2\) strictly decrease. Therefore the final value of \(S\) is at most
\[
   (D_0+1+C_4 M_0\log H)
           \prod_{k=1}^{M_0-1}(1+C_4/k)
            \ll (H+M_0\log H)(1+M_0)^{C_4}.
\]
The constants \(C_1,\ldots,C_4\) in the controlled stages were chosen independently of \(0<\delta\le1/2\). Choose \(\delta>0\) that small with \(1+C_4\delta/2<2-\delta\). The terminal cost is \(O(H^{2-\delta})\) by (2). Adding the first \(j\) dates proves (1). This is a single finite ordinary prefix, including the choices of resets. Each finite small \(H\) can also be treated by successive fixed-pair fusion, giving the common statement by increasing \(C\).

A linear lower bound holds for every synchronizing word. Put \(j=\lfloor H/\log 2\rfloor\). At each grade the allowed consecutive offsets contain a complete residue system modulo \(2^j\); the parity-word bijection therefore supplies an arm of initial grade zero with all first \(j\) departures even, and one of initial grade \(\lfloor H\rfloor\) with all first \(j\) departures odd. At date \(j\) their effective-grade gap is \(\lfloor H\rfloor+j\), so at least that many additional ticks are needed for equality. Thus every common word has length at least \(\lfloor H\rfloor+2\lfloor H/\log2\rfloor\).

## Stretched-exponential impurity on genuine ordinary power-length windows

There is an absolute \(\sigma>0\) with the following consequence. Fix a binary high-edge-invariant mark \(f\) of positive lower octave density and \(0<\gamma<1\). For every sufficiently large \(X\), at least \(X^{1-o(1)}\) integer centers in \([X,2X)\) have unmarked fraction at most
\[
                             \exp[-(\log X)^\sigma]                                \tag{4}
\]
on every integer interval containing the center of length at most \(X^\gamma\). The set of centers can have vanishing proportion. The same statement applies to the opposite mark if its lower octave density is positive.

Choose \(0<\sigma<\delta/(2-\delta)\). Write \(L=\log X\), \(S=L^\sigma\), \(H_1=\sqrt{LS}\); in particular \(S\log L=o(H_1)\). If \(Y\) is any fixed positive power of \(X\) up to a subpower factor, and the rectangle has grade width \(C_5 H_1\) and maximum offset \(\exp(C_5 H_1)\), its synchronization word has length
\[
                    b=O_{C_5}(H_1^{2-\delta})=o(\log Y).
\]
At least \(Y2^{-b}(1-o(1))\) ordinary \(v\in[Y,2Y)\) have this prescribed word. On the cylinder \(v=r+2^b w\), the common state is \(3^k w+T^b(r)\) because \(v\) itself is included. Its modulus \(3^k=Y^{o(1)}\) and \(0\le T^b(r)/3^k<2\). Thus the [row-normalized local progression law](LOCAL_TERNARY_PROGRESSION_LAWS.md) reads \(f\) with conditional probability bounded below by a positive constant using its ordinary lower octave density. Integer rounding costs \(O(1)\) cofactor positions. All prior states are above \(Y2^{-b}\), so high-edge invariance applies. This gives \(Y^{1-o(1)}\) genuinely all-marked rectangles.

For the real fibres use the [linear cell schedule and final maximal-inequality argument](FORCED_SUPERDIFFUSIVE_FUSION.md#windows-of-any-fixed-power-length-with-any-inverse-logarithmic-impurity). The source clock \(t=\lfloor\gamma L/\nu\rfloor\), \(\nu=\log2-\log(3)/2\), now uses \(k_*=\lfloor t/2-BH_1\rfloor\) and \(\alpha_*=3^{k_*}2^{-t}\); hence \(Y=\alpha_*X=X^{1-\gamma+o(1)}\). We verify the stretched-exponential per-cell failure estimate required here. In the [compressed-shift reset, (2)–(4)](../explorer_b/PRIME_SQUARE_DESCENT.md), replace the carry budget by \(K=\lceil\exp(D S)\rceil\) and its suffix grade threshold by \(B_0\sqrt{j S}\) at prefix \(j\). The burn uses \(O(\log K)=O_D(S)\) digits. Its deterministic survivor count is at most \(K^\theta\) with fixed \(\theta<1\). For any desired fixed \(A>0\), choose \(D\) then \(B_0\) sufficiently large: the term from suffix carry Markov bounds is \(O(L^2 K^{\theta-1})\) and the term from partial Hoeffding is \(O(K^\theta L\exp(-2B_0^2 S))\), both at most \(\exp(-A S)\) for large \(L\). The initial native bits in each cell have bounded likelihood; the same grade and carry bounds there use the unrestricted one-arm first moment without a shift burn.

After the initial cut \(s_0=\lfloor\gamma L/4\rfloor\), use blocks of \(h=\lfloor c(t-s)\rfloor\) until the remaining time is at most \(H_1\), with the same sufficiently small fixed \(c\) as in the linear comparison. Every complete \(h\) is \(\gg H_1\gg S\), so after its burn the terminal multiplier \(\le \exp[-\nu h'+O(\sqrt{h'S})]\) reduces the old carry budget \(K^2\) to at most one. The budget therefore resets at every cut. The absolute grid likelihood is bounded on each cell since its candidate variation has logarithm at least \(\nu(t-s)+(B/2)(\log3)H_1-O(1)\) as long as the current grade is centered to within \((B/2)H_1\). Union over the \(O(L)\) candidate grades and \(O(\log L)\) cuts before following any actual path. The accumulated grade tolerance is \(O(S\log L+\sqrt S\sum\sqrt h)=O(H_1)\) including the initial block. The last at most \(H_1\) ticks allow an additional \(H_1\) grade tolerance and final carry \(\exp(O(H_1))\). Enlarge \(B\) after fixing the reset constants to close the induction. Choosing \(A\) large, outside an \(\exp(-3S)\) fraction of **each** source cell every path remains above the fixed mark boundary and ends in its \(C_5H_1\) rectangle.

The selected all-\(f\) cells have total length \(X^{1-o(1)}\). Their length \(1/\alpha_*\) exceeds \(X^\gamma\) by \(\exp(\Omega(H_1))\). Discard their two boundary strips and apply the discrete weak maximal inequality to the unmarked sites in each cell. At most \(O(\exp(-2S))\) of the centers violate (4) on some eligible interval. This proves the claim. The construction does not prescribe the disposition of marks at the square roots of the selected centers. A proof of an opposite-mark root in the needed physical cell, or a separate mechanism forcing square compatibility, remains open.
