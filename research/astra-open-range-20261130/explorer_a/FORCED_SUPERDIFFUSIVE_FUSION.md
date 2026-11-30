# Forcing an entire superdiffusive affine family to synchronize

**Source-qualified written theorem.** Let \(Y\) grow, \(L=\log Y\), \(H=C_0\sqrt{L\log L}\), with \(C_0>0\) fixed. Let \(f\) be a binary mark invariant on all positive shortcut edges whose endpoints exceed a fixed boundary and having positive lower octave density. There are at least
\[
                    Y\exp[-L^{1/2+o(1)}]                                          \tag{1}
\]
integers \(v\in[Y,2Y)\) for which **every** \(3^e v+c\), \(0\le e\le H\), \(0\le c\le\exp(H)\), has mark one. In fact all these arms physically fuse at a common date with equal effective grades within a fixed small fraction of \(\log_2Y\). Here and below the upper expression \(L^{1/2+o(1)}\) in an exponential loss means some quantity bounded by \(L^{1/2+\epsilon}\) eventually for every fixed \(\epsilon>0\). The earlier [diffusive rectangle theorem](ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md) gives positive **constant** supply for fixed \(H/\sqrt L\); the present theorem produces a rare positive supply past that range using prescribed mixed moves.

## A deterministic branch toward resonance

On a common unread binary tail take a pair represented as \(X,3^d X+a\), \(d>0\), with \(X\) odd-affine in that tail and \(a\) any integer. The use of odd-affine here refers to the coefficient; both parities of \(X\) occur. Let \(v_d=v_2(3^d-1)\ge1\). On integer lifts their first different departure date is \(t=v_2((3^d-1)X+a)\), unless their difference vanishes. Indeed until the first disagreement all previous branches agree, and the valuation of a nonzero state difference drops exactly one per tick. If \(v_2(a)<v_d\), this \(t\) is fixed and less than \(v_d\). Otherwise choose the parity of \(X\) to make \(t=v_d\). This choice uses at most the first input bit. If \(t\ge1\), the input bit at position \(t\) remains free; it toggles the parity of \(T^tX\) since the coefficient of the unread tail at that date is odd. At a known mixed date the other arm has opposite parity. If \(t=0\) no initial parity was prescribed. In either case choose the first arm odd and the second even. The effective-grade difference falls from \(d\) to \(d-1\) in at most \(v_d+1\) dates on a nonempty binary cylinder. The current lower-grade arm remains odd-affine in the new unread tail. Repeat until the grades coincide.

By the elementary factorization of \(3^d-1\), \(v_d=1\) for odd \(d\) and \(v_d=2+v_2(d)\) for even \(d\). Hence \(\sum_{1\le d\le D}(v_d+1)\ll D\). Any initial effective-grade gap \(D\) can therefore be driven exactly to zero in \(O(D)\) dates, using one positive binary cylinder, independently of the normalized intercept. The assertion is about the existence of a prescribed extension. It does not give a typical linear meeting time for a pair on an unrestricted Haar tail.

## Compressing and then merging the remaining labels

