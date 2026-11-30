# Actual counted mergers at the dyadic powers of every fixed odd base

**Written theorem, conditional only on the cited proved synchronization bounds.** Let \(n>1\) be any ordinary positive odd integer, and set \(N_j=n^{2^j}\), \(h_j=v_2(N_j-1)\) for \(j\ge1\). On every interval of \(K\) consecutive indices, all but \(O(K/\sqrt{\log(2+K)})\) indices have an actual common state of \(N_j,3N_j,N_j+1\) at an equal raw shortcut date at most \(h_j+\lfloor\log_2 K\rfloor+O(1)\). Their actual odd-departure counts plus the respective offsets \(0,1,0\) also agree. All constants here are absolute, uniformly in the base and initial index.

This is a deterministic progression in the *exponent index* for each fixed ordinary base, even though all the \(N_j\) approach the same binary integer 1. In particular their unscaled initial binary residues do not sample Haar. The proof uses the older rotation mechanism after a varying number of native steps. [PR222, exponent-sampled tripling](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/EXPONENT_SAMPLED_TRIPLING.md) · [Weaver 21/v2, §7, counted affine absorption and sampled towers](https://rstation.ai/problems/collatz/papers/21/v2).

**Finite and growing families.** For an integer \(B\ge1\) use all arms
\[
      3^g(N_j-1)+b,\qquad 0\le g\le B,\quad
      b>0\text{ hits }1\text{ within }B\text{ shortcut dates}.             \tag{1}
\]
Give each arm initial effective odd count \(g\). The number of indices in any such interval where the whole family has not counted-merged by the indicated date is
\[
       O\!\left(\frac{K(B+1)}{\sqrt{\log(2+K)}}+B+\log(2+K)\right).     \tag{2}
\]
Thus every fixed family \(3^{g_i}N_j+d_i\) is covered if its positive pilots \(3^{g_i}+d_i\) really reach 1. One can let \(B=o(\sqrt{\log K})\). The three displayed introductory arms use pilots 1,3,2, each of which has a direct finite arrival.

Write \(Q_t(x)\) for the number of odd departures before date \(t\). Squaring an integer congruent to 1 modulo eight gives exactly one new factor of two in its difference from 1. Hence
\[
 h_j=j+v_2(n^2-1)-1,\qquad
 u_j=(N_j-1)/2^{h_j},\qquad
 u_{j+1}=u_j(1+2^{h_j-1}u_j).                                         \tag{3}
\]
Each \(u_j\) is positive and odd; its residue modulo \(2^\ell\) stays fixed from the first \(h_j\ge\ell+1\) onwards. Power growth in the real absolute value does not affect this exact calculation.

At date \(h=h_j\), the native low prefix of (1) is the one from \(b\), hence the state equals
\[
                  T^h b+3^{g+Q_h(b)}u_j.                              \tag{4}
\]
After \(h\ge B\), \(T^h b\) is 1 or 2. On either fixed parity of \(h\), the quantity \(Q_h(b)-\lfloor h/2\rfloor\) is constant, bounded in magnitude by \(B+1\). Write \(a\) for the minimum of \(g+Q_h(b)-\lfloor h/2\rfloor\) over the family on this parity. With \(X_j=3^{\lfloor h/2\rfloor+a}u_j\), the exact endpoints are
\[
                     v_i+3^{s_i} X_j,\qquad v_i\in\{1,2\},
                     \quad 0\le s_i\le3B+2.                           \tag{5}
\]
The minimum exponent defining \(X_j\) is nonnegative by its definition. These grades are precisely the previous effective counts after subtracting a common integer. After duplicate removal there are \(O(B+1)\) pairs. For Haar \(X\) the failure of this family to counted-merge in \(\ell\) dates has probability \(O((1+B)/\sqrt{1+\ell})\). The bad set is a union of classes modulo \(2^\ell\): on a given class all words are fixed and equal effective counts make the two final affine slopes identical. Equality at one lift then gives equality on the whole class. [PR222, mixed affine families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) · [reconstruction, (2)](SHARP_SIMULTANEOUS_COUNTED_FUSION.md).

Take \(\ell=\max(3,\lfloor\log_2 K\rfloor)\). Discard at most \(B+\ell+1\) initial indices with \(h_j<\max(B,\ell+1)\). On each parity subsequence (3) gives \(X_{j+2}\equiv3X_j\pmod {2^\ell}\). The period of 3 is \(2^{\ell-2}\) for \(\ell\ge3\), by \(v_2(3^{2^k}-1)=k+2\) for \(k\ge1\). Each residue is therefore visited at most \(1+K/2^{\ell-2}=O(1)\) times on a subsequence. At most \(O(2^\ell(B+1)/\sqrt\ell)\) residues are bad according to (5), giving (2), including both parities. The calculation uses a deterministic exact period, with no ordinary-random sampling hypothesis.

**Pairwise coprime predecessors on a fixed tower.** The actual integers
\[
                H_j=(N_j+1)/2=u_{j+1}/u_j
\]
are odd and pairwise coprime. For \(i<j\), \(N_j\equiv1\pmod{H_i}\), since \(N_i\equiv-1\pmod{H_i}\) and the later power is even. Hence \(H_j\equiv1\pmod{H_i}\). On the density-one set of exponents above, \(N_j,3N_j,H_j\) lie in the same positive ordinary component; the last source is the first iterate of \(N_j+1\). There is no assertion about whether the \(H_j\) are prime.

For example, for any trajectory-invariant label \(f\), if a fixed base \(n\) has \(f(n)\ne f(3n)\), then the number of exponents in any length-\(K\) interval where **both** base labels recur along \((N_j,3N_j)\) is \(O(K/\sqrt{\log(2+K)})\). A positive-upper-Banach-density simultaneous recurrence on this pair at every odd base would thus imply tripling invariance and, for the reach-1 label, full convergence by the directed cut theorem. Recurrence along \((N_j,(3n)^{2^j})\) concerns a different second source. The power synchronization above gives no comparison at \(3^{2^j}N_j\) and no reverse inference from \(N_j\) to the fixed input \(n\). [Lean Assurance Lab 225/v1, prescribed-class branch comparison](https://rstation.ai/problems/collatz/papers/225/v1).
