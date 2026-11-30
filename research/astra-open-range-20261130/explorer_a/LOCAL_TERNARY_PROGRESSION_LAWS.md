# Complete future laws in each prescribed odd-modulus class of a translated interval

**Source-qualified written corollary.** Explorers A and C independently identified the extra-depth joint mixing input during this pass. This note uses Weaver–Wren's analytic theorem and the prior physical transfer arguments identified below. Its application to diffusive simultaneous fusion gives a mark-linear positive supply in the whole prime-square clock range. The comparison concerns the local population in the same physical interval.

Let \(I=[Z,Z+H)\) with integer \(Z,H\ge1\). Let \(V\) be uniform on its positive integers and \(V_r\) be uniform on those congruent to \(r\bmod q\), where \(q\) is odd. Write \(T\) for the ordinary shortcut and \(Q_j\) for its number of odd departures through \(j\) steps. For every \(B>0\) there are \(c_B,C_B>0\) such that, for all sufficiently large \(H\), if
\[
 t=\lfloor(\log_2 H)/4\rfloor,\qquad q\le H^{c_B},
\]
then, uniformly in the translated interval, residue, and integer \(j\ge t\),
\[
 d_{\rm TV}\bigl({\cal L}(T^j V_r,Q_j(V_r)),
                   {\cal L}(T^j V,Q_j(V))\bigr)
 \le C_B(\log H)^{-B}.                                                \tag{1}
\]
The complete future trajectory and all its subsequent grades are deterministic functions of the pair in (1). A binary mark invariant on all edges above fixed \(R_0\) therefore has the same normalized mean in \(I\cap(r+q\mathbb Z)\) as in \(I\), up to the right side of (1), provided \(Z2^{-t}>R_0\). These statements allow moving tests on the whole displayed output.

