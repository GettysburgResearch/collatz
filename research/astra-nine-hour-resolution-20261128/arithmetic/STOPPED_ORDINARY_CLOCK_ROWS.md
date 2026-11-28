# Stopped ordinary transport at one exact first-arrival clock row

**PROPOSED written comparison theorem.** It applies to true positive integer first arrivals, including a moving target. The estimates compare individual unsmoothed integer clock atoms. The initial *physical height* has a smooth compact weight. The continuation at the lower physical scale keeps the actual positive-integer labels. No convergence or escape assertion follows here.

## Statement

Use the shortcut \(T(2n)=n,\ T(2n+1)=3n+2\). For a positive target \(a\), assign to each source that reaches \(a\) its pair \(g(n)=(s(n),r(n))\) of shortcut steps and odd departures before the **first** visit. Put no mass at other sources. Write \(e_0=(1,0),e_1=(1,1)\), and let \(\tau_v\) translate masses by \(v\). For \(\phi\in C^2_c((1,2))\), including signed tests, set
\[
 M_z^\phi(g)=z^{-1}\sum_{\substack{n\ge1\\g(n)=g}}\phi(n/z).
\]
All scales \(z\) are real. The same notation applies to a projection of the clocks.

Start a comparison walk at \(z_0=X\). Its independent fair letters \(b_i\in\{0,1\}\) give \(K_j=\sum_{i=1}^j b_i\), \(z_j=X3^{K_j}/2^j\). Put \(T_Y=\inf\{j:z_j\le Y\}\). It is finite almost surely and \(Y/2<z_{T_Y}\le Y\) if \(X>Y\). Define the positive linear comparison
\[
 N_{X,Y}^\phi=\mathbb E\,\tau_{(T_Y,K_{T_Y})}M_{z_{T_Y}}^\phi .
 \tag{1}
\]
The restriction to a predecessor basin is built into both sides. No independence of actual positive orbit digits is assumed.

For every \(A>0\) and \(0<\theta<1\), uniformly in \(X\ge Y\) sufficiently large and \(1\le a\le Y^\theta\),
\[
 \|M_X^\phi-N_{X,Y}^\phi\|_1\ll_{\phi,A,\theta}(1+\log Y)^{-A},
 \tag{2}
\]
\[
 \sup_{s,r}|M_X^\phi(s,r)-N_{X,Y}^\phi(s,r)|
 \ll_{\phi,A,\theta}(1+\log X)^{-1/2}(1+\log Y)^{-A}.
 \tag{3}
\]
The same (3) holds for the masses at a single value of *any fixed nonzero integral linear form* \(h s+k r\), with a constant also depending on \(h,k\). In particular the estimate applies to individual odd, shortcut and ordinary first-arrival clocks. The reference row in (1) can be smaller than the absolute scale in (3), so relative accuracy is claimed only when the row has a matching positive lower bound.

For example, (1) at a pair \((s,r)\) is exactly the sum over residual clocks \((s',r')\) of
\[
 \Pr(T_Y=s-s',\,K_{T_Y}=r-r')\,
 M^\phi_{\,X3^{r-r'}/2^{s-s'}}(s',r').
 \tag{4}
\]
Terms with inadmissible indices are zero. The residual heights and the cumulative central count in every summand are therefore fixed once the complete row and the residual row are fixed.

## The marked extra-trit estimate

The analytic input is W2 of the companion [translated-window note](../analysis/TRANSLATED_WINDOWS.md), proved there from Weaver–Wren's fixed-total extra-trit mixing and the physical-height cutoff. It bounds the sum of the absolute signed counts, *over both the exact total of the first \(t\) accelerated gaps and their positive odd endpoint*, for every translate of width \(H\) and \(t\le(\log_2 H)/32\). The loss is \(O_B(H(1+t)^{-B})\) against any bounded zero-mean source trit. The cited outside mixing theorem was not rebuilt here. [Fixed-total mixing, Theorem 6 and (66)](https://rstation.ai/problems/collatz/papers/48/v1)

PR215 phase 6, equation (2), already gives arbitrary-translate full-shortcut signed total variation for the actual odd-count/endpoint pair and separately gives the early-hit word count uniformly over the location of a single defective edge. That shortcut result supplies an alternative direct input to (5). W2 supplies the odd-clock derivation used below. [PR215, relative signed trit and one defective edge](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md)

