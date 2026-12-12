# Adjacent integers whose trajectories cannot meet with both clocks close

**Proposed theorem using external inputs.** For the positive shortcut map T, write \(Q_s(x)\) for the number of odd departures in s steps and \(L(x,s)=s-2Q_s(x)\). Call the directed pair \(x,x+1\) bad at B if
\[
         T^s x=T^t(x+1)\quad\Longrightarrow\quad
                      L(x,s)-L(x+1,t)>B                         \tag{1}
\]
for **every** \(s,t\ge0\). This includes disjoint trajectories. A bad pair cannot meet with both the time and odd-count differences at most \(B/3\) in absolute value. Let \(P_m(B)\) be the proportion of even x in \([2^m,2^{m+1})\) satisfying (1).

There are constants \(b,c,C>0\) such that for every fixed real \(0<a\le1\), all sufficiently large k depending on a, and \(d=\lfloor a\sqrt k\rfloor\),
\[
   \frac{c}{\sqrt k}\ \le\
          \frac1d\sum_{j=1}^d P_{k+j}(b\sqrt k)
       \ \le\ \frac1d\sum_{j=1}^d P_{k+j}(0)
       \ \le\ \frac{C}{\sqrt k}.                                \tag{2}
\]
In a positive fraction of the octaves of every such window, a fraction \(\gg 1/\sqrt m\) of even starts are bad at a constant times \(\sqrt m\). This matches the upper order from finite-time counted synchronization despite allowing **arbitrarily late meetings, unequal times and growing clock errors**. The assertion in (2) is averaged over octaves.

