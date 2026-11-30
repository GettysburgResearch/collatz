# An ordinary inverse-log-power population in every preceding unit-square gap

**Source-qualified written theorem.** For every sufficiently large positive integer \(m\) prime to three, at least
\[
                      c\,m/(\log m)^C                                             \tag{1}
\]
distinct **odd positive integers coprime to three** in the interval \(((m-1)^2,m^2)\) are each in the same ordinary Collatz component as the square of some genuine ancestor of \(m\). All the counted integers stay at least \(c_1m\) from either end of the gap. The constants are absolute. For each such \(m\) one can use common clocks \(s,\ell\) and common odd grades \(e,g\) throughout, with \(\ell=(1+o(1))\log m\). Explicitly, for each counted \(W\) there is an odd positive \(u\) such that
\[
 T^su=m,\quad Q_s(u)=e,\qquad
 T^\ell W=T^{2s+\ell}(u^2),\quad Q_\ell(W)=g,\quad Q_{2s+\ell}(u^2)=2e+g.       \tag{2}
\]
Here \(T(x)=x/2\) for even \(x\), \(T(x)=(3x+1)/2\) for odd \(x\), and \(Q_t\) counts odd departures through the first \(t\) steps. The inverse-log-power lower bound is in the full ordinary square gap. [The signed-pilot alignment](../explorer_b/SIGNED_PILOT_INVERSE_ROWS.md) instead gives a prescribed sign and an earlier exact odd-grade match, with an explicit dyadic divisibility class in [its distinct-point consequence](GENUINE_INCIDENCES_IN_EVERY_SQUARE_GAP.md).

## Root rows and one additional portion of the square trajectory