This gives, on any subinterval of \([c z,Cz]\) for fixed \(c,C>0\), uniformly in \(a\le z^\theta\),
\[
 \left\|\sum_{n\in I}\psi(n)\,\delta_{g(n)}\right\|_1
 \ll_{B,c,C,\theta} z(1+\log z)^{-B}
 \tag{5}
\]
for bounded zero-mean trit functions \(\psi\). Here and below \(\delta_{g(n)}=0\) outside the basin. To check (5), discard intervals of width below \(z^{1/2}\) at their trivial cost. Split the other starts as \(2^j w\) with \(w\) odd. Discard \(j>\epsilon\log_2 z\) at cost \(O(z^{1-\epsilon}+1)\), and use \(t=\lfloor\epsilon\log_2 z\rfloor\) in each remaining odd interval. Choose a fixed \(\epsilon>0\) small enough for \(t\le(\log_2(|I|/2^j))/32\) and \(z^{1-5\epsilon}\gg z^\theta\). Terms with total \(S_t>4t\) cost \(O((|I|/2^j)e^{-c't}+2^{4t+1})\), by the full binary periods and tail estimate in W2. For \(S_t\le4t\) every prefix since \(w\) stays above \(c z/2^{j+4t}>a\). The clock at \(n\) is thus the grade at \(U^t w\) translated by the known \((j+S_t,t)\). W2 pushes forward to the full vector in (5) by the triangle inequality, with the trit \(\psi(2^j w)\). Summing in \(j\) preserves arbitrary inverse powers of \(\log z\). A change by a fixed scale factor in the upper bound for \(a\) is harmless by reducing \(\epsilon\). Partial summation allows any fixed compact \(C^1\) height weight.

Above the exceptional site \(a\), even and odd sources have the exact grade of their image plus \(e_0,e_1\), respectively. The even contribution to \(M_z^\phi\) is \(\tau_{e_0}M_{z/2}^\phi/2\). An odd source has image \(m=2\bmod3\) and equals \((2m-1)/3\). Replacing its weight by \(\phi(2m/(3z))\) costs \(O_\phi(1/z)\) in total variation. Use (5) to replace the class indicator by \(1/3\). This proves
\[
 E_z^\phi=M_z^\phi-\tfrac12\tau_{e_0}M_{z/2}^\phi
                    -\tfrac12\tau_{e_1}M_{3z/2}^\phi,\qquad
 \|E_z^\phi\|_1\ll_{B,\phi,\theta}(1+\log z)^{-B}.
 \tag{6}
\]
Define \(\mathcal D\phi(t)=-\phi(t)-t\phi'(t)\). Differentiating the finite source sums gives \(\partial_{\log z}E_z^\phi=E_z^{\mathcal D\phi}\) for the natural logarithm. The derivative test is again \(C^1_c\), so (6) applies to it. Consequently
\[
 \sum_g\sup_{Z\le z\le2Z}|E_z^\phi(g)|
 \le \|E_Z^\phi\|_1+
        \int_{\log Z}^{\log(2Z)}\|E_{e^u}^{\mathcal D\phi}\|_1\,du
 \ll_{B,\phi,\theta}(1+\log Z)^{-B}.
 \tag{7}
\]
This stronger order of summation is essential at an individual moving physical row. Uniform smallness of \(\|E_z^\phi\|_1\) by itself does not justify (7). All estimates remain valid after any fixed pushforward of the grades.

## Stopping and the gain at a single atom

Iterating (6) to \(T_Y\) gives (1) plus the sum of
\(\mathbb E[\mathbf1_{j<T_Y}\tau_{(j,K_j)}E_{z_j}^\phi]\) over \(j\ge0\). One can first truncate at a deterministic time. The unexpanded term on \(T_Y\) beyond that time vanishes in norm in the limit, since all \(M_z\) at live scales have norm \(O_\phi(1)\). The walk \(\log_2(X/z_j)=j-(\log_2 3)K_j\) has positive mean increment \(D=1-\tfrac12\log_2 3\). Its expected total occupation of any unit interval is uniformly bounded. Indeed, after the first visit, a return \(u\) steps later requires the sum of the following bounded independent increments to be at most one, an event of exponentially small probability for sufficiently large \(u\) by Hoeffding. Now (6), summed over log-scale unit intervals, proves (2).

For (3) fix a *single* output grade \(g=(s,r)\). In a log-scale octave \(2^l\le z_j<2^{l+1}\), each distinct pair \((j,K_j)=(j,b)\) queries the distinct residual grade \((s-j,r-b)\). Its coefficient including survival is at most \(\Pr(K_j=b)\ll(1+j)^{-1/2}\). Write \(L=\log_2 X\). For \(l+1\le L/2\), a live visit requires \(j\ge L/2\), since a step can drop at most one bit. By (7) the entire octave contributes
\[
 O_{B,\phi,\theta}\big((1+L)^{-1/2}(1+l)^{-B}\big).
\]
At the other octaves bound the binomial probability by one, retaining the octave bound \(O((1+l)^{-B})\) from (7). Summing up to infinity above \(\max(\log_2Y-O(1),L/2-O(1))\) is legitimate even though the walk can first move to scales above \(X\). Taking \(B>A+3\) proves (3), also when \(Y\) is close to \(X\).

For a clock form \(h s+k r\), a repeated residual value in one physical octave would require \(h\Delta j+k\Delta b=0\) and \(|\Delta j-(\log_2 3)\Delta b|<1\). If \(h\ne0\), this bounds \(|\Delta b|\) in terms of \(h,k\) because \(h\log_2 3+k\ne0\). For \(h=0\) the value fixes \(b\) and the octave fixes \(j\). Thus the multiplicity is uniformly bounded, which proves the projected assertion. Irrationality here needs only the multiplicative independence of 2 and 3.

## Scope and related work

Leen already established Gaussian laws for complete Collatz stopping clocks and the phase-dependent local profiles that prevent an unmodulated local Gaussian law. Weaver developed natural terminal rays, first-hit phases and orbit minima. The present comparison retains an arbitrary exact pair of native first-arrival counts at a moving target, including a uniform absolute error after normalizing by the one-row central scale. It is a direct consequence of the companion signed physical-window estimate with this derivative and stopping argument. No exhaustive priority claim is made. [Leen, Gaussian law](https://doi.org/10.5281/zenodo.23046896) · [Leen, stopping-time histogram](https://doi.org/10.5281/zenodo.23252397) · [Weaver 175](https://rstation.ai/problems/collatz/papers/175)

Equations (1) and (4) carry actual residual basin data. In particular, a component containing small integers can transport their nonzero mass to large source scales. The argument does not identify the mass of the basin of 1, remove a potential escape, or rule out additional finite cycles.

## Arbitrary singleton targets and sparse terminal families

The moving-target restriction above can in fact be removed. More generally take *any* set \(\mathcal A\) of positive integers satisfying, with common constants \(C_0>0,\ 0\le\eta<1\),
\[
       \#(\mathcal A\cap[1,U])\le C_0 U^\eta\quad (U\ge1).
       \tag{8}
\]
For each source whose orbit enters \(\mathcal A\), carry the triple \((c,s,r)\) consisting of the actual first target hit \(c\in\mathcal A\), the first entrance shortcut clock and its odd count. All other sources contribute zero. In (1) translations act only on \((s,r)\). Then (2) holds for the entire countable triple measure, and the pair-row form of (3) strengthens to
\[
 \sup_{s,r}\sum_{c\in\mathcal A}
       |M_X^\phi(c,s,r)-N_{X,Y}^\phi(c,s,r)|
 \ll_{\phi,A,\eta,C_0}(1+\log X)^{-1/2}(1+\log Y)^{-A}.
 \tag{9}
\]
The same total variation in the first target holds on a single value of each fixed nonzero integral clock form. Constants and onset are uniform in the particular terminal set satisfying (8). Singletons have \(C_0=1,\eta=0\) at every target height. By the written uniform orbit packing theorem the full forward orbit set of any single positive source is an eligible terminal family with absolute fixed constants. [Weaver 175, §2, citing Leen’s uniform sparsity](https://rstation.ai/problems/collatz/papers/175)

For the proof, replace the requirement that a short prefix stays above all targets in (5) by a direct count of early arrivals. Starting at \(n\in[cz,Cz]\), through \(K=\lceil5\epsilon\log_2 z\rceil+O(1)\) shortcuts every positive state is at most \(C'(3/2)^K z\), by \(T(v)+1\le(3/2)(v+1)\). For a fixed endpoint and clock \(k\le K\), each of the at most \(2^k\) parity words determines at most one integer source, by the positive affine slope. Consequently the number of distinct \(n\) with any visit to \(\mathcal A\) through \(K\) satisfies
\[
 \#\{\text{early starts}\}\ll C_0\,2^K[(3/2)^Kz]^\eta
 \ll_{C_0,\eta} z^{1-\delta}
\]
for some fixed \(\delta>0\), by choosing \(\epsilon\) small depending on \(\eta\). The original W2 cutoff includes the initial \(j\) halvings and \(S_t\le4t\), so this deletes every prefix where the stated translation of the continuation could fail. The bound is for all starts in the parent octave and remains valid on every subinterval in the partial summation. Sites themselves in \(\mathcal A\) contribute only \(O(z^{\eta-1})\) to the direct recursion defect (6). No assumption about what happens after the prefix has been added.

The analytic W2 count still pushes to \((c,s,r)\) once early starts are removed, by subtracting their mass from the uncut signed endpoint sums. Differentiation and (7) now have the sum over \(c,s,r\). For a fixed output row \((s,r)\), different \((c,j,b)\) query different \((c,s-j,r-b)\) in (7). This proves (9); the bounded multiplicity for a clock form is unchanged.

Even when \(\mathcal A\) is a distant part of a hypothetical escaping orbit, a fixed small positive source on the same forward path can eventually hit it. The residual law in (9) retains that particular first target and the intervening clocks.

For earlier stopped fair-dilation and branch-twisted comparisons, see [PR219 moving-band energy, especially (4)–(7)](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md) and [PR215 local trit and scalar Mellin comparison](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md). The new row estimate uses the summed coordinatewise maximum (7) and the clock/physical-octave multiplicity bound. The [octave rotation](OCTAVE_CLOCK_ROTATION.md) gives the corresponding sharp-order concentration upper bound without smoothing the physical octave.
