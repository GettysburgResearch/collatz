# Near-linear harmonic spikes in every ordinary inverse tree

Let \(P_a\) be the canonical inverse law at a fixed ordinary positive odd ternary unit \(a\). Write \(X_j\) for its positive odd states, and \(h\) for the harmonic profile. There are absolute \(c_0,c_1>0\) such that almost surely, for all sufficiently large \(N\), simultaneously
\[
 \#\{0\le j<N:h(X_j)>t\}\ge c_1N/t
 \qquad\left(1\le t\le \frac{c_0 N}{\log\log N}\right).       \tag{1}
\]
The starting date can depend on the root and ray. The bound applies, in particular, in the terminating inverse tree of 5. In conjunction with [the ordinary harmonic occupation estimate](ORDINARY_HARMONIC_OCCUPATION.md), it places these nearly linear spikes on paths whose total profile up to date \(N\) is \(O_{a,\omega,\epsilon}(N^{3/2+\epsilon})\). Integration of (1) gives another proof of its lower \(\gg N\log N\).

## The clock tilt

Take independent gaps with law \(p(e)=2^{-e}\) for integers \(e\ge1\). Put \(A_s=3^s2^{-S_s}\), where \(S_s\) sums the first \(s\) gaps and \(A_0=1\). Multiplying the cylinder probability by \(A_s\) gives the iid probability with gap law \(q(e)=3\cdot 4^{-e}\). Its mean gap is \(4/3\); consequently the log gain has strictly positive mean \(d=\log3-(4/3)\log2\). For \(u\ge2\) choose \(m=\lceil K\log(2u)\rceil\). With an absolute sufficiently large \(K\), under \(q\) the probability of hitting \(A_s>u\) by \(m\) is at least \(1/2\), by the law of large numbers at the single terminal date and increasing \(K\) for bounded thresholds. At the first hit, \(A_s\le(3/2)u\). Summing the disjoint first-hit cylinder probabilities therefore gives
\[
 p\{\max_{1\le s\le m} A_s>u\}\ge (3u)^{-1}.                     \tag{2}
\]
At every successful window along a true canonical inverse ray, its actual endpoint is a unit, with \(h\ge\alpha>0\) by the uniform ordinary unit floor. Harmonicity along the realized word implies \(h(X_j)\ge A_s h(X_{j+s})>\alpha u\) at its starting date. The bound needs no comparison between the ordinary conditional word probabilities and the tilted law \(q\).

## A count uniform over the selected physical shell

Use the [ordinary inverse shell comparison](ORDINARY_INVERSE_SHELLS.md) in its finite-array form as in [the occupation proof](ORDINARY_HARMONIC_OCCUPATION.md). The word between consecutive last exits at \(e^L,e^{1.001L}\) eventually has length at least \(bL\) along the geometric \(L_i=1.001^i\), with absolute \(b>0\). Its bad-event probability on lengths in the usual range is bounded by a root-dependent multiple of the probability of a bad subarray in \(BL\) independent fair geometric gaps, plus a summable \(O_{a,A}(L^{-A})\). Here \(B\) is absolute; the shell clock divided by its log height tends to \(1/\log(4/3)\). The canonical-law and periodic-root transfers are the ones established in the shell comparison.

