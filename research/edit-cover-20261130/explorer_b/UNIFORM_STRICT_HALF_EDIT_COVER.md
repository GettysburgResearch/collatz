# A strict half-rate edit cover for every binary word by an ordinary Collatz tree

**SOURCE-QUALIFIED written theorem.** Use the positive shortcut map with branches \(u/2\) and \((3u+1)/2\). For a binary word \(w\), let \(D_b(w)\) be its ordinary unit-cost Levenshtein distance to the parity word of any positive integer path ending at \(b\), with the comparison source and depth free. There is an absolute \(\gamma<1/2\) such that
\[
 \limsup_{N\to\infty}\ \max_{|w|=N}\ \sup_{b\ge1,\ 3\nmid b}
           \frac{D_b(w)}N\ \le\gamma.
 \tag{1}
\]
More precisely, take the fixed positive extra-depth constant \(\delta_*\) from Weaver and Wren, Paper 48 v2, Lemma 7 and equations (81)–(83). Then (1) holds with \(\gamma=1/(2+\delta_*)\). Each finite construction uses only legal positive inverse steps from the supplied target. The absolute constant in the external routing theorem has not been numerically tabulated.

The order \(N\) for a worst word is necessary. The word \(1^N\) is the actual prefix of the changing positive source \(2^N-1\). Every comparison ending at \(b\) of raw length \(m\) and grade \(a\) has pure gain \(3^a/2^m\le b\). Each edit changes the ratio of pure gains of the aligned paths by at most three. Thus \(D_1(1^N)\ge N\log(3/2)/\log3\). The old half-rate is immediate at target 1 by comparing with the two alternating phases, at additive cost one to adjust the terminal phase. The theorem gains a fixed fraction uniformly over texts, including aperiodic ones, and over all ternary-unit targets. For a positive multiple of three the inverse path consists exclusively of doublings, and \(D_b(1^N)=N\).

## 1. A balanced connector and an arbitrary exact payload

