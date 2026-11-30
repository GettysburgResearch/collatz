# Ordinary additive return counts through the critical descent clock

**Source-qualified written theorem.** Use the shortcut map and the fixed-total, signed-complement finite count \(2^Np_w(N)\) defined in [PR226](../../astra-unbounded-20261130/explorer_c/EXACT_DATE_RETURN_RATE_RECOGNIZES_THE_ORDINARY_FATE.md), head `659b2cd58306ef98ba78571a73402f7da55d4107`. Put \(L=\log X\), \(G=\sqrt{L\log(2+L)}\), \(\nu=\log2-\frac12\log3\), and \(\mu=1/\nu\approx6.9521\). Fix \(0<\delta<\mu\), \(A>0\), and \(J\ge0\). Outside \(O_{A,\delta,J}(X/L^A)\) positive integers \(w\in[X,2X]\), **simultaneously** at every integer date
\[
      \delta L\le N\le\mu L+JG,\qquad
                        p_w(N)\ge\exp[-C_{A,\delta,J}G].              \tag{1}
\]
In particular the subexponential lower bound at the natural physical descent clock is unconditional relative to the cited ordinary trajectory theorem. Direct equidistribution of the original source residues only covers \(N<(\log2)^{-1}\log X\). At every fixed strictly larger coefficient \(D>\mu\), the analogous subexponential pressure in ordinary octave probability is **equivalent to full positive Collatz convergence**. That postcritical assertion remains open.

## Ordinary source input before the minimum scale