Fix the absolute bounded-carry constant \(F\ge1\) for the [PR215 central physical inverse row, (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md). As in the earlier gap argument, fix \(d_0\) with \(2^{-d_0}(1+3F)\le1/2\) and choose \(d_0\le d\le d_0+5\) so that \(2^dm\equiv4,7\bmod9\). The odd unit \(m'=(2^dm-1)/3\) reaches \(m\) in \(d\) steps with exactly one odd departure, whether \(m\) is even or odd. The first step gives \(2^{d-1}m\) and the remaining \(d-1\) steps halve this to \(m\). This extends the odd-root formulation of checkpoint 15 to all positive ternary units. A root divisible by three has only power-of-two multiples as ancestors, since every odd departure is a ternary unit. Set
\[
 q=\lceil40\log m'\rceil,\qquad r=(3/4)^q,\qquad
 s=2q+d,\quad e=q+1,\quad \lambda=3\cdot2^{-d}r,\quad K=\sqrt{q\log q}.
\]
The central row gives \(\gg r^{-1}/\sqrt q\) odd unit \(u\) in \(I=[(m'-F)/r,m'/r]\) with \(T^{2q}u=m'\), \(Q_{2q}(u)=q\), and \(E'=m'-ru\in[0,F]\). In particular \(T^su=m\), and the exact physical carry \(E\) is
\[
        m-E=\lambda u,\qquad E=2^{-d}(1+3E'),\qquad c_2\le E\le1/2               \tag{3}
\]
for \(c_2=2^{-d_0-5}\).

We use that, outside fraction \(O(q^{-3})\) of the full odd interval \(I\), the square has
\[
       |Q_j(u^2)-j/2|\le C_0K,\qquad
       0\le E_j(u^2)=T^j(u^2)-3^{Q_j(u^2)}2^{-j}u^2\le q^D                        \tag{4}
\]
at every \(j\le 2s+2\log m+2\), with absolute constants. Here are the details of the extra horizon compared with the [unsteered physical comparison on the same row](MATCHED_SQUARE_STATES_FROM_EVERY_ROOT.md). Put \(N=m'/r\), so \(\log m/\log N\) tends to \(1/(1+40\log(4/3))\), and \(|I|\asymp N/m\). After the native initial \(s_0=\lfloor(\log N)/4\rfloor\) bits the comparison uses candidate \(\alpha=3^k2^{-j}\), \(k=j/2+O(K)\). For \(\alpha N^2\ge N^{3/4}\) the previous quadratic second-derivative estimate is unchanged, as \(|I|^2\alpha\gg N^{.58}\) and \(\alpha\le N^{-.03}\). In the other regime the derivative is \(O(N^{-1/4})\) and the real image variation on \(I\) is
\[
       \asymp \alpha N|I| \gg
              m\exp[-2\nu\log m-O(K)]\ge N^{.05},
          \qquad \nu=\log2-(\log3)/2.
\]
The inequality follows from \(e^{-4q\nu}=r^2\). Hence cells modulo \(P\le N^{.001}\) are still counted with power-saving total discrepancy by the same monotone change of variable, at every prospective cut. The remaining horizon has length \(O(\log N)\), so the bounded-block argument applies. On each fair block, maximal Hoeffding controls the partial grades. The partial multipliers are a nonnegative mean-one martingale, and the expected partial additive carry at prefix \(j'\) is \(j'/4\). Doob's inequality and Markov's inequality summed over the prefixes give polynomial carry bounds simultaneously throughout the block, with any desired inverse power bound on failure after increasing the carry exponent. At successive cuts union over all admissible old grades and polynomially many old integer shifts before following the actual path. This is exactly the [full-window induction for partial carries](../explorer_b/SIGNED_PILOT_INVERSE_ROWS.md#grades-on-each-entire-cofactor-interval), with the native odd-square count at the initial cut. The number of blocks is absolutely bounded and all grid comparisons have a fixed power margin. This proves (4). Its exceptions cost \(o(r^{-1}/\sqrt q)\) on the chosen true root row.

Put \(t=\lceil\log m\rceil\). By (4), there is an odd state of the square on dates from \(2s+t\) to \(2s+t+\lceil5C_0K+5\rceil\). Otherwise the odd grade over this extra interval would be zero, contrary to its length divided by two minus \(2C_0K\). Use the first such state \(Z=T^{2s+\ell}(u^2)\), so \(\ell=t+O(K)\). It is a ternary unit. Indeed the square began as an odd unit, and halving preserves ternary units while an odd update gives \(2^{-1}\bmod3\). Put
\[
       g=Q_{2s+\ell}(u^2)-2e,\qquad A=2^\ell/3^g.
\]
Then \(g=\ell/2+O(K)\), \(g\asymp\log m\), and \(A=m^{\nu+o(1)}\) uniformly. In particular \(Aq^{D}=o(m)\). The number of possible triples \((\ell,g,\lfloor E_{2s+\ell}(u^2)\rfloor)\) is \(q^{O(1)}\). Choose one triple retaining \(\gg r^{-1}q^{-C_1}\) distinct actual \(u\).

## Filling the reverse row at the actual excess grade

On this cell the integer states satisfy
\[
              Z=(m-E)^2/A+E_{2s+\ell}(u^2).
\]
For one value of \(Z\), all smooth main terms belong to one interval of length one. By (3) distinct \(u\)'s in the cell have main terms separated by \(\gg m\lambda/A\). Thus each \(Z\) occurs \(O(1+A/(m\lambda))\) times. Since \(m\lambda=o(1)\) and \(\lambda\asymp r\), there are at least \(\gg(m/A)q^{-C_1}\) **distinct odd unit states** \(Z\).

For each \(Z\) use the [sharp moderate-deviation physical inverse row, (1) and (2), PR215](https://github.com/GettysburgResearch/collatz/blob/d444e332d111115daa650c58a917dd46dacd4c1e/research/astra-nine-hour-20261128/machinery/phase4/SHARP_MODERATE_DEVIATIONS.md). At any positive odd ternary unit \(Z\) its lower bound supplies, uniformly here, at least
\[
                        A\,q^{-C_2}
\]
distinct odd unit integers \(W\) with \(T^\ell W=Z\), \(Q_\ell(W)=g\), and \(0\le\beta=Z-W/A\le F_1\) for one absolute \(F_1\). To see the uniform specialization, \(|\ell-2g|\le C K\le C'\sqrt{g\log g}\). On bounded ranges of \(|\ell-2g|/\sqrt g\), equation (2) gives the central \(A/\sqrt g\) lower bound up to a fixed constant by the negative-binomial local limit theorem. Along any sequence where the standardized deviation tends to infinity, equation (1) gives a lower bound \((A/\sqrt g)\exp[-O((\ell-2g)^2/g)]\). Together these give one inverse-polynomial loss throughout the stated range, by subsequences, increasing \(F_1\) to cover both source constants.

The sets of integers \(W\) arising at distinct \(Z\)'s are disjoint, since their common date \(\ell\) determines \(Z=T^\ell W\). Each satisfies the *unscaled* identity
\[
       W=(m-E)^2+A(E_{2s+\ell}(u^2)-\beta).                                      \tag{5}
\]
The absolute perturbation is at most \(A(q^D+F_1)=o(m)\). Both margins in (3) therefore put every output at distance \(\gg m\) from the ends of \(((m-1)^2,m^2)\). Multiplying the two distinct-state counts proves (1) and (2).

Under a binary component mark \(f\) with \(f(u)\le f(u^2)\), the set in (1) is marked whenever \(f(m)=1\). The reverse comparison propagates \(f(m)=0\). Without a square comparison assumption, (2) is the unconditional integer incidence. The argument supplies an inverse logarithmic power of the ordinary gap and no uniform constant proportion or choice of an output's component independent of the square in (2).
