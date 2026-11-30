# Sparse substitutions in one common zero suffix route a prescribed word to every unit terminal

Let \(L_b\) be the ordinary positive-integer parity words ending at \(b\), with all depths allowed. The grade \(a\) of a word is its number of odd letters. For a binary word \(w\), define its terminal residue \(r\bmod 3^a\) by the affine identity
\[
         2^{|w|}z=3^a y+B_w,\qquad
         r\equiv 2^{-|w|}B_w\pmod{3^a}.                               \tag{1}
\]
The positive endpoints at which the reverse of \(w\) is legal are precisely those congruent to \(r\). Full divisibility suffices by peeling the reverse steps successively. A legal odd inverse at a positive integer is positive, and even inverses double.

**One substitution.** For \(S=2\cdot3^a\), the one word \(w0^S\) is within one substitution of \(L_b\) for **every** positive \(b\) prime to 3, with exactly the same comparison length. Indeed choose \(0\le m<S\) with
\[
                 2^m\equiv 2^S b-3r\pmod {3^{a+1}}.
\]
The right side is a unit, and 2 generates the multiplicative units modulo \(3^{a+1}\). For example, the order follows from \(v_3(4^t-1)=1+v_3(t)\). At terminal \(b\) the inverse of the suffix \(0^m10^{S-m-1}\) starts at \((2^S b-2^m)/3\), a positive integer congruent to \(r\) modulo \(3^a\). The prescribed original \(w\) can now be prepended exactly. The same argument works at **every** \(S\ge2\cdot3^a\), using the first full period of possible \(m\).

**Logarithmically many substitutions.** For all sufficiently large \(a\), put \(k=\lceil\ln(a+2)\rceil\). There exists an integer
\[
             S_0\le \exp\!\left(Ca/(\ln a)^{1/3}\right)                \tag{2}
\]
with this property: at every length \(S\ge S_0\), the word \(w0^S\) is within \(k\) substitutions of \(L_b\) for every grade-\(a\) word \(w\) and every positive unit terminal \(b\). The comparison has the same length, and all changed letters lie in the suffix. More generally, for any growing integer budget \(k=k(a)\le a^{2/3}\), the same argument yields \(\ln S_0\ll a/k^{1/3}\). Thus any fixed small positive exponent of \(3^a\) suffices as the available number of zero slots with a sufficiently large **constant** substitution budget depending on that exponent. The proof below covers fixed sufficiently large \(k\) as well.

## The simultaneous congruence

Write \(Q=a+k\). If the \(k\) ones of the suffix are at increasingly ordered zero-based positions \(p_1,\ldots,p_k\), its affine numerator is
\[
                    V=\sum_{i=1}^k3^{k-i}2^{p_i}.
\]
It suffices to solve
\[
                 V\equiv 2^S b-3^k r\pmod{3^Q}.                        \tag{3}
\]
The target is a unit. Equation (3) first gives a legal reverse suffix at \(b\), then gives exactly the residue (1) of the ordinary intermediate value. Since the entries used in the suffix are legal inverse steps from a positive integer, positivity requires no extra choice.

Choose \(D=\lceil C_1 Q/k^{1/3}\rceil\), \(L=2\cdot3^D\), and \(S_0=kL\), with a sufficiently large absolute \(C_1\). For growing \(k\le a^{2/3}\), eventually \(D>2k\). Draw \(p_i\) independently and uniformly in disjoint ordered intervals of consecutive positions, each of length \(L\), inside \([0,S)\). These intervals can be fixed before \(w,b\) are given. We show that (3) has positive probability for every unit right side.

For a frequency on \(\mathbb Z/3^Q\mathbb Z\), call \(n\) its conductor exponent when its reduced denominator is \(3^n\). For \(2\le n\le D+1\), the factor with \(i=k\) vanishes: \(2^{p_k}\) goes through whole periods of all units, whose sum against a primitive additive character is zero. At \(n=1\) the product coefficient is \(-1/2\), since only the last term survives modulo 3 and its two residues are equiprobable. Including the constant coefficient, the contribution to \(3^Q\Pr(V=u)\) of these low frequencies is exactly \(3/2\) for each unit \(u\).

