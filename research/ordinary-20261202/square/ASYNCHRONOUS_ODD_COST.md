# A worst-case odd-departure cost for a root to meet its own square

For **every odd positive integer** \(n\), consider any two raw dates \(s,t\ge0\) at which \(T^s(n)=T^t(n^2)\). Let \(h=Q_s(n)\), \(g=Q_t(n^2)\) be the respective counts of odd departures, and \(G=\max(h,g)\). There is an absolute effective \(C\) such that
\[
                   \log_2 n+\max(s,t)\le C(1+G)^3.                 \tag{1}
\]
If \(h\le K\) for a fixed integer \(K\), then
\[
                       \log_2 n\le C_K(1+g)^2.                      \tag{2}
\]
The common state may be arbitrarily high, the raw clocks may be different, and neither orbit is assumed to reach one. In particular bounded odd-departure families, even with arbitrarily long halving runs, cannot supply infinitely many exact diagonal mergers of ordinary odd roots with their squares. This constrains a search for constructive fixed-cell witnesses by common-state fusion. A common minimum attained by two paths is a special case, although a large common state is the case requiring the new argument.

## Common raw prefix and the longer square clock

Use [PR226's positive binary-carry bound for the product and its factors](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_c/POLYNOMIAL_ODD_COUNT_IN_A_PRODUCT_AND_ITS_FACTORS.md) with both factors \(n\) at common date \(u=\min(s,t)\). For \(u>0\) the three odd counts are the two root counts \(a,a\le h\) and square count \(c\le g\). Its equations (1) and (3), respectively, imply
\[
 u\le C(1+G)^3,\qquad u\le C_K(1+g)\quad\hbox{when }h\le K.       \tag{3}
\]
These bounds are immediate for \(u=0\). The previous theorem alone leaves the longer individual raw horizon free.

Write \(M=(3/2)^G\). Each affine word with at most \(G\) odd steps has nonnegative intercept at most \(M-1\): an odd step updates the intercept to \((3E+1)/2\), and each intervening halving can only decrease it. The common positive state \(y\) satisfies \(2^{-t}n^2\le y\le M(n+1)\), the upper bound following by retaining only odd steps in the real upper recursion on the root arm. Thus
\[
                           \log_2 n\le t+1+G\log_2(3/2).             \tag{4}
\]
If \(t\le s\), equations (3)–(4) already give both bounds on the input. Suppose henceforth \(t>s\). Here \(s=u\) is bounded by (3). When \(n\le 2^{s+1}M\), the same input bounds follow. It remains to treat \(n>2^{s+1}M\).

Put \(\Delta=t-s>0\), and write
\[
 y=3^h n/2^s+E=3^g n^2/2^t+F,\qquad 0\le E,F<M .
\]
Then \(2^\Delta/n=3^g/(3^h+(2^s/n)(E-F))\le 2\cdot3^{g-h}\). The signed odd integer \(d=2^\Delta 3^h-3^g n\) therefore satisfies
\[
 |d|=(2^\Delta/n)\,2^s|F-E|\le 2^{s+1}3^{g-h}M,\qquad
                        3^g n\equiv-d\pmod {2^\Delta}.              \tag{5}
\]
In particular the positive rational \(v=d^2/3^{2g}\) has the same \(\Delta\) low binary digits as \(n^2\) and obeys \(v\le 2^{2s+2}M^2\). The positive sign of this rational shadow is essential: a negative rational with small numerator and denominator can eventually reach zero.

The first \(\Delta\) parities of the rational and integer agree by the shortcut parity coding on \(\mathbb Z_2\). The positive rational has denominator dividing \(3^{2g}\) at every date: halving an even numerator keeps this property, and at an odd numerator the factor of two in the unreduced numerator cancels. Its ordinary real value stays at least \(3^{-2g}\). Multiplying the real one-step identities gives
\[
 2^\Delta T^\Delta(v)
   =v\prod_{\substack{j<\Delta\\T^j(v)\text{ odd}}}
                (3+1/T^j(v))\le v(3+3^{2g})^{g},
\]
because the square arm has only \(g\) odd departures through its longer clock \(t\). Consequently
\[
 \Delta \le \log_2 v+2g\log_2 3+g\log_2(3+3^{2g})
          \le 2s+C(1+G)^2 .
\]
Thus \(t\le3s+C(1+G)^2\). With (3)–(4) this proves the stated bounds on \(\log_2 n\), including (2) since \(G\le K+g\) there. Finally every positive integer path obeys \(j\le\log_2 x+2Q_j(x)\), by \(T^j(x)\ge1\) and the same multiplicative identity with each odd factor \(\le4\). Applying this to \(x=n,n^2\) gives the clock bound in (1).

The earlier [probabilistic physical disjointness](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS.md) excludes early meetings on most parameters above a moving small-height barrier. Equation (1) instead applies to each actual meeting, including exceptional individual inputs and arbitrarily large candidate common states. It gives no upper bound on the time of a meeting or on the probability of a fixed minimum pair.
