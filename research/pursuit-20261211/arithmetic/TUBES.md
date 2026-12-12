# Uniform neighborhood bounds for first visits to an arbitrary odd target

**Proposed written theorem conditional on the counted synchronization estimate below.** Let a be any positive odd integer. Use the shortcut map T. For every positive x first visiting a at time h, let n count its odd departures to that visit. Define
\[
        b_x=3^n 2^{-h}/a,\qquad R_x=1-b_x x.
\]
These are normalized by a. Permit the empty visit from a. Let \(K_a\) be the closure of all the \(R_x\). For \(0<r<e^{-4}\) put \(J=\log(1/r)\), using natural logarithms here. Then
\[
         \sup_{a\text{ odd}} |(K_a)_r| \ll
                  \frac{1+\log J}{\sqrt J} .                     \tag{1}
\]
The left side takes the supremum of the lengths of the separate r-neighborhoods. It does not take the length of their union. The constant is independent of the target, even when the target is periodic with a long period. Thus for each a the **entire closure** has Hausdorff measure zero for every gauge \(t(\log(1/t))^s\) with \(0\le s<1/2\). Indeed the total length of mesh-r cells meeting the set is bounded by (1). Initial halvings change neither the correction nor the set.

A consequence for exact first arrivals is the uniform bound
\[
 \sup_{a,n,h}\frac{3^n}{2^h a}\#\{x>X:\text{ first visit to }a
                     \text{ at }(n,h)\}
        \ll \frac{1+\log\log X}{\sqrt{\log X}}\quad(X\ge e^4).    \tag{2}
\]
The conditions defining one row specify b, hence its points \(1-bx\) are separated by b. A nonempty row above X has \(b<1/X\). Disjoint half-open intervals of length b at these points lie in the indicated neighborhood. [PR212, equation (2)](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md) already gives convergence to zero without this rate. This estimate also bounds the part above X of the mass of each synchronized class of escaping sources in that note by taking a limit along first visits. It gives no information that rules out a fixed small escaping source.

## Relation to prior work

