# A uniform polynomial bound for a prime predecessor and a prime-square predecessor

**Source-qualified written theorem.** There are absolute \(c,\xi,\gamma>0,N_0\) such that for every \(N\ge N_0\), every positive \(y\le N^\xi\) prime to three, and every odd \(a\le N^\gamma\),
\[
\begin{split}
 \#\{N<p\le2N:\ p\ {\rm prime},\ \exists j,\ T^j(ap)=y\}
                      &\ge {cN\over y\log N},\\
 \#\{N<p\le2N:\ p\ {\rm prime},\ \exists j,\ T^j(p^2)=y\}
                      &\ge {cN\over y\log N}.                         \tag{1}
\end{split}
\]
In particular the least prime predecessor of every such \(y\) and the least prime parameter of a prime-square predecessor are each \(O((1+y)^{1/\xi})\). The prime-square starting integer is bounded by the square of this quantity. Numerical values of the constants are not computed. Ordinary RH and Dirichlet GRH are not hypotheses.

The fixed-mark conclusions in [ordinary linear prime predecessors](LINEAR_PRIME_PREDECESSORS.md) and [prime-square fixed targets](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) permit a mark-dependent convergence onset. To allow \(y\) itself to grow with the prime octave we instead use the earlier uniform pointwise inverse-word floor on the actual common endpoint of each fused cylinder.