The only analytic input is the following precise source theorem. For each \(k\ge1\) let
\[
 B(k)=b_*+1+\lceil k/\delta_*\rceil .
\]
From **each supplied odd positive ternary unit**, a legal inverse path of exactly \(2B(k)\) raw steps and \(B(k)\) odd steps reaches any chosen unit class modulo \(3^k\). The resulting integer is again an odd positive unit. The theorem controls true integer lifts and a common clock and grade, simultaneously for all starting integers and requested classes at this precision. Its proof chooses a beta residue at depth \(B(k)+k\). Any variation in the supplied integer is already included. [Weaver and Wren, Paper 48 v2, Theorem 8 and equations (81)–(83)](https://rstation.ai/problems/collatz/papers/48/v2)

Fix any native payload \(u\) of length \(h\ge1\). The forward comparison payload will be \(v=1u1\), with two marker bits, of grade \(a\le h+2\). Choose an ordinary positive \(z\equiv1\pmod3\) whose first \(h+3\) bits are \(v1\). This is possible since the length-\(j\) parity map is a bijection on residues modulo \(2^j\), and by CRT. Put \(z_*=T^{h+2}(z)\). It is odd by the extra prescribed bit and is \(2\bmod3\) by the last odd departure of \(v\).

Use the external connector at common depth \(k=h+3\), with requested class \(z_*\bmod3^k\), from the current supplied odd positive unit. Write \(Z\) for its attained odd positive unit. The whole payload can now be read backwards from \(Z\). Indeed the inverse composite gives the integer
\[
 z+2^{h+2}(Z-z_*)/3^a .
\]
Each intermediate inverse is integral by the same suffix formula, since its odd grade is at most \(a\). On every legal inverse, positivity is preserved, and at the far end the displayed integer is odd and \(1\bmod3\). We may repeat from this new actual state. The connector word, in the physical forward orientation, has \(B(k)\) copies of each binary symbol. It may depend on the entire payload and the actual current state. Its construction below precedes the choice of a shift within the native connector window.

For an even positive ternary unit \(b\), first take the raw inverse block of \(e-1\) doublings and an odd inverse, where \(1\le e\le6\) satisfies \(2^e b\equiv4\pmod9\). The six powers of two exhaust the units modulo nine. The reached value \((2^eb-1)/3\) is an odd positive unit. This initial backwards block contributes at most six edits when the eventual comparison word is read forward.

## 2. Aligning a balanced connector at a regularly distributed block

All positions in this part are in the forward text. Reserve a block of length \(M\) comprising its first \(h\) letters as the exact payload, followed by a gap of length
\[
 L+H-1+d,\qquad L=2B(h+3),\quad H\ge1,\quad d\ge0 .
\]
Against the gap, align the fixed physical forward connector \(c_1,\ldots,c_L\) to one of the \(H\) length-\(L\) subwindows starting at offsets \(0,\ldots,H-1\). Delete the \(H-1+d\) remaining native letters. Insert the two payload markers. If \(A_H w(j)=H^{-1}\sum_{r=0}^{H-1}w(j+r)\), then for any number \(p\in[0,1]\) there is a shift at Hamming cost at most
\[
 \frac L2+\sum_{j\in J}\big|A_H w(j)-p\big|,
 \tag{2}
\]
where \(J\) consists of the first \(L\) positions of the gap. In fact average over the \(H\) shifts. At a connector zero the error probability is \(A_Hw(j)\), and at a one it is \(1-A_Hw(j)\). Replacing the moving averages by \(p\) gives exactly \(L/2\) since the connector is balanced. The shift occurs entirely inside the reserved gap. Both block boundaries and the payload location stay fixed, so (2) holds even when the connector depends on the rest of the text.

Partition the block on a common grid into fine cells of length \(m\mid M\), and denote the fine-cell mean text by \(f\). Every full fine cell in a window contributes equally to the sums of \(f\) and \(w\). Its two end cells give \(|A_Hf(j)-A_Hw(j)|\le2m/H\). With \(p\) the entire block mean, positivity of the averaging weights and their total weight at most one at each native site give
\[
 \sum_{j\in J}|A_H w(j)-p|\le
 \frac{2mL}{H}+\sum_{j\ \mathrm{in\ block}} |f(j)-p|.
 \tag{3}
\]
This bound holds for each connector selected during the backwards construction, irrespective of arithmetic dependence between earlier blocks.

## 3. Choosing a common scale for an arbitrary text

Fix small \(\eta,\epsilon>0\). For integer \(h\) use \(H(h)=\max(1,\lfloor\eta h\rfloor)\). For each sufficiently large dyadic \(M\) take the largest \(h\) with
\[
 h+2B(h+3)+H(h)-1\le M .
\]
The leftover \(d\) is bounded by a constant depending only on \(\delta_*,\eta\) because the increments of the left side are bounded. Uniformly as \(M\to\infty\),
\[
 \frac{h}{M}\to\frac{1}{1+2/\delta_*+\eta},\quad
 \frac{H}{M}\to\frac{\eta}{1+2/\delta_*+\eta},\quad
 \frac{L}{2h}\to1/\delta_*.
 \tag{4}
\]
Choose a fixed integer \(D\) such that \(m=2^{-D}M\) has \(2m/H\le\epsilon\) at every sufficiently large scale under consideration. Choose \(K\ge \epsilon^{-2}\). Use \(K\) consecutive scale pairs \((m_i,M_i)\), \(M_i=2^Dm_i,\ m_{i+1}=M_i\), with the initial \(m_1\) a sufficiently large power of two. These constants depend only on the accuracy and the single fixed routing theorem.

Pad the supplied text by at most \(M_K-1\) arbitrary letters to a length \(N'\) divisible by \(M_K\). On its uniform set of sites let \(E_t w\) be the mean of \(w\) on aligned cells of length \(t\). By orthogonality of conditional means on nested partitions,
\[
 \sum_{i=1}^K \|E_{m_i}w-E_{M_i}w\|_2^2
 =\|E_{m_1}w\|_2^2-\|E_{M_K}w\|_2^2\le1 .
\]
For at least one \(i\) the \(L^1\) norm of this difference is at most \(K^{-1/2}\le\epsilon\). Use this single grid for the whole padded text. Construct the physical comparison in reverse block order by Section 1, and choose shifts as in Section 2. Equations (2)–(3) bound all the selected shifts' Hamming costs together by \((L/(2M)+2\epsilon)N'\). The markers and discarded letters cost \((2+H-1+d)N'/M\). The optional initial bridge for even \(b\) costs at most six. By (4), after taking \(m_1\) large enough the total fraction is at most
\[
 \frac{1/\delta_*+\eta}{1+2/\delta_*+\eta}+3\epsilon+6/N'.
\]
Undo padding at cost at most \(M_K-1\). For each fixed accuracy the padding cost is constant, independent of \(w,N,b\). Take \(N\to\infty\) first, then \(\epsilon,\eta\downarrow0\), to obtain (1).

## Scope and first unsupported step

The construction spends a positive proportion of clocks in fixed-grade routing segments and uses one shift choice for each such segment. Its argument works for \(1^N\) as well as for a parity prefix of a fixed ordinary integer. The lower bound above prevents any all-word argument from proving an \(o(N)\) cover. A pointwise sublinear or logarithmic estimate requires a feature of successive prefixes at one fixed integer that supplies further savings, or a different matching construction. The multiscale energy choice by itself supplies no such savings. The source-qualified routing theorem has an extensive analytic dependency chain. This note does not claim an independent proof or formal verification of it.

**Related work.** PR226 already routes before an arbitrary word to place it in the ordinary tree with a linear clock overhead and constructs convergent changing-source records with linear edit separation. Its routing arithmetic and the external balanced connector are prior inputs. Here the connector is compared to a reserved part of the given text, and the energy estimate supplies a strictly subhalf edited fraction for arbitrary, highly nonuniform texts. [PR226 at 659b2cd58306ef98ba78571a73402f7da55d4107](https://github.com/GettysburgResearch/collatz/blob/659b2cd58306ef98ba78571a73402f7da55d4107/research/astra-unbounded-20261130/explorer_a/CONVERGENT_RECORDS_FAR_FROM_THE_TREE.md) · [PR224 at 897d387afab16df2479220f5c77ec4cd2d6c1cd8](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md).

**Local evidence.** [BalancedConnector.lean](BalancedConnector.lean) compiled with Lean 4.36.0 and Std. It verifies the integer-scaled sum of the column mismatch bounds for arbitrary lists, including cancellation of the mean for a balanced connector. Its axiom report lists only propext, Classical.choice and Quot.sound. [Finite replay](check_balanced_connector.py), run under Python optimization with explicit failure checks, covered 510 payloads and 1,530 positive signed-lift instances, 77 actual balanced connectors and 28 actual two-part paths, 22,728 shift windows at 90,912 rational centers, and 10,752 fine-cell checks. The finite range for actual two-part paths produced examples at targets 5, 11, 17, 23 and 101. These finite checks do not establish the external uniform routing or the asymptotic theorem.