[PR222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md) and the earlier PRs it cites prove closed nullity. [Weaver, Paper 175, §§2–5 and 7](https://rstation.ai/problems/collatz/papers/175) gives a capped cover and a logarithmic telescope, and a logarithmic gauge bound on a carrier for rays with typical gaps. The telescope there incurs a cost depending on the largest odd depth. Here **the number of different depths suffices**, after discarding a set of starts whose entire integrated cost is summable. A first passage to a polylogarithmic floor leaves only polynomially many depths in the log of the source cap, even when one of those depths is extraordinarily large. We also work directly with first visits, to avoid a target-dependent repeated-lap factor.

The external input is [Leen's pair absorption estimate](https://doi.org/10.5281/zenodo.23268755), in precisely the form stated in [Weaver, §1](https://rstation.ai/problems/collatz/papers/175). Among residues x modulo \(2^m\), the proportion for which
\[
       T^m x\ne T^m(x+1)\quad\text{or}\quad Q_m(x)\ne Q_m(x+1)
\]
is \(O(m^{-1/2})\). Here \(Q_m\) is the odd count before time m. The condition depends only on the residue because increasing both starts by \(2^m\) preserves their parities and translates each endpoint by three to its respective odd count. This input is not independently established here.

## A capped cover uniform in a

For \(Q\ge2\) and \(u\ge1\) define
\[
 V_{n,Q}(u)=\bigcup_{x\le Q:\ \text{first visit at odd count }n}
                         [R_x,R_x+u b_x] .
\]
Then
\[
          \sum_{n\ge1}|V_{n,Q}(u)|\ll u\sqrt{\log(2Q)}.            \tag{3}
\]
Indeed, for a point covered at one depth choose a representative with smallest h. Suppose x lies in \([2^j,2^{j+1})\), \(j\ge2\), and set \(m=\lfloor j/2\rfloor\). If neither x nor \(x+1\) reaches a by m, and the pair agrees at that clock in both state and count, they have the same first visit at \((n,h)\). Halve the even one. This produces a first-hit start \(z\le x\) with time \(h-1\), the same n, and \(2z=x+e\) for \(e=0\) or 1. Its interval is
\[
             [R_x-e b_x,\ R_x+(2u-e)b_x] .
\]
It covers our point, contradicting minimality. [Lean verifies this replacement and the endpoint inequalities](Tubes.lean).

Thus the representatives in this octave either fail the synchronization test, or one start reaches a by m. The first group numbers \(O(2^j/\sqrt j)\), using full residue periods. The second numbers at most \(2\sum_{t=0}^m2^t\) since each parity word with prescribed endpoint gives at most one start. Each representative x supplies just one interval across all first-hit depths and \(b_x\le1/x\) by the affine formula. Summing their lengths gives (3) including the bounded initial octaves. This argument never counts repeated visits to a.

## A sparse list of depths, without a bound on their size

Two elementary estimates suffice. There is an absolute \(\sigma>0\) such that every finite simple trajectory satisfies
\[
                  \sum_{x>Q\text{ on the path}}1/x\ll Q^{-\sigma}.   \tag{4}
\]
Also, for integers \(M\ge L\ge1\) at most \(O(M^2 2^{M-\sigma L})\) starts in \([2^M,2^{M+1})\) stay above \(2^L\) through \(C M\) steps for an absolute C.

For (4), the elementary distinct-label bound in [the crossing note](../symbolic/Symbolic63Crossings.md) gives an exponent below one for the count up to X. Omit the last \(\lceil\log_2 X\rceil\) dates, group the others by their distinct endpoints that many steps ahead and round the width up to an allowed power of two, then sum dyadic shells. For the second estimate one can use [the finite-floor proof](BARRIER.md) with a weaker elementary input in place of arithmetic separation. At rank m, call a start good if it reaches \(2^{\lfloor0.99m\rfloor}\) or less by time m. Otherwise \(Q_m\ge0.62m\) for large m by the logarithmic calculation there, since \(0.99/\log_2 3>0.62\). At most \(2^{H_2(0.62)m}\) starts fail, by the binomial sum on a full parity period. Iterate good stages, with total time at most \(100 M\), and use the identical diameter bound and geometric sum at the first bad rank. Taking \(\sigma>0\) sufficiently small proves both estimates. This use requires no irrationality exponent or Subspace Theorem.

In octave j call a source ordinary for this count if it reaches a state at most \(2^{L_j}\) within \(Cj\) clocks, where \(L_j=\lceil A\log_2(j+2)\rceil\) and A is fixed with \(A\sigma>6\). Include small octaves with \(L_j>j\) by allowing the initial time zero. The other sources satisfy
\[
                 \sum_{x\text{ exceptional}}\frac{1+\log x}{x}<\infty
                                                                    \tag{5}
\]
by the second estimate and \(\sum_j (1+j)j^2(j+2)^{-A\sigma}<\infty\).

Fix a and the cap Q. At ordinary sources the number of distinct first-hit odd depths is \(O((\log(2Q))^{A+2})\). In fact the visit either occurs by the small-state time or has depth equal to the first-hit depth from one of the small states, plus a count at most \(Cj\). There are at most \(2(j+2)^A\) small states for that octave. This proves the claim by summing over j. The potentially huge first-hit depth of each such state is used as a single label. See `Tubes.compress`.

## Integrating the logarithmic drop

Take \(Q=\lceil r^{-1/\sigma}\rceil\), so \(\log(2Q)\asymp J\). For \(0<y<2\) and each start x with first hit define
\[
      p_x(y)=
      \begin{cases}
        \log(1+b_x/(3(y-R_x)))& y>R_x,\\
        0& y\le R_x.
      \end{cases}
\]
For every ordinary first-hit depth n, take the maximum of \(p_x(y)\) over ordinary starts at that depth up to Q, and sum these maxima over positive n. Add the **individual terms** for exceptional first-hit starts up to Q. Call the result \(P(y)\). Then
\[
                    \int_0^2 P(y)\,dy\ll \sqrt J(1+\log J).         \tag{6}
\]
For the exceptional terms integrate individually, using \(b_x\le1/x\) and splitting the distance from \(R_x\) at \(1/x\). The integral is \(O((1+\log x)/x)\), summable by (5).

For the maxima use the layer-cake integral. At height v the required interval multiplier is \(u=1/(3(e^v-1))\). Up to \(v_0=\log(4/3)\) the sum of superlevel lengths is at most
\[
                     \min(C J^{A+2}, C\sqrt J/v)
\]
by the list of depths and (3). Its integral is \(O(\sqrt J(1+\log J))\), splitting for instance at \(J^{-A-2}\). Above \(v_0\) use (3) at multiplier one and the sum of all individual interval lengths, giving \(O(\min(\sqrt J,J e^{-v}))\). Here \(\sum_{x\le Q} b_x\le 1+\log Q\). This proves (6).

Let z lie within distance r of \(K_a\) and put \(y=z+2r\). There exists a finite first-hit word with terminal normalized intercept \(R_N\) within r of z. For this word begin at the root and follow its odd predecessors \(x_i\) out to the source's odd part. All have first-hit depth i, as an earlier visit would shorten the original visit. Put \(R_0=0\), \(R_i=R_{x_i}\) and \(b_i=b_{x_i}\). Thus
\[
             R_i-R_{i-1}=b_i/3,\qquad r<y-R_N<3r .
\]
The increment follows directly from the odd step \(2^{e_i}x_{i-1}=3x_i+1\) and \(b_i=3\cdot2^{-e_i}b_{i-1}\). For an initially even source removing the initial halvings leaves the same terminal intercept, including the case of zero odd steps. Now
\[
       \log\frac{y}{y-R_N}
           =\sum_{i=1}^N p_{x_i}(y)\le P(y)+O(1).
\]
Indeed the terms up to cap Q are included at distinct depths. The larger states cost at most \((3r)^{-1}\sum_{x_i>Q}1/x_i=O(1)\) by (4) on the simple path. No bound on N was used.

For \(y\ge\sqrt r\) the left side is at least \(J/2-\log3\). The remaining y occupy length at most \(\sqrt r\). Translation by \(2r\) preserves length, and \(0<y<2\). Markov's inequality with (6) proves (1) for small r, with the remaining range absorbed into the constant.

## Status

The finite replacement, interval comparison after clearing denominators, and decomposition of odd counts are checked in Lean. The external synchronization estimate, integration and asymptotic bounds are written steps. In particular, (1) gives no rate for the neighborhood of the union over all possible targets, and (2) is a source cutoff rather than a bound tending to zero uniformly at large depth.