For every sufficiently large m, at least \(2^{m-O(\sqrt m)}\) adjacent pairs in \([2^m,2^{m+1})\), now allowing either parity on the left, are bad at
\[
             c'\frac{\sqrt{\log m}}{1+\log\log m}                 \tag{3}
\]
for an absolute \(c'>0\). Even if Collatz holds, many pairs necessarily have large mismatch. Neither result proves the existence of disjoint forward orbits.

## Inputs

* Use [Leen's fixed-target Gaussian law](https://doi.org/10.5281/zenodo.23269488) as stated in [Paper 322, equation (5)](https://rstation.ai/problems/collatz/papers/322) with modulus one. Put \(\gamma=\log_2 3,\ \kappa=(1-\gamma/2)^{-1},\ s_*=(\gamma/2)\kappa^{3/2}\). On octave m the fraction first reaching 1 by \(\kappa m+u s_*\sqrt m\) tends to \(h\Phi(u)\) for each fixed real u. The eventual hitting fraction tends to h. Here \(\Phi\) is the standard normal distribution function. We use \(h>0\), by [Mazur's positive lower density theorem](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/). We do not set h to one.
* Use the [counted pair estimate](https://doi.org/10.5281/zenodo.23268755) from [TUBES](TUBES.md). Among all residues modulo \(2^m\), all but a fraction \(O(1/\sqrt m)\) agree with their right neighbor in both state and odd count by time m. At most twice this fraction of even starts can fail. Such agreement gives a meeting of zero lag, hence \(P_m(0)\ll 1/\sqrt m\) on every octave. See also [Weaver, Paper 124](https://rstation.ai/problems/collatz/papers/124).
* The elementary uniform reciprocal sum on simple paths is in [TUBES, equation (4)](TUBES.md). The second result also uses that note's quantitative neighborhood estimate and a finite irrationality measure for \(\gamma\).

The [Lean proof of the finite telescope](Jumps.lean) is independent of the external inputs. The lower bound compares the change under exact doubling with the terminal clock distribution.

## A score unaffected by laps

On starts reaching 1 set \(R(x)=L(x,s)\) at any visit to 1. This is independent of the visit because each lap adds two steps and one odd departure. We have \(R(2x)=1+R(x)\). Whenever the first arm reaches 1 and the arms meet, the second reaches 1 as well, and
\[
       R(x)-R(y)=L(x,s)-L(y,t)\qquad(T^s x=T^t y).               \tag{4}
\]
Extend the common tail to 1, even if the meeting is after first arrival. At a first hit from octave m, summing the shortcut equations in logarithms gives
\[
       s=m+\gamma Q_s(x)+O(1),\qquad
       R(x)=(1-2/\gamma)s+(2/\gamma)m+O(1).
\]
The error is bounded uniformly by simplicity before the first hit and the reciprocal estimate. The coefficient of m cancels after centering s at \(\kappa m\), and \((2/\gamma-1)s_*=\sqrt\kappa\). Thus \(R(x)/\sqrt m\) on these starts has limiting subprobability distribution \(h\,{\cal N}(0,\kappa)\), with normalization by the whole octave.

## Moving a clipped score through a binary tree

For an integer \(W\ge1\) let \(V_j(x)\) be \(R(x)-j\) clipped to \([0,W]\) for starts reaching 1 and zero otherwise. We have \(V_{j+1}(2x)=V_j(x)\). For any integer \(B\ge0\),
\[
 V_j(x)-V_{j+1}(2x+1)
     \le B\,{\bf1}_{2x\ {\rm bad\ at}\ 0}
               + W\,{\bf1}_{2x\ {\rm bad\ at}\ B}.                \tag{5}
\]
If there is a meeting with lag at most zero, (4) and monotonicity suffice when the left arm reaches 1, and a zero left score suffices otherwise. With lag at most B, use the Lipschitz bound. With no such meeting use the trivial bound W.

Let \(M_j\) be the average of \(V_j\) on octave \(k+j\). Averaging (5) with the even-child identity and summing gives
\[
     2(M_0-M_d)\le
         B\sum_{j=1}^d P_{k+j}(0)+W\sum_{j=1}^d P_{k+j}(B).      \tag{6}
\]
Apply the Lean theorem Jumps.telescope with the initial argument and count both \(2^k\), initial clipping shift zero, then divide by \(2^{k+d}\). Each term of the bill has the parent normalization with factor \(1/2\).

Take \(W=\lfloor\sqrt k\rfloor,\ d=\lfloor a\sqrt k\rfloor\) and \(Z\sim{\cal N}(0,\kappa)\). Write \(\psi(z)=\min(1,\max(0,z))\). By the terminal law and bounded continuous testing,
\[
 \frac{M_0-M_d}{W}\longrightarrow
             h\,\mathbb E(\psi(Z)-\psi(Z-a))\ \ge\ c_0 a,
 \qquad c_0=\tfrac h2\Pr(1/2\le Z\le1)>0 .
\]
Indeed the integrand on that interval is at least \(a/2\). Missing starts contribute zero to both averages. By the upper estimate, \(\sum P_{k+j}(0)\le C a\). Taking \(B=\lfloor b\sqrt k\rfloor\) with \(2bC<c_0/2\) gives \(\sum P_{k+j}(B)\ge c_0a/2\) for large k. Integrality permits threshold \(b\sqrt k\). This proves (2). A positive fraction of the summands exceed half the stated lower average bound since every summand is at most \(C/\sqrt k\).

## A jump in every large octave

For any large m take \(k=m-\lfloor\sqrt m\rfloor,\ d=m-k\), so \(d/\sqrt k\to1\). This gives the same positive limiting drop as at \(a=1\). Choose a uniform point of octave m and let x be its ancestor in octave k obtained by d halvings rounded down. Each x has \(2^d\) descendants in the integer block
\[
                       [2^d x, 2^d (x+1)).
\]
The left end has score \(V_d(2^d x)=V_0(x)\). Since the mean drop to the selected descendant is \(\gg W\) and every drop is at most W, a positive fraction of the disjoint blocks contain a point y whose score is below that of the left end by at least \(c_1 W\) for some \(c_1>0\).

In each such block start at its left end z and walk to y by unit increments. If any point fails to reach 1, the first such transition satisfies (1) for every B by (4). Otherwise \(R(z)-R(y)\ge c_1 W\). Write \(q(v)\) for the odd count to the first visit to 1. For these starts,
\[
          R(v)=\log_2 v-(2-\gamma)q(v)+C(v),\qquad
          C(v)=\sum_{\text{odd departures }w}
                            \log_2(1+1/(3w)).
\]
Thus \(q(y)-q(z)\gg\sqrt m\). Moreover the phases \(-\gamma q(v)\bmod1\) all lie in one translate of the \(O(2^{-k})\)-neighborhood of a single compact set K. Indeed \(\log_2 v\) changes by \(O(2^{-k})\) across this block, and \(C(v)\) lies in K, the image of the fixed-target correction set from [TUBES](TUBES.md) at 1 under \(r\mapsto-\log_2(1-r)\). The map is Lipschitz on that set by the reciprocal bound. Its t-neighborhood has length \(O((1+\log J)/\sqrt J)\) for \(J=\log(1/t)\), including after projection to the circle.

Every interval of N possible grades, \(N\asymp\sqrt m\), has at most
\[
                 O\left(N\frac{1+\log\log N}{\sqrt{\log N}}\right)
\]
grades whose phase lies in this translated neighborhood. Choose a reduced Dirichlet approximation \(p/q\) to \(\gamma\) with \(q\le N\) and \(|\gamma-p/q|\le 1/(qN)\). A finite irrationality measure gives \(q\gg N^\delta\) for fixed \(\delta>0\). For instance [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11) suffices. Split the interval into blocks of length q, extending the last one. On each block the phases are within \(1/N\) of a translated grid of mesh \(1/q\). Charge each occupied grid point its disjoint cell and use the neighborhood bound at radius \(4/q\). There are at most \(2N/q\) blocks. This proves the estimate uniformly in the translate.

Take N a fixed small multiple of \(\sqrt m\), rounded down, strictly inside the interval from \(q(z)\) to \(q(y)\). The count leaves a consecutive gap of length \(\gg \sqrt{\log m}/(1+\log\log m)\) among the possible grades. Some **upward** grade jump along the walk must cross that gap, regardless of any intervening decreases. The exact formula for R forces the corresponding downward jump of R to exceed (3) after reducing the constant, since \(2-\gamma>0\) and C is bounded. Apply (4). The disjoint blocks give at least \(2^{k-O(1)}\) distinct bad pairs.

## Verification boundary

Lean checks lap independence, the meeting identity, the edge inequality and its sum on a finite binary tree of consecutive positive roots. The Gaussian and synchronization inputs, the passage to asymptotics and the gap estimate are written mathematics. The second estimate is weaker in frequency than the first but applies on every sufficiently large octave. A large mismatch can occur between trajectories that both converge.
