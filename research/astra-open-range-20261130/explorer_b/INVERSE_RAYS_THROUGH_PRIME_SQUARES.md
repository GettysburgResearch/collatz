# A half-dimensional family of actual inverse rays through prime squares

**Source-qualified written theorem.** Fix a positive odd integer \(a\) prime to three. There are uncountably many simple inverse rays of the odd Collatz map from \(a\) that visit infinitely many prime squares. Their normalized real residuals contain a set of Hausdorff dimension \(1/2\). More precisely the dimension is exactly \(1/2\) within the following class. At infinitely many selected odd states \(x=p^2\) the total shortcut clock from \(x\) to \(a\) is \(O(\log x)\) and the remaining normalized residual error is \(x^{-1+o(1)}\) or smaller. The lower construction has error \(O_a(1/x)\). This is a statement about individual infinite rays, with no full-probability claim.

For a finite inverse prefix ending at \(x\), let \(G,T\) be its total odd count and shortcut time. Its normalized real residual is
\[
                   r(x)={3^G x\over 2^T a}.
\]
Every further odd inverse step reduces \(r\) by the positive multiplicative factor \(3w/(3w+1)\), where \(w\) is the added predecessor. Thus \(r\) decreases and has a limit \(r_\infty\). This is the ordinary fixed-root real coordinate \(B_a/a\). On simple rays the reciprocal packing estimate in the earlier work bounds it below by a positive absolute constant; our construction also gives a direct lower bound. [PR222, ordinary real fibre](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md)

## Prime-square predecessors with bounded physical endpoint error

The [uniform prime-square predecessor theorem](../explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) gives absolute \(c,\xi>0\). After reducing \(\xi\), at every sufficiently large \(N\) and odd ternary unit \(y\le N^\xi\) there are at least \(cN/(y\log N)\) distinct primes \(N<p\le2N\) and certified true paths of clock \(t=O(\log N)\), odd count \(k\), such that \(y\) is their first entry into \([1,y]\) and
\[
                         0\le y-3^k2^{-t}p^2\le C                 \tag{1}
\]
with \(C\) absolute. We give the additional endpoint-error verification.

In that proof the terminal parameter fibre has \(Y=N^{1/10+o(1)}\). The square reaches a rectangular arm of height at least \(Y\) with physical affine intercept \(\exp(O(\sqrt{\log N}))\). Hence its ratio of scaled starting value to actual arm state is at least \(1-N^{-1/10+o(1)}\). The fused cylinder has clock \(b=\lfloor\eta\log_2Y\rfloor\), with fixed small \(\eta>0\). All arm states up to this clock are at least \(Y/2^b\). Since the ratio of the scaled starting state to any endpoint is the product of \(3w/(3w+1)\) at the odd departing states, this phase has relative loss at most \(O(b2^b/Y)\). The central inverse word from the common state to \(z\asymp y\) has absolute endpoint intercept \(\beta\le F\), as supplied in PR215. Its relative loss is at most \(F/z\). The remaining fixed adapter satisfies \(2^{e_0}y=3z+1\), with absolute endpoint intercept \(2^{-e_0}\). Multiplying the four ratios and using \(1-\prod(1-d_i)\le\sum d_i\) proves (1), after taking \(\xi<(1-\eta)/10\) with a fixed margin. The number of paths and all-clock bound come from the same certified fibres. [Uniform prime-square fibre clock](PRIME_SQUARE_FIXED_TARGETS.md) · [PR215, bounded-offset exact rows](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)

## Building a separated family of rays

For the initial root one may first follow a fixed simple inverse path to a nonperiodic large \(y_0>4C\), all of whose subsequent inverse nodes will be ternary units. An immediate predecessor of \(a\) among \((2^e a-1)/3\), for sufficiently large legal \(e\), will do: two in three legal exponents give a ternary unit, and at most one distinct predecessor is cyclic. There is then no repeated vertex in a concatenation of the certified inverse segments. More explicitly, every vertex on an inverse ray beyond \(y_0\) has a unique forward orbit to the nonperiodic \(y_0\), so any repeat in such a concatenation would make \(y_0\) periodic. The fixed initial segment only rescales all real limits by a positive constant and adds a fixed clock.