Take \(n>D+1\). The conductor exponent in factor \(i\) is \(n_i=n-k+i\), which exceeds \(D/2\). If any \(n_i\le D+1\), that factor again vanishes by a full-period unit sum. Otherwise every \(n_i>D+1\), so \(L<3^{n_i}\). Apply Kerr, Mérai and Shparlinski, Corollary 2.12, with fixed prime 3, base 2, conductor \(3^{n_i}\), \(A=1\), primitive amplitude, and the actual interval for \(p_i\). In this specialization it bounds each normalized sum by
\[
  C_2\left[L^{-c(\ln L/\ln 3^{n_i})^2}\ln L+L^{-c}\right]
     \le C_3(1+D)\exp(-c_1D^3/Q^2),                                   \tag{4}
\]
when \(D<Q\), after changing absolute constants. The source's fixed factor \(3^{8G}\) has \(G=v_3(2^{\operatorname{ord}_3 2}-1)=1\). When \(D\ge Q\) there are no high frequencies and the conclusion already follows from the complete sums. [Kerr–Mérai–Shparlinski, *On digits of Mersenne numbers*, Rev. Mat. Iberoam. 38 (2022), Corollary 2.12](https://doi.org/10.4171/RMI/1316)

In (4), \(D^3/Q^2\ge C_1^3 Q/k\), and \(\ln(1+D)=o(Q/k)\) in the stated range. With \(C_1\) chosen once, each high-frequency factor is at most \(3^{-2Q/k}\) for sufficiently large \(a\). Independence bounds the product by \(3^{-2Q}\). Even summing over all high frequencies gives error below 1 in the normalized count. The main contribution \(3/2\) proves positivity, and the integer choices form a finite search. The proof also yields \(3^Q\Pr(V=u)=3/2+O(3^{-Q})\), simultaneously on the entire unit group.

## Which parts can be realized inside an actual fixed-source word?

Deleting the artificial padding is the main unsolved step. A finite sufficient test does apply when the slots are already present: if a native word has a prefix \(w\) and a suffix occupying \(S\ge S_0\) slots with \(t\) odd letters, route its suffix as above, at total cost at most \(t+k\). A position-sensitive version allows the last \(k\) odd letters to move independently inside disjoint ordered zero-neighborhoods of length \(L\), each containing just that one odd. Leaving all other letters fixed preserves the length and grade, and the same Fourier proof applies when these are the last \(k\) odds and the prefix has grade \(a\); any earlier or intervening fixed zeros cause no difficulty. The cost of moving those ones is at most \(2k\).

For a fixed positive native source, a global terminal stretch of this size with only \(O(k)\) odd letters cannot persist at large dates under (2)'s construction. In fact every positive shortcut path of length \(N\) and grade \(q\) from \(x\) has \(N\le2q+\log_2 x\), by the upper step gain 2 at an odd and the exact even gain \(1/2\). The constructed total length exceeds that native budget when \(q=a+O(\log a)\) and \(a\to\infty\). The supplied comparison roots are genuine positive integers selected for the requested words; the original positive source that supplied \(w\) can change when the suffix is attached. One needs a mechanism that works at the actual positions and native heights to derive the proposed fixed-source edit cover.

A related exact formula is useful when looking for such positions in a mixed word. Let \(q_j\) count its native odds before slot \(j\), and write \(x_j=T^j x\). Inserting one new odd at slot \(j\) changes the full affine numerator to
\[
            B_{\mathrm{new}}=2B_w-3^a x+
                           2^j3^{a-q_j}(x_j+1).                       \tag{5}
\]
This follows by splitting \(w\) at the slot: the old prefix numerator gains a factor three, the old suffix a factor two, and the new odd contributes \(2^j3^{a-q_j}\). The normalized quantity \(2^j(x_j+1)/3^{q_j}\) in (5) stays constant across an odd letter and increases by \(2^j/3^{q_j}\) across an even. Consecutive zeros therefore recover the geometric sums in (3). For a general native path the positions supply the actual normalized trajectory in (5), and no estimate of sufficient arithmetic spread at the needed moving target has followed.

The [exact finite replay](check_sparse_suffix_routing.py) checks 7,140 one-substitution ordinary paths and 2,737 mixed-word identities (5). It also computes the first universally sufficient raw suffix length for each fixed small prefix precision and exact suffix grade by the residue recurrence \(V\mapsto3V+2^p\) when a new last one is chosen. For example, at prefix grade six the exact minima for suffix grades one through four are respectively \(1458,199,90,57\); at grade five they are \(486,135,62,42\). These are exhaustive modular counts and do not estimate any asymptotic constant. [Finite receipt](../../../reports/edit-cover-20261130/explorer_a/check-sparse-suffix-routing.json)