We use a consequence of I. A. Shaik, *Polylogarithmic Descent for Almost All Collatz Orbits in Natural Density*, manuscript v4.0.2, [versioned DOI](https://doi.org/10.5281/zenodo.23132901), [author's full text, §3 and §6](https://shaikidris.github.io/polylog/paper/). For each fixed \(A\), outside \(O_A(X/L^A)\) starts in the octave, there is a date \(k_*\ge\mu L-K_A G\) with
\[
               |Q_j(w)-j/2|\le K_A G\qquad(0\le j\le k_*).           \tag{2}
\]
For clarity this follows from the *large-rank portion of the proof*, irrespective of the scope of the headline theorem. In the author's dyadic shell \(I_M\), the initial and transported large-rank failures in Proposition 6.2 and its use in Proposition 6.4 have total relative size \(O_A(M^{-A})\), by taking the fixed high tolerance coefficient and switch constant sufficiently large. Outside these failures all high blocks belong to the author's \(W_{\eta_{M,m},m}\). On every prefix of length \(i\) within such a block starting at \(v\in I_m\), (3.8) gives
\[
       |\log T^i(v)-\log v+\nu i|\le \eta_{M,m}\log v
                      \ll_A \sqrt{m\log(M+2)}+1 .
\]
The successive high ranks decrease geometrically, by (6.4), so summing the errors through any prefix costs \(O_A(\sqrt{M\log(M+2)})\). Stop at the last high landing \(k_*\) before the switch to low ranks or endpoint halving. Its binary rank is \(O_A(\log(M+2))\). Thus \(k_*=\mu\log w+O_A(G)\). Its prefix before that landing is simple because it is a first passage to its final threshold, reached below all preceding block thresholds; within blocks the same first-crossing rule holds. The multiplicative log corrections along the prefix obey
\[
       0\le\sum_{\substack{i<j\\T^i(w)\ \mathrm{odd}}}
            \log(1+1/(3T^i(w)))\le (1+\log(1+k_*))/3 .
\]
This follows by sorting its distinct positive inputs. The exact multiplicative height identity now gives (2). Any ordinary octave meets at most two dyadic shells apart from endpoints. We import the cited upper estimate on high failures. This proof and its application to pressure have not been locally verified in Lean.

## Prospective residue tests on the physical octave

Take one of the dates in (1). Fix a large constant \(B\), put \(s=N-\lceil BG\rceil\), and \(h=\lfloor b BG\rfloor\), where \(b>0\) is fixed sufficiently small, with \(b\log2<\nu/4\) and \(b<1/4\). For sufficiently large \(X\), \(s\ge\delta L/2\). Choose \(B\) with \(s+h\le\mu L-K_A G\). The actual grade \(q=Q_s(w)\) in (2) belongs to a known finite set, and the actual state is
\[
          T^s(w)=\lfloor\alpha w\rfloor+d,\qquad
          \alpha=3^q/2^s,\quad 0\le d\le\exp(C_A G).
\]
Indeed each term of the forward intercept is bounded by a constant times \(\exp(2K_A G\log3-\nu(s-i-1))\) using (2) at the two ends of its suffix. Its sum is at most \(E_*=\exp(C_A G)\), enlarging \(C_A\) for rounding. Choose \(E_*\) as an upper bound also for \(d\). For **each prospective** \(q\) in the band and \(0\le d\le E_*\), we test whether the \(h\)-word from \(z=\lfloor\alpha w\rfloor+d\) has a reset marker with initial real intercept \(E_*\). By the exponential avoidance bound (2) in the [reset lemma](FIXED_TOTAL_RESET_MARKERS.md), the bad fraction of residues modulo \(2^h\) is
\[
                            \le C(1+E_*^p)e^{-c h}.                  \tag{3}
\]
If the test succeeds on the actual state with this inflated intercept, the same word yields a marker for the genuine third intercept.

For these candidates \(\alpha\le1\) eventually, since \(s\ge\delta L/2\). Also
\[
       \log(\alpha X)\ge L-\nu s-K_A G\log3
          \ge (\nu(B-J)-K_A\log3)G .
\]
Enlarge \(B\) so \(2^h\le\alpha X\). Each possible integer value of \(z\) has at most \(1+1/\alpha\le2/\alpha\) original starts in the octave. The image interval of length at most \(\alpha X+2\) is covered by \(O(\alpha X/2^h)\) complete periods. For *any* bad subset of the residues, its physical probability is therefore at most a universal constant times its uniform fraction. This upper estimate applies before conditioning on any actual grade or displacement.

Union (3) over the \(O(L)\) dates, \(O(L)\) possible grades and \(O(1+E_*)\) possible offsets. Since \(c,b>0\) are fixed independently of \(A,B\), taking \(B\) still larger makes the resulting failure proportion \(O(e^{-G})\). Together with (2) this produces, for each indicated date of every remaining start, some \(j\in[s,s+h]\) with bounded third intercept and the whole phase-2 template inside \([s,s+h]\). At \(j\), (2) still gives the required grade deviation \(O_A(G)\). The [deterministic reset](FIXED_TOTAL_RESET_MARKERS.md) can start at \(t=j-O_A(G)\), which is positive for large \(X\). It obtains a matched even state and then one continuation to the specified date. Its count \(p_w(N)\ge2^{-(N-t)-1}\) proves (1). One is free to choose \(t\) retrospectively for each fixed total, since the count at \(N\) sums over *all* its free-arm prefixes. No future third bit is assumed random conditional on a selected physical trajectory.

## The boundary past the critical coefficient

For each fixed \(D>\mu\) and \(N=\lfloor D\log X\rfloor\), full positive convergence is equivalent to
\[
                 -\log p_w(N)/N\longrightarrow0
                  \quad\hbox{in ordinary octave probability},         \tag{4}
\]
with value \(+\infty\) at zero. The same holds if convergence in probability is required only on some unbounded sequence of octaves.

We use the first global minimum \(m(w)\), its first date \(\tau\), tightness of \(m(w)\) and \(\tau/L\to\mu\) in ordinary octave probability. On the simple prefix to \(m\) the harmonic correction estimate above gives \(Q_\tau=\tau/2+o_{\Pr}(L)\) by taking logs of the exact height identity. The first-minimum clock and tightness inputs, and their application to postcritical ordinary odd counts, are credited to Leen and [PR225, large smooth progressions, final section](https://github.com/GettysburgResearch/collatz/blob/def68702d650c69f778c8e043defcf243273691f/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md). [Leen, *Brownian motion in Collatz orbits*, v2](https://doi.org/10.5281/zenodo.23269488). These are outside inputs.

If every orbit reaches 1, then with probability tending to one the third is already on the 1,2 cycle by time \(N-H-3\) for fixed \(H\). Take the even phase \(j\in[N-H-3,N-H-2]\), with \(H=H(2)\). There \(e_j(w)\le T^j(w)=2\) and \(Q_j-j/2=o_{\Pr}(L)\) by the preminimum grade bound and the alternating tail. The deterministic lemma proves (4). Conversely, if some positive orbit avoids 1, all sources leading to a ternary-unit state of that orbit avoid it; they have positive lower octave density by the ordinary predecessor result in the cited PR225 source. By tightness a fixed positive fraction in every sufficiently large octave have a bad \(m\) in one fixed finite set. Remove the \(o(1)\) failures of the preminimum estimates with sufficiently small **fixed** tolerance after selecting that mass. All odd inputs after \(m\) are at least 3, giving \(Q_l(m)\ge l\log2/\log(10/3)-O_m(1)\). Since \(N-\tau=(D-\mu+o_{\Pr}(1))L\) and \(\log2/\log(10/3)>1/2\), the total grade exceeds \((1/2+c_D)N\) on positive mass. A single Haar arm has exactly binomial grade; its grade tie, required for a match, costs \(e^{-c_D' N}\). This contradicts (4) on any unbounded sequence of octaves.

The positive pressure floor (1) and obstruction (4) meet at the coefficient \(\mu\) from opposite sides. Propagating the floor across a fixed proportion of additional physical time is the first unsupported step. The even continuation can pay one full binary choice per remaining tick and only ensures an exponentially small lower bound across that gap.