**Priority and verification.** [Freelan, Paper 209, §7](https://rstation.ai/problems/collatz/papers/209) poses the prime-ancestor question for each fixed odd ternary unit. [Paper 233, §§2–3](https://rstation.ai/problems/collatz/papers/233) supplies many prime ancestors under ordinary RH and a polynomial prime-parameter bound for a growing *multiplier* at fixed destinations. At a growing target its absolute comparison error need not be smaller than its reciprocal-target floor. The PR215 pin below supplies the decisive pointwise inverse-word counts for integer sources. The present manuscript combines that floor with uniformly controlled linear and prime-square fibres to get the moving-target polynomial heights in (1). Independent searches by Explorers A and C found no earlier matching quantitative least-prime-ancestor theorem in the fetched repository history. Explorer A and the coordinator separately reconstructed the arguments in this note. The analytic statements have not been replayed in a local formal kernel.

## A short multiplicative window for the uniform predecessor floor

Write \(U\) for the odd-to-odd map. There are absolute \(c_1,\theta>0,C\) such that if \(3\nmid y,\ Z/y\ge C\) and \(q\le (Z/y)^\theta\) is odd, then for every \(r\bmod q\)
\[
 \#\{1.05Z<x<1.95Z:\ x\ {\rm odd},\ x\equiv r\bmod q,\
                         T^j x=y\ {\rm for\ some}\ j\}
                 \ \ge c_1 Z/(yq).                                    \tag{2}
\]
The actual pointwise fixed-total input and the central-depth summation for initial segments were proved in [PR215, (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md). We keep a positive fraction of its depths to put the actual ancestors away from the octave boundaries. Only its pure ternary modulus case is needed below.

Let \(F\) be the absolute bound on positive real offsets in that floor. Choose an odd nonperiodic ternary unit \(z\) satisfying \(4F\le z\le C_0 y\) and reaching \(y\). For this choose several exponents \(e\) of the legal parity in a fixed sufficiently large absolute interval and form \(z_e=(2^e y-1)/3\). Of three consecutive choices of that parity two give ternary units since incrementing \(e\) by two sends the candidate to \(4z_e+1\). Every one has common odd successor equal to the odd part of \(y\). At most one can be cyclic. Its shortcut path runs from \(2^{e-1}y\) through \(y\), including when \(y\) is even. The fixed lower exponent can ensure \(z\ge4F\).

Put \(L_0=\log_2(2Z/z)\), \(b_*=L_0/(2-\log_2 3)\). For all \(b\) within a sufficiently small fixed multiple of \(\sqrt{b_*}\) of \(b_*\), the total
\[
 s_b=\lfloor L_0+b\log_2 3\rfloor
\]
is central, \(|s_b-2b|\le\sqrt b\). Retain those \(b\) for which \(\{L_0+b\log_2 3\}\in[1/8,3/8]\). This leaves \(\gg\sqrt{b_*}\) choices for all sufficiently large \(Z/y\), uniformly in \(L_0\): the irrational rotation by \(\log_2 3\) visits each fixed interval with its length as limiting frequency, uniformly in the starting phase. This also follows by applying the geometric series to each fixed nonconstant Fourier mode and sandwiching its indicator by continuous functions.

Write \(q=3^k Q,\ (Q,6)=1\). Take \(\theta\) so small that \(k+\log Q\le\delta b\) throughout the window, where \(\delta\) is the constant of the cited floor. At each \(b\), (4)–(5) supply at least \(c\,2^{s_b}/(3^b q\sqrt b)\) distinct actual odd ancestors of \(z\), in class \(r\bmod q\), with offset \(0\le\beta\le F\). The required offset class before division is \(z-3^b2^{-s_b}r\bmod 3^bq\), a unit on the ternary coordinate. Their exact physical values are
\[
 x=2^{s_b}(z-\beta)/3^b
    =2Z\,2^{-\{L_0+b\log_2 3\}}\,(1-\beta/z).
\]
Their range is contained in \([2^{5/8}(3/4)Z,\,2^{7/8}Z]\subset(1.05Z,1.95Z)\). The count in a slice is \(\gg Z/(y q\sqrt{b_*})\). No two different odd depths can count an identical source, since that would make \(z\) periodic. Summing the retained depths proves (2), increasing \(C\) for the uniform depth onset.

## Uniform supply of all arms for one moving target

Fix a rectangle width \(A>0\). There are fixed \(\lambda,c_A>0\) such that for every sufficiently large \(Y\) and every \(y\le Y^\lambda\) prime to three, at least \(c_A Y/y\) of the integers \(v\in[Y,2Y)\) have
\[
   \text{every }3^e v+d,\quad 0\le e\le A\sqrt{\log Y},\quad
                    0\le d\le\exp(A\sqrt{\log Y}),
       \quad\text{eventually visiting }y.                             \tag{3}
\]
All indices are integers. By the [all-arm fusion theorem, (3)](../explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md) there is a fixed positive fraction \(p(A,\eta)\) of all \(b\)-bit Haar prefixes that certify actual common-state and effective-grade fusion by \(b=\lfloor\eta\log_2Y\rfloor\), for any fixed \(0<\eta<1\) and all sufficiently large \(Y\). This is an assertion about finite columns with no target mark. Fix one successful prefix \(v=u+2^b w\). The common endpoint is \(q w+c\), \(q=3^g\le3^b\), \(c=T^b(u)\), and \(0\le c/q<2\). Put \(W=Y/2^b,\ Z=qW\). Positive odd integers in (2), in the residue \(c\bmod q\), decode into our original \([Y,2Y)\) after adjusting \(w\) for the bounded \(c/q\) and \(u/2^b\). The cropped physical octave in (2) leaves ample room at both ends for \(W\to\infty\).

Choose, for example, fixed \(0<\lambda<1/4\), then take \(\eta>0\) sufficiently small that \(\eta\log_2 3<\theta(1-\eta-\lambda)\). Since \(Z/y\ge Y^{1-\eta-\lambda}\), every cylinder meets (2)'s modulus and onset tests. Thus it contains \(\gg Z/(yq)=W/y\) suitable lifts. Each arm physically reaches the common endpoint, so a later hit of \(y\) by the endpoint certifies the arm's true hit with no boundary condition. Summing over \(\gg_A 2^b\) successful prefixes proves (3). The dependence of the fusion lower bound on the fixed rectangle and clock is permitted; none of these choices depend on \(y\).

## Prime parameters

For linear \(ap\), fix the contamination tolerance \(\delta\) used for unrestricted primes in [the linear sieve proof](LINEAR_PRIME_PREDECESSORS.md), and fix all constants of its linear real-fibre construction at \(\kappa=9/10\). At \(X=aN\) its terminal base ranges over \([Y,2Y)\), with \(Y=X^{1/10+o(1)}\); the implicit \(o(1)\) is uniform for this fixed construction. Each good trajectory in its real fibre actually arrives at a site in the complete rectangular family based on \(v\). Substitute (3) for the fixed-mark positive supply. Choosing \(\xi>0\) sufficiently small ensures \(y\le Y^\lambda\) for every allowed \(a\), uniformly. The at most two clipped terminal cells are negligible on the \(Y/y\) scale. We obtain \(\gg X/y\) length in locally near-pure intervals. More explicitly, the [maximal-inequality argument for simultaneous lengths](POWER_LENGTH_INTERVALS_AND_COMPONENTS.md) discards only a fixed fraction of each selected cell, leaving \(\gg X/y\) centers all of whose shorter test windows have contamination \(\le\delta\). Partition into length-\(\lfloor X^{9/10}\rfloor\) cells as in the prime proof; the final partial cell is negligible after also taking \(\xi<1/10\). The early-height condition in the local progression comparison for \(f_y=1_{\{\mathrm{visits}\ y\}}\) is uniform, since the early states from these cells exceed \(X/2^{(\log_2 H)/4}\gg y\). The local Selberg bound for the bad fraction, the prime lower count per selected cell and its onset are consequently uniform in \(y\). Every such cell contributes \(\gg H/(a\log N)\) primes. This proves the first line of (1).

For \(p^2\), the [uniform prime-square fibre clock, (2)](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) supplies a fixed positive fraction of the actual primes in every full terminal cell whose square reaches a site of that cell's complete rectangle. Its constants are independent of the target, and its base scale is again \(Y=N^{1/10+o(1)}\). At least \(c_A Y/y\) cells are favorable by (3). Remove at most two clipped cells and sum their uniform prime counts \(\gg N/(Y\log N)\). This gives the second line after taking the smaller permissible \(\xi\).

Finally take \(N\) to be an integer at least \(\max(N_0,(1+y)^{1/\xi})\) and within one of that quantity. The positive lower bounds imply existence of both types of prime parameter. This uses the pointwise moving-target floor, not a rate assumption on the unknown ordinary basin densities.

## A near-typical common clock for the supplied prime predecessors

The same lower bounds in (1) hold with the additional requirements
\[
 \left|j-\frac{\log(x/y)}{\nu}\right|\le C\sqrt{\log x},\qquad
 \left|Q_j(x)-j/2\right|\le C\sqrt{\log x},\qquad
 \nu=\log2-\tfrac12\log3,                                             \tag{4}
\]
at a certified visit to \(y\), where \(x=ap\) or \(p^2\), and \(Q_j\) counts the shortcut odd departures through that date. All constants are absolute in the indicated range. This gives a finite running-time condition on the actual primes with a square-root-width clock window. For a nonperiodic \(y\) that visit is necessarily the first.

Indeed, for the fixed successful-prefix probability \(p(A,\eta)>0\), select also \(|g-b/2|\le C_A\sqrt b\) on the reference arm \(v\), increasing \(C_A\) until its fair binomial tail costs less than half the successful mass. Neither condition depends on the target. On the prefix the rectangle supplies literal common state and equal *effective* grade. Thus for an arm \(3^e v+d\) its actual additional odd count is \(g-e\), with \(e=O(\sqrt{\log Y})\). Write \(h\) for the depth denoted by \(b\) in the proof of (2), and \(s_h\) for its total shortcut clock. By its central choice,
\[
       s_h=\frac{\log(Z/z)}{\nu}+O(\sqrt{\log(Z/z)}+1),
       \qquad h=s_h/2+O(\sqrt{s_h}+1).
\]
This follows by inserting the definition of \(h_*\) into \(s_h=2h_*+O(\sqrt{h_*}+1)\); the factor 2 in \(2Z/z\) costs \(O(1)\). The full clock from the original source is
\[
          j=t+b+s_h+e_0,
\]
where the fixed-range exponent \(e_0\) supplies \(z=(2^{e_0}y-1)/3\) and the path \(z\to y\) takes exactly \(e_0\) shortcuts and one odd departure. Put \(X_0=aN\) or \(N^2\) in the two cases. The terminal scale obeys \(\log Y=\log X_0-\nu t+O(\sqrt{\log X_0})\). Since \(Z=3^gY/2^b\) and \(z\asymp y\),
\[
      \log(Z/z)=\log(X_0/y)-\nu(t+b)+O(\sqrt{\log X_0}).
\]
This proves the first part of (4) on these cells, using \(\log x=\log X_0+O(1)\). Its odd count is \(Q_t(x)+(g-e)+h+1\) and each summand has the required error relative to its own clock's half. The uniform fibre clocks give \(Q_t(x)=t/2+O(\sqrt{\log X_0})\).

For the linear-case prime sieve one may use a common test on the entire octave by placing the clock center at \(\log(X_0/y)/\nu\) and enlarging the absolute constant for the bounded endpoint variation afterwards. Throughout the range this window starts above \(\lfloor(\log_2 H)/4\rfloor\). Whether \(y\) appears with the required clock and grade in that window is a deterministic test on the complete state and grade at the latter date. Thus the very same two-sided local comparison and complementary Selberg sieve hold for this predicate. The square argument uses the prime proportion already inside the selected fibres.

In particular let \(F(x)\) be the decidable test for hitting 1 by \(5(\lfloor\log_2 x\rfloor+1)\) shortcuts used in [Paper 233](https://rstation.ai/problems/collatz/papers/233). Since \(\log2/\nu<4.82<5\), (4) at \(y=1\) implies \(F(x)=1\) for all the supplied sources at sufficiently large scale. If there is any nonconvergent component, the [semiprime summation](LINEAR_PRIME_PREDECESSORS.md) applied to its positive supply of prime smaller factors and to these fast \(ap\) products gives a positive lower fraction of *decidable* mismatches \(F(p)=0,\ F(pq)=1\) among all squarefree semiprimes \(p<q\) in each large octave, without RH. Conversely, under full convergence Leen's ordinary stopping-clock law, as cited in [Paper 233, §4](https://rstation.ai/problems/collatz/papers/233), makes the proportion among integers that miss the common deadline \(5\lfloor\log_2 X\rfloor\) tend to zero in every octave. Use the local odd-modulus comparison and the complementary upper Selberg sieve of the linear proof on this *whole octave*, with \(a=1,H=X\): if any future test has ordinary fraction \(h_X\), its prime count is \(O((h_X+o(1))X/\log X)\). The proof is exactly the two-sided class substitution through level \(X^{c_{12}}\) and the square-weight expansion, and allows the moving common-deadline test because early states stay above one. Thus the primes with \(F(p)=0\) have relative octave density tending to zero and reciprocal sum \(o(\log\log Z)\) through \(Z\). In a semiprime octave, summing for \(p\le X^{1/3}\) with the prime upper count \(O(X/(p\log X))\) gives negligible fraction. The range \(X^{1/3}<p\le\sqrt{2X}\) costs \(O(X/\log X)\) in total: a larger prime has height at least constant times \(\sqrt X\), and the corresponding smaller-prime reciprocal sum is bounded. Consequently the zero-liminf mismatch criterion for the *finite computable test* is equivalent to full convergence. The limiting numerical mismatch probability for a nontrivial component is not determined here.

Moreover the certified visit in (4) may be required to be the **first entry into \([1,y]\)**, also for periodic \(y\). Enlarge the fixed lower exponent in choosing \(z\) so that \(z\ge(3F+1)y+F\) and still \(z\asymp y\). For every counted outward word write \(S_i\) for its first \(i\) exponents' sum and \(\beta_i\) for the partial offset. Nonnegativity gives \(\beta_i\le F\) and, for \(i\ge1\), its final summand \(3^{i-1}2^{-S_i}\le F\). Every corresponding intermediate actual state satisfies
\[
      \frac{2^{S_i}}{3^i}(z-\beta_i)\ \ge\ (z-F)/(3F)\ >y.
\]
The final \(z\to y\) prefix runs along \(2^{e_0-1}y,\ldots,2y,y\). Before the word segment every rectangle arm remains above \(y\) through the \(b\)-bit fusion by \(T^j x\ge x2^{-j}\), since it starts at least \(Y\) and \(Y/2^b\gg y\). The preceding physical source segment stays above \(X_0^{1/20+o(1)}\gg y\) by its uniform grade control (the terminal power is \(X_0^{1/10+o(1)}\) for linear inputs and \(N^{1/10+o(1)}=X_0^{1/20+o(1)}\) for prime squares). Before the local sieve comparison date the entire source interval also lies above \(y\); first-entry validation after that date is a test of the complete state and grade there. Thus the same sieve preserves the first-entry assertion. In particular if \(y\) is a minimum of its whole subsequent trajectory, its supplied prime or prime-square sources have whole-orbit minimum exactly \(y\). Their lower fraction remains of order \(1/y\), compatible with the known small positive power upper tail of the ordinary minimum.