Partition the iid array into complete consecutive chunks of length \(\lfloor bL/4\rfloor\), discarding a final partial chunk. Every subarray of length at least \(bL\) contains one complete chunk. In each such chunk keep only fully contained length-\(m\) test windows. For a fixed residue of the starting position modulo \(m\), these are disjoint iid trials numbering \(\gg L/m\). By (2) and the binomial lower-tail bound, the probability that their successes number less than \(cL/(mu)\), for an absolute small \(c>0\), is at most \(\exp[-c'L/(mu)]\).

Test dyadic \(u\ge2\) up to \(c_*L/(\log L\log\log L)\). There are \(O(\log L)\) thresholds, \(m=O(\log L)\) starting residues at each and \(O(1)\) chunks. Choose \(c_*>0\) small enough that the union bound is \(O((\log L)^{-4})\). This is summable on \(L_i\). Outside this event every sufficiently long subarray contains at least \(cL/u\) successful starts at every tested threshold, by addition over all starting residues of its contained chunk. The shell comparison and Borel–Cantelli give that assertion on the actual path eventually at each shell. Any large \(N\) has a preceding completed shell with \(L\asymp N\), with absolute comparison constants. Select the first tested dyadic \(u\ge\max(2,t/\alpha)\), and decrease \(c_0,c_1\) to obtain the claimed count through \(c_0N/(\log N\log\log N)\).

## Descending excursions remove the window-spacing loss

For the stronger cap in (1), let \(Z_s=\log A_s\) in the iid fair-gap law. A descending excursion ends at \(\tau=\inf\{s\ge1:Z_s<0\}\). Its duration has an exponential tail under \(p\). Indeed \(\mathbb E_p Z_1=-\log(4/3)<0\), so for some \(\theta>0\) we have \(M=\mathbb E_p e^{\theta Z_1}<1\), and \(p(\tau>n)\le p(Z_n\ge0)\le M^n\). Reset the gain at each such strict descending epoch. The successive pairs of excursion duration and maximum gain are iid.

Under the tilted law \(q\) there is a positive absolute probability \(p_0\) of staying nonnegative at every time, and on that event \(Z_s\to+\infty\) almost surely. For a direct survival proof, the infimum of the positive-drift walk is a.s. finite by the strong law. Choose \(B\) with probability at least one half that this infimum exceeds \(-B\). Prescribe sufficiently many initial gaps \(e=1\) to reach \(B\), then use the independent future. At first crossing above \(\log u\) before \(\tau\), the likelihood change by \(A_s\) costs at most \(3u/2\). Summing its disjoint finite first-hit cylinders yields
\[
 p\{\max_{0\le s<\tau} A_s>u\}\ge 2p_0/(3u),\qquad u\ge2.       \tag{3}
\]

In each deterministic chunk used above, generate \(k=\lfloor c_2 L\rfloor\) independent complete excursions from its left edge in the iid array, extending that array with fresh letters beyond its right edge when necessary for the probability estimate. For sufficiently small absolute \(c_2>0\), the sum of their lengths fits inside the chunk except with probability \(O(e^{-c_3 L})\) by the exponential moment of \(\tau\). For a fixed dyadic \(u\), their number of maxima above \(u\) is binomial with mean \(\gg L/u\). The probability of having fewer than \(c_4 L/u\) is \(O(e^{-c_5L/u})\). No independence between maxima and durations is required, since the two failures are added. On success every marked excursion and its full witnessing word lie in the actual chunk; all their starting dates are distinct.

Test the \(O(\log L)\) dyadic thresholds up to \(c_* L/\log\log L\) in each of the \(O(1)\) chunks. Their combined failure probability is \(O((\log L)^{-4})\) by taking \(c_*\) sufficiently small. The same shell transfer and dyadic rounding as before give exactly (1) with the displayed stronger cap. In particular, typical inverse paths in the tree of 5 have \(\max_{j<N}h(X_j)\gg N/\log\log N\) for all sufficiently large \(N\).

In particular, no pointwise assertion \(h(X_j)=O_\omega(j^{1-\epsilon})\) for a fixed \(\epsilon>0\) can hold on typical rays even in the tree of 5. Distinguishing hypothetical continuing forward escape through growth of this profile requires more information than the presence of nearly linear maxima.

## Short actual contractions and a fixed-threshold constant

All counted starts in the descending-excursion argument can be required to have an actual prefix of at most \(C\log N\) steps with \(A_s>t/\alpha\). Indeed the probability that any of the \(O(L)\) tested excursion durations exceeds \(C\log L\) is summable over the geometric shells for a sufficiently large absolute \(C\), by the exponential tail above. At each successful start the positive real affine identity gives \(X_{j+s}=(X_j-\beta_s)/A_s<\alpha X_j/t\). Thus the spike certificate includes an observed decrease in physical source height over a short outward window.

For completeness, a fixed-threshold form gives the coefficient of the known stationary tail as a lower bound. Write \(\pi\) for ternary Haar probability and \(\mu=\rho\,d\pi\) for the original iid ternary Syracuse law. Let \(E\) be Valbuena's lower semicontinuous representative of \(\rho\) (external written input, also used at [PR 221, pinned rational envelope note](https://github.com/GettysburgResearch/collatz/blob/96b55be5efe90dfdae0892a2e49de6b287ae8b8b/research/astra-nine-hour-resolution-20261128/analysis/RATIONAL_ENVELOPE_CLASSIFICATION.md)). At every ordinary unit \(x\), the cylinder averages of \(E\) are \(W_m(x)\to h(x)\). By lower semicontinuity \(h(x)\ge E(x)\). The [ordinary empirical finite-trit law](PERSISTENT_BIAS_INSIDE_EVERY_TREE.md) gives weak convergence of the empirical \(X_j\) measures to \(\mu\) on a single full set, since all ternary cylinder frequencies converge. Portmanteau on the open sets \(\{E>t\}\) yields, simultaneously for all real \(t>0\),
\[
 \liminf_{N\to\infty}\frac1N\#\{j<N:h(X_j)>t\}
 \ \ge\ \mu\{E>t\}
 =t\pi\{\rho>t\}+\int_t^\infty\pi\{\rho>v\}\,dv
 \ \sim\ \frac{2\kappa}{t}\quad(t\to\infty).
\]
Here \(\pi\{\rho>t\}\sim\kappa t^{-2}\) and the stopped multiplier change of law in (2) are from [Weaver 146/v1, Theorem and Eq. (6)](https://rstation.ai/problems/collatz/papers/146/v1). The explicit \(2\kappa\) concerns the iterated fixed-threshold lower bound; the moving-threshold result (1) uses the excursion argument and an unspecified absolute constant.

## Exact power of the largest physical decrease

For the same typical ray let
\[
 M_N=\max_{0\le j<N}\sup_{s\ge0}\frac{X_j}{X_{j+s}}.
\]
For every \(\epsilon>0\), eventually
\[
 \frac{N}{\log\log N}\ll M_N
       \ll_{a,\omega,\epsilon}N(\log N)^{1+\epsilon}.
                                                                  \tag{4}
\]
In particular \(\log M_N/\log N\to1\). The lower bound comes from the actual short gain witnesses in (1).

For the upper bound first maximize the realized word gains instead. The true ray offset truncation in [ordinary ray information, Eq. (3)](ORDINARY_RAY_INFORMATION.md) bounds the sum of the positive \(A_s^{(j)}/3\) after \(s>C\log(2+j)\) by \(j^{-2}\) eventually. The two interlaced shell grids in [the harmonic occupation proof](ORDINARY_HARMONIC_OCCUPATION.md) contain every shorter window at large \(j\) within a tested shell of log-height \(L\asymp j\). In its ambient iid array there are \(O(L)\) start dates. The fair maximal-gain upper \(p(\sup_s A_s>u)\le1/u\) follows by the same stopped tilt, or the nonnegative martingale maximal inequality. The probability that any contained window exceeds \(L(\log L)^{1+\epsilon}\) is thus \(O((\log L)^{-1-\epsilon})\), summable on each geometric grid. The shell comparison transfers the upper on *all* contained windows. Finitely many early \(j\) have finite maximum gain by the pathwise clock law.

Finally the ratio \(X_j/X_{j+s}\) equals \(A_s^{(j)}\prod_{i=1}^s(1+1/(3X_{j+i}))\) by the actual odd map. Its extra product is bounded uniformly in \(j,s\) along the ray. After its possibly finite initial repeated-cycle segment the path is simple, and the [translated packing bound](../arithmetic/TERNARY_PULSE_ENERGY_BAND.md) gives a uniformly summable reciprocal sum by dyadic octaves. The finite initial segment contributes a finite path-dependent factor. This proves (4). It estimates a drawdown actually realized on one random ordinary ray; it gives no upper on the best word among all competing branches at a moving root.

The realized drawdown also has a two-sided occupation estimate. Put \(D_j=\sup_s X_j/X_{j+s}\). Almost surely, with absolute constants and a possibly path-dependent onset,
\[
 \#\{N\le j<2N:D_j>u\}\asymp N/u,\qquad
 1\le u\le cN/(\log N\log\log N).                                  \tag{5}
\]
For the lower choose a whole shell inside \([N,2N)\), possible at all large \(N\) by the last-exit clock asymptotic, and use its actual gain excursions directly. For the upper, at large \(j\) the reciprocal product along the entire remaining simple ray is bounded by an *absolute* constant \(K_0\) by translated packing. For \(u\ge 2K_0\), a drawdown exceeding \(u\) therefore entails a realized gain \(>u/K_0\) on at most \(C\log N\) steps by the previous truncation. Smaller thresholds cost at most \(N\) starts. The \(O(1)\) intersecting shells on the two interlaced grids have \(L\asymp N\) and together capture all these windows. In each ambient iid array and each starting residue modulo \(m=\lceil C'\log L\rceil\), the length-\(m\) windows are disjoint. Extend past the array endpoint for the upper. An individual success has probability at most \(K_0/u\). Thus except with probability \(O(\exp[-c'L/(mu)])\), that residue has at most \(C''L/(mu)\) successes, by the binomial upper-tail bound, uniformly for \(2K_0\le u\le c_*L/(\log L\log\log L)\). Sum over starting residues and dyadic thresholds and take \(c_*\) sufficiently small so the shell failures are summable. This upper counts every start whose shorter window is contained in the selected shell. Summing over the bounded number of relevant shells and rounding \(u\) downward to a dyadic threshold (using the trivial bound at bounded \(u\)) proves (5).