Take any fixed \(K>\max(2,2/\xi)\), and a large initial \(H_0=y_0\). For \(j\ge1\) put \(N_j=\lceil H_{j-1}^{K}\rceil\), \(H_j=N_j^2\). All level \(j-1\) noninitial parents satisfy \(H_{j-1}\le y\le4H_{j-1}\). The exponent choice makes \(y\le N_j^\xi\). At level \(j\) use only the mid-row children of each parent defined as follows. From (1) retain one certified path per prime. Its pair \((k,t)\) lies in a set of \(O((\log N_j)^2)\) values. Choose a largest single pair, which may depend on the parent. Its number of retained children is at least
\[
                     D_j={c_0N_j\over H_{j-1}(\log N_j)^3}.        \tag{2}
\]
For two distinct children of the same parent, their normalized coordinates differ by \(\gg 1/N_j\), uniformly in \(j\). Indeed the child coordinate is \(r(y)3^k2^{-t}p^2/y\). Equation (1) and \(y>2C\) show \(3^k2^{-t}/y\asymp N_j^{-2}\), and the distinct squares differ by at least \(2N_j\). Along every branch \(r(y)\) stays bounded below since its relative decreases are \(O(1/y)\) at each step, and parent heights grow superexponentially in \(j\). The sum of all decreases after a level \(j\) child is \(O(1/H_j)\) uniformly. Thus the entire descendant limits through each child lie in an interval of diameter \(O(1/H_j)\); distinct siblings' limit sets are separated by \(\gg1/N_j\). Taking the initial height large makes these inequalities valid from the outset, and the same separation at level \(j\) holds for children of different parents by their first split at an earlier scale. The sum of the successive segment clocks is \(O_K(\log H_j)\) at the selected child, by geometric growth of \(\log H_j\). This gives the theorem's controlled clocks and residual errors.

Give each retained child equal conditional mass within its parent. The maximum mass \(M_j\) of a level \(j\) cylinder obeys
\[
    M_j\le\prod_{i\le j}D_i^{-1}\le H_j^{-d_K+o(1)},\qquad
                    d_K={K-1\over 2K-1},                            \tag{3}
\]
since \(\log H_j=2K\log H_{j-1}+o(1)\) and \(\log D_j=(K-1)\log H_{j-1}+O_K(\log\log H_{j-1})\).

Here are the intermediate-scale estimates for Hausdorff dimension. Fix \(s<d_K\), and choose \(s'\) strictly between them. For \(H_j^{-1}\le r\le H_{j-1}^{-1}\), any interval of length \(r\) intersects at most one level \(j-1\) limit set for large \(j\), by the separation just proved. When \(r\le1/N_j\) it meets \(O(1)\) children, hence its mass is \(O(M_j)=O(r^s)\). For \(r\ge1/N_j\) its mass is at most
\[
              M_{j-1}\min\{1,C_1 rN_j/D_j\}.
\]
With \(r_*=D_j/(C_1N_j)\asymp 1/[H_{j-1}(\log N_j)^3]\), the ratio of this upper bound to \(r^s\) is maximized at \(r_*\). There it is \(O(H_{j-1}^{-s'} r_*^{-s})=O(1)\). The mass-distribution principle gives dimension at least \(s\). Taking \(s\uparrow d_K\) and then \(K\to\infty\), the union of these actual fixed-root ray limit sets has dimension at least \(1/2\).

## Upper bound and the canonical law

For a fixed clock constant \(D\), each selected \(x=p^2\in[H,2H]\) has \(0\le G\le T\le D\log (2H)\). There are \(O(\sqrt H(\log H)^2)\) possible triples \((p,G,T)\), including all repetitions from different rays. For any fixed \(\epsilon>0\), each possible normalized limit in question belongs infinitely often to one of the corresponding intervals of radius \(H^{-1+\epsilon}\) about \(3^Gp^2/(2^T a)\). Summing their \(s\)-powers over dyadic \(H\) converges when \(s(1-\epsilon)>1/2\). Take a countable union over clock constants and let \(\epsilon\downarrow0\). This proves the matching upper dimension. This counting upper also holds for all integer squares, without primality.

The canonical root law is diffuse on sets of dimension strictly below one in this coordinate, by its PR222 Hausdorff-gauge bound. At canonical-almost every ray its physical formula \(x=B_a2^T3^{-G}+O((G+2)^{C_\omega})\) and positive linear log-height drift give \(T=O_\omega(\log x)\) and \(|r(x)-r_\infty|\le x^{-1+o(1)}\). Thus almost every such ray visits only finitely many squares, although the explicit exceptional prime-square recurrent limit set has dimension \(1/2\). The unconditional existence and dimension proofs above are source-qualified written mathematics. No local formalization or conclusion on the number of forward components is asserted. [PR222, ordinary stationary rays](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_STATIONARY_RAYS.md) · [PR222, inverse-shell fluctuations](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md)