**Prior scope.** [Weaver–Wren, Paper 48 v2, §8, (65)–(66)](https://rstation.ai/problems/collatz/papers/48/v2) proves the fractional-extra-trit mixing used here. [PR195's physical-source argument](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/PHYSICAL_SOURCE.md) transports an individual source trit to its actual endpoint with the total retained. [PR213, source suffix law](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/linear/source_suffix_law.md) handles a linear number of trits in joint sum norm. Its [collision source marks, (4)](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/linear/collision_source_marks.md) includes translated intervals and a true local row marginal. Averaged joint sum norm alone permits a bad individual class of mass \(q^{-1}\). [The earlier true-gate Palm law, (1)](https://github.com/GettysburgResearch/collatz/blob/3d1f38b7740b34e196fca7f145e4e1e872bbdaea/research/astra-global-rigidity-20261128/mass/TRUE_GATE_PALM_WORDS.md) already pays the individual class normalization at small power modulus, via complete *fine* periods, for its strict-gate and fixed-target test. [PR215, arithmetic progression floor, (2)–(4)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) already supplies the mixed-conductor joint oscillation, as well as a different uniform \(1/a\) lower floor for the antecedents of a supplied target \(a\) in all odd classes. Explorer C located this prior mixed-conductor result. We use that observation at all physical outputs, before any test, in the sliding local interval.

## Odd inputs at a fixed odd depth

Take an interval \(J\subset(0,\infty)\) of length \(D\), and initially only odd integers there. Give every odd input weight \(2/D\), or \(2q/D\) on the prescribed class and zero elsewhere. The masses are \(1+O(q/D)\). Put \(U(x)=(3x+1)/2^{v_2(3x+1)}\) and \(S_N\) for the sum of its first \(N\) valuations.

For \(N\) original independent positive geometric gaps with probabilities \(2^{-e}\), read outwards from the endpoint, let \(S\) denote their total and \(\beta\) their affine offset. A word gives a positive odd source at a positive odd \(y\) exactly when \(y\equiv\beta\bmod3^N\), and its unique source is \(x=2^S(y-\beta)/3^N\). Indeed divisibility of the composite expression forces divisibility at each prefix, and each integral inverse takes a positive odd value to a positive odd value. Different words at the same source and odd depth cannot occur. Write \(M=3^N\) and
\[
 P_s(z)=\Pr(S=s,\ \beta\equiv z\bmod Mq),\qquad
 P_s^*(z)=q^{-1}\!\!\sum_{w\equiv z\ (M)}P_s(w).
\]
Write \(q=3^k d\) with \((d,6)=1\). Paper 48, Theorem 6, together with PR215 (3), gives
\[
 \sum_s\sum_{z\bmod Mq}|P_s(z)-P_s^*(z)|\le C_B N^{-B}
                    \qquad(k+\log d\le\delta_B N).                          \tag{2}
\]
Indeed PR215 (3) first replaces the joint \(3^{N+k},d\) mass at every total by its \(3^{N+k}\) marginal times uniform on the \(d\)-coordinate, in summed absolute error \(O_B(N^{-B})\). Paper 48 (66) then replaces its last \(k\) trits by uniform while keeping the first \(N\). The Chinese remainder bijection makes the result exactly \(P_s^*\). The pure ternary or pure coprime factor is covered by omitting the vacuous stage. The spatial sums use probability masses with no extra normalization.

Discard \(s>4N\). On odd binary Haar inputs the \(N\) gaps are iid positive geometric, so this costs \(O(e^{-cN})\). On either physical population the event is read by \(4N+1\) binary bits. Coprimality of \(q\) to two gives an ordinary sampling error \(O(q2^{4N}/D)\), uniformly in \(J,r\).

For the remaining totals replace \(x\in J\) by \(y\in (M/2^s)J\). An affected source is within \(2^{4N}\) of a boundary because
\[
 0\le (2^s/M)\beta
   =\sum_{i=1}^N 3^{i-1-N}2^{s-S_i}<2^s .
\]
For each of the two populations the unsigned total reassignment costs \(O((2^{4N}+q)/D)\). This estimate includes newly admitted words: they too decode to actual odd integers, each with its unique length-\(N\) word. Nominal filters use only positive outputs.

For this nominal interval the exact coefficient at \((s,y)\) of prescribed minus unrestricted source is
\[
 \frac{2q\,2^s}{D}\,
 1_{\{y\in (M/2^s)J,\ y\ {\rm odd}\}}
 \left(P_s(y-M2^{-s}r)-P_s^*(y-M2^{-s}r)\right).                     \tag{3}
\]
All arguments are taken modulo \(Mq\). The unit \(2^{-s}\) is the inverse of \(2^s\) in this ring. Subtracting \(M2^{-s}r\) retains the coarse \(M\)-class and imposes the original \(x\bmod q\) exactly.

At fixed \(s\) any residue at the full period \(Mq\) occurs at most \(1+MD/(2^sMq)=1+D/(2^s q)\) times in that physical output interval, with an immaterial constant for real endpoints. Summing the absolute values of (3) over actual \(y\) therefore costs
\[
 C(1+q2^s/D)\sum_{z\bmod Mq}|P_s(z)-P_s^*(z)|.
\]
This is the single-class saving. Its shift is constant at the given total, so summing over the full period loses no residue-specific information. By (2), after restoring the two errors, the sum-norm discrepancy on the full \((U^Nx,S_N(x))\) space is
\[
 C_B(1+q2^{4N}/D)N^{-B}
     +O\bigl(e^{-cN}+q2^{4N}/D+(2^{4N}+q)/D\bigr).                 \tag{4}
\]

## Back to a native date

For either original population decompose \(n=2^a x\) with \(x\) odd. The exponent \(a\) has total mass \(O(2^{-A}+q/H)\) on \(a>A\), by one residue count. Take \(N=\lfloor t/8\rfloor\), \(A=N\). At fixed \(a\le A\) the new source interval has length \(D=H/2^a\), the prescribed odd-modulus class is \(2^{-a}r\bmod q\), and its unnormalized mixture weight in (4) is \(2^{-a-1}\). This is an exact equality for the measures \(H^{-1}\) and \(q/H\) on the original inputs. The latter differs from its probability normalization by \(O(q/H)\). Choose \(c_B\) small enough that \(k+\log d\le\delta_B N\) and \(q2^{4N+A}/H\le H^{-1/2}\) for large \(H\).

On the retained totals \(s\le4N\) one has \(a+s\le5N\le t\). Given \((a,s,U^Nx)\), run this physical odd endpoint for the remaining \(j-a-s\) shortcut dates; its final grade is \(N\) plus the further odd count. This single map works for every \(j\ge t\), and contraction of sum norm gives (1) after summing the mixture. Omitted binary valuations and large totals had exponentially small mass. The intermediate real-height lower bound \(T^i n\ge n/2^i\) for \(i\le t\) proves the mark corollary.

## Consequences for simultaneous clouds and prime squares

For a binary mark \(f\) invariant above a fixed boundary with lower octave density \(d_-\), the [all-arm theorem](ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md) proves that all labels of its diffusive rectangle physically fuse by \(b=\lfloor\eta\log_2Y\rfloor\) with probability at least \(p(A,\eta)>0\) for every fixed \(0<\eta<1\). On a successful binary cylinder the common endpoint is \(3^g w+c\), \(0\le g\le b\), with \(w\) in an octave beginning at \(W=Y/2^b+O(1)\). The ambient octave has length \(H=3^g W+O(3^g)\). Rounding and reducing \(c\bmod 3^g\) move \(O(1)\) cofactor positions. Choose \(\eta>0\) **once**, independently of \(f,d_-\), small enough that \(3^b\le W^{c_1}\). Equation (1) reads the mark on each such cylinder with conditional probability at least \(d_--o(1)\), uniformly in that cylinder. Thus, for each fixed rectangle parameter \(A\), its all-\(f\) proportion has liminf at least
\[
                              p_A d_- \qquad(p_A>0).                  \tag{5}
\]
All component dependence here is in the original mark density and its convergence onset. Applying the independently proved [uniform prime-square fibre clock](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) with its absolute fixed good fraction and fixed \(A\) gives the same type of lower bound \(c_*d_-\) for the lower relative proportion of its marked prime squares, with \(c_*>0\) independent of that fixed mark. The terminal cell images of the square octave range through proportional scales; one may use any fixed whole base octave within that range and discard the two clipped endpoint cells. The corresponding prime fibres have comparable lengths up to absolute factors.

Equation (1) compares a progression with its own physical window. If a whole window is almost entirely in another component, the estimates allow its small-power ternary subprogressions to share that local bias. No universality of the local window mean or convergence of all prime squares follows.