Use the [PR222 uniform centered packing recurrence](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) and the [first part of the diffusive supply proof](ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md#compression-to-boundedly-many-arms). Choose a fixed small \(\eta>0\) below, \(j=\lfloor\eta\log_2Y/2\rfloor\). The initial number and the initial residual weight are each at most \(\exp(O(H))\), the maximum initial exponent is \(H\). At a burn \(m_0=\lceil C H\rceil\) the expected retained weight is \(O(H)\) by the packing recurrence, with absolute constants. After sorting the retained list the initial adjacent grade differences sum to \(O(H+m_0)\). The conditional scalar nonfusion bound for each adjacent pair, summed after \(j-m_0\) further dates, gives expected retained count \(O(1+H/\sqrt L)\) at \(j\). Its grade diameter has expectation \(O(H)\) by the same neighboring simple-walk survival and Fatou argument as in the diffusive proof; the constants multiplying \(H\) are uniform. The packing recurrence also gives expected residual weight \(O(j+H)\) at \(j\), using the deterministic bound on the grade range. Fixing the residual power at \(1/2\), Markov gives a set of \(j\)-prefixes of Haar mass at least \(1/2\) on which the following all hold:
\[
     M\ll1+H/\sqrt L,\qquad D_{\rm span}\ll H,\qquad
                       \max_i|R_i|\le L^6.                                        \tag{2}
\]
The constants in (2) may depend on fixed \(C_0,\eta\).

On each such prefix rebase at a lowest-grade arm \(X\). The remaining arms become \(3^{d_i}X+a_i\), \(0\le d_i\ll H\), with \(\log(2+|a_i|)=O(H+\log L)\) because \(a_i=R_i-3^{d_i}R_{\rm low}\). Choose two still distinct representatives, and suppose \(w\) dates of this final merging procedure have already elapsed. Their current relative grade is at most \(O(H+w)\). They are still comparable as odd-affine arms with a power-of-three ratio after ordering by grade. The deterministic branch above uses \(O(H+w)\) further dates to reach equal slopes. At that date \(\tau=O(H+w)\) the physical difference between the two states is a constant integer \(b\) with
\[
                             \log(2+|b|)=O(H+w).
\]
Indeed, when the usual affine shortcut formula is expanded in the **original rebased** \(X\), its term involving \(X\) cancels at equal slopes. The remaining initial intercept term of each arm has absolute value at most \((3/2)^\tau|a_i|\), and each added physical carry is between zero and \((3/2)^\tau-1\). On the resonant prefix one arm is Haar in the fresh tail and the other its translate by \(b\). The [counted-translation bound, arbitrary displacement](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md#true-integer-state-fusion-at-resonance) is \(C\sqrt{\log(2+|b|)/(1+t)}\) for failure by \(t\). Thus another extension of length \(O(H+w)\) makes these two states and grades agree. Counted fusion is a property of the finite cylinder. Previously fused arms stay fused throughout.

Repeat at most \(M-1\) times. The spent length satisfies \(w_{\rm next}+H\le C_1(w+H)\) for a fixed \(C_1\); hence the entire extension uses at most
\[
                  J=H\exp(O(M))=L^{1/2+o(1)}
\]
dates by (2). From every good \(j\)-prefix choose one successful extension and pad it to a common integer upper bound \(J\). Its conditional Haar mass is at least \(2^{-J}\). This is a lower bound even though selecting these branches can make the intermediate trajectories extremely atypical. The total date \(b=j+J\) is eventually less than \(\eta\log_2Y\).

Counting complete \(b\)-cylinders transfers the event to ordinary integers with error \(O(2^b/Y)\), much smaller than \(2^{-J}\). The common endpoint on each cylinder containing \(v=r+2^bw\) is \(3^k w+T^b(r)\) because the arm \(v\) was included. The unread cofactor spans an octave of size \(Y2^{-b}+O(1)\), and \(0\le T^b(r)/3^k<2\). Choose \(\eta\) sufficiently small for the [local odd-progression output law](LOCAL_TERNARY_PROGRESSION_LAWS.md) to read the designated mark with conditional probability bounded below by half its lower octave density, uniformly on every successful cylinder. Every state before that cut exceeds \(Y2^{-b}\) and respects high-edge invariance. This proves (1).

## Windows of any fixed power length with any inverse-logarithmic impurity

For each fixed \(0<\gamma<1\), \(P>0\) and all sufficiently large \(X\), at least
\[
                   X\exp[-(\log X)^{1/2+o(1)}]
\]
centers in \([X,2X)\) have proportion of unmarked sites at most \((\log X)^{-P}\) on **every** interval containing the center of integer length at most \(X^\gamma\). In this statement the center and all sites are ordinary positive integers. The earlier [fixed-tolerance theorem](../explorer_c/POWER_LENGTH_INTERVALS_AND_COMPONENTS.md) gives a positive constant fraction of centers for each fixed impurity. Here the impurity tends to zero at a specified rate.

Write \(L_1=\log X\), \(K_1=\sqrt{L_1\log L_1}\), \(t=\lfloor\gamma L_1/\nu\rfloor\), \(\nu=\log2-\log(3)/2\), \(k_*=\lfloor t/2-B K_1\rfloor\), and \(\alpha_*=3^{k_*}2^{-t}\), with a fixed sufficiently large \(B\) as below. The linear-fibre proof of the fixed-tolerance theorem uses consecutive cells \(I_v=[v/\alpha_*,(v+1)/\alpha_*)\) at \(v\asymp Y_*=\alpha_*X\), where \(\log Y_*\sim(1-\gamma)L_1\). For clarity, on **each** such cell the following stronger estimate holds outside probability \(O(L_1^{-P-3})\):
\[
 \max_{i\le t}|Q_i(n)-i/2|\le(B/2)K_1,\qquad E_t(n)\le\exp(C K_1).                \tag{3}
\]
The initial \(s_0=\lfloor\gamma L_1/4\rfloor\) native bits have bounded likelihood on each cell. Use maximal Hoeffding and the fair carry prefix first moment there. At subsequent cuts with remaining time \(t-s>K_1\), use blocks of length \(h=\lfloor c(t-s)\rfloor\), for small fixed \(c>0\). For each candidate grade \(k=s/2+O((B/2)K_1)\), \(\alpha=3^k2^{-s}\le1\) and
\[
      \log(\alpha/\alpha_*)\ge\nu(t-s)+(B/2)(\log3)K_1-O(1).
\]
Thus the monotone comparison (3) of the fixed-tolerance proof bounds the probability of any test on \(\lfloor\alpha n\rfloor\bmod 2^h\) by a fixed constant times its Haar probability. For the polynomially many old candidate grades use the [compressed carry-reset test, (2)–(4)](../explorer_b/PRIME_SQUARE_DESCENT.md#2-resetting-the-additive-intercept). Choosing its probability exponent larger than \(P+8\), its failure summed across candidates and all \(O(\log L_1)\) cuts is \(O(L_1^{-P-3})\). It preserves a fixed polynomial carry budget and bounds each new partial-grade discrepancy by \(C\log L_1+C\sqrt{h\log L_1}\), uniformly over the admissible old shifts. Geometric block lengths have \(\sum\sqrt h=O(\sqrt{L_1})\). The last at most \(K_1\) ticks cost at most \(K_1\) more grade error and grow the polynomial carry by at most \((3/2)^{K_1}\). The constants in these grade/reset estimates are fixed before taking \(B\) large enough for (3). The upper grid likelihood is absolute for any such fixed \(B\) past its onset. This proves (3) without conditioning a test on a grade already selected.

Every path in (3) keeps its mark up to \(t\), since the states are at least \(\exp((1-\gamma)L_1-O(K_1))\). At that date it belongs to the family \(3^e v+c,\ 0\le e\ll K_1,\ 0\le c\le\exp(C'K_1)\). Apply (1) at the terminal octave \(Y_*\), using \(\sqrt{\log Y_*\log\log Y_*}\asymp_\gamma K_1\). Thus the stated lower proportion of cells has impurity \(O(L_1^{-P-3})\). At most two partial endpoint cells are discarded. In a full selected cell, the integer weak maximal inequality for the impurity indicator excludes \(O(L_1^{-3})\) of centers with some eligible interval of impurity greater than \(L_1^{-P}\), after deleting the two boundary strips of width \(X^\gamma=o(1/\alpha_*)\). This gives the simultaneous conclusion.

The theorem can be applied to either positive-density component mark. It leaves the locations of its rare selected intervals dependent on the mark. Pairing a prescribed opposite-component root \(m\) with one of those intervals containing its own preceding square gap remains open. Integer incidences on [an inverse log power of every such gap](ODD_UNIT_POPULATION_IN_EVERY_SQUARE_GAP.md) alone do not supply that pairing.
