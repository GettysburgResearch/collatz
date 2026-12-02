# Explicit smaller ordinary representatives on three Mersenne exponent towers

Let \(T(n)=n/2\) for even \(n\) and \(T(n)=(3n+1)/2\) for odd \(n\). Write \(x_k=2^k-1\). For every sufficiently large member of each tower below, there is a positive odd \(w<x_k\) whose ordinary trajectory meets that of \(x_k\). Every tower contains exponents with arbitrarily long delays against *all* strictly smaller counted siblings of *all* dyadic lifts. The representative here uses an asynchronous ordinary meeting and is explicit at each exponent.

| Exponent \(k\) | Range | Positive representative \(w\) | Exponent of contraction \(d\) |
|---|---|---|---|
| \(3^j\) | \(j\ge23\) | \(-7+(8/9)^d(4x_k+8)\) | \(\lfloor(j+1)/2\rfloor\) |
| \(2+3^j\) | \(j\ge1\) | \(-5+(8/9)^d(x_k+5)\) | \(\lfloor(j+1)/2\rfloor\) |
| \(4+7\cdot3^j\) | \(j\ge6\) | \(-17+(2048/2187)^d(x_k+17)\) | \(\lfloor(j+1)/7\rfloor\) |

In particular the first row verifies a descent on the prescribed sequence \(2^{3^j}-1\) at *every* \(j\ge23\). The third excludes actual least-disagreement candidates of PR205 for \(j\ge6\), as proved below. The contraction in each row is \(w/x_k=O(k^{-\eta})\), where \(\eta=\log_3(9/8)/2\) for the first two and \(\eta=\log_3(2187/2048)/7\) for the third.

## Ordinary edges from negative integer cycles

For a positive odd target \(y\), the legal inverse with gap \(e\ge1\) is \(I_e(y)=(2^e y-1)/3\) when this is integral. Its odd positive output takes exactly \(e\) shortcut steps back to \(y\). The following finite words, read in inverse order from the target, return their signed centers to themselves.

| Center \(b\) | Inverse gaps | Full affine inverse map |
|---|---|---|
| \(-7\) | \(1,2\) | \(-7+(8/9)(y+7)\) |
| \(-5\) | \(2,1\) | \(-5+(8/9)(y+5)\) |
| \(-17\) | \(4,1,1,2,1,1,1\) | \(-17+(2048/2187)(y+17)\) |

For a block of \(p\) odd gaps and total \(E\), \(3^{pd}\mid y-b\) makes all \(d\) repetitions integral. At each prefix the difference from the corresponding signed integer is \(2^{S_i}(y-b)/3^i\). Each legal inverse from a positive odd integer is positive and odd. Its final value is \(b+(2^E/3^p)^d(y-b)\), and \(Ed\) actual forward clocks bring it back to \(y\).

For any positive odd \(k\), the point \(v=4x_k+1\) is odd and \(T^3v=T x_k\), because \(3v+1=4(3x_k+1)\). At the center \(-7\) take \(y=v\), so \(y+7=4(2^k+1)\). At centers \(-5,-17\) take \(y=x_k\), with \(y+5=4(2^{k-2}+1)\) and \(y+17=16(2^{k-4}+1)\), respectively, when the displayed exponent is positive. For positive odd \(a\), \(v_3(2^a+1)=1+v_3(a)\) by the lifting-the-exponent identity. Thus the formulas in the three rows hold more generally for every odd \(k>r\), with \(j=v_3(k-r)\) and \(r=0,2,4\), respectively. The same size thresholds apply. In the first row \(4(8/9)^{12}<1\) and \(8(8/9)^{12}<7\), which imply \(w<x_k\). In the other two rows the contracted positive shift from a negative center immediately gives \(w<x_k\).

## An exclusion for the actual least bad multiple

Suppose a counterexample exists and take PR205's least odd tripling disagreement \(q\). Its triple \(M=3q\) lies outside the basin of one. Every positive bad integer \(z\) satisfies \(2z+1\ge M\) by the earlier global-floor theorem. Fix an odd \(k>4\) with \(3^6\mid k-4\) and suppose \(M=2^{k+1}-1\). The even-exponent crest identity gives \(M\sim x_k\), where \(\sim\) means ordinary forward intersection. Indeed the crests are \(3^{k+1}-1,3^k-1\); since \(3^k\equiv3\pmod4\), both hit \((3^{k+1}-1)/4\) two shortcut clocks later. Thus \(x_k=(M-1)/2\) would attain the global bad-integer minimum. The third row already gives \(0<w<x_k\) for \(d\ge1\), contrary to that minimum. In particular **every** \(3q=2^{5+7\cdot3^j}-1\), \(j\ge6\), is excluded as the selected least bad multiple. The congruences \(k+1\equiv2\pmod6\) and \(q\equiv1\pmod{12}\) on these sources are compatible with PR205's earlier double-even first-exit classification. The alternative argument requiring \(w<q\) also applies when \(3^{48}\mid k-4\), since then \(d\ge7\) and \(3\cdot2048^7<2\cdot2187^7\). The global floor yields the stronger threshold. [PR205's minimum and first-run alternatives](https://github.com/GettysburgResearch/collatz/blob/32d722c5/research/astra-fixed-target-closure-20261124/ordinary/README.md) · [Global floor and proof](https://github.com/GettysburgResearch/collatz/blob/ec633e97/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md)

## All three towers meet the prescribed deep binary obstruction

Fix \(H\ge5\). The powers of three modulo \(2^H\) generate all lifts of \(1,3\pmod8\) and have order \(2^{H-2}\), since \(v_2(3^{2^n}-1)=n+2\) for \(n\ge1\). Let \(K_H\) be the unique exponent class modulo \(2^{H-2}\) with \(3^{K_H}\equiv-5\pmod{2^H}\). Reduction modulo 32 gives \(K_H\equiv3\pmod8\). For \(k=r+c3^j\) in any row of the table, \((K_H-r)c^{-1}\pmod8\) equals \(3,1,1\), respectively. It therefore belongs to the powers of three modulo \(2^{H-2}\). The discrete logarithm gives one full progression of \(j\) with \(3^k\equiv-5\pmod{2^H}\). On its arbitrarily large members, the [signed comparison theorem](DELAYED_MERSENNE_WITNESSES.md) excludes every strictly smaller counted sibling through native date \(k+H-1\). The table gives the positive ordinary descent on these very same members. As \(H\) varies, one can choose \(j\) of order \(2^H\), so the guaranteed delay past the crest is at least \(\log_2\log_3 k-O(1)\) along a sequence in each tower.

Signed inverse laps at the \(-17\) cycle, including the same \(2048/2187\) multiplier, already appear in [PR197's two-arm construction](https://github.com/GettysburgResearch/collatz/blob/f74d2144275c3e1f9148b0b2997fecc7931ae7f5/research/ayh-resource-reset-20261124/unbounded-queries/README.md). Earlier work also gives growing height gains for selected Mersenne exponents and their adjacent odd indices through a different ternary progression. [Earlier selected Mersenne descent](https://github.com/GettysburgResearch/collatz/blob/26f070c38ad9edd21ed7dac6efaab6554550c2a3/research/astra-minimum-source-20261124/descent/README.md) The conclusions here use the ordinary lifts at the three simple exponent centers, their power-of-three subsequences, the explicit PR205 exclusion at \(k=4\) modulo \(3^6\), and their intersection with every prescribed binary delay. These witnesses rule out minimality where specified. Convergence of all three towers and descent at the remaining exponents are open. [Exact integer replay](check_signed_cycle_descent.py)
