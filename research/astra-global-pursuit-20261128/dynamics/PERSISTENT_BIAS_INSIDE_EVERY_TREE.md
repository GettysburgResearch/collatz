# Deterministic initial inverse strings within every positive precursor tree

Fix any positive odd ternary unit \(a\), and use its actual canonical inverse probability \(P_a\), with successive states \(X_i\). The following realizes a long, nearly deterministic initial outward segment inside the ordinary precursor tree of even a single known terminating root, for example \(a=5\).

For every \(0<\theta<1\) there are absolute positive \(c_\theta,C_\theta\) such that for every sufficiently large \(m\), infinitely many \(y\in\operatorname{Anc}(a)\), \(y\equiv-1\bmod 3^m\), satisfy
\[
 P_y(e_1=\cdots=e_{\lfloor\theta m\rfloor}=1)
                  \ \ge\ 1-C_\theta e^{-c_\theta m}.                   \tag{1}
\]
They occur with lower asymptotic frequency \(\gg 2^{-m}\) along \(P_a\)-almost every actual inverse ray, for each such fixed \(m\), simultaneously. In particular there are \(\gg 2^{-m}\log Y\) distinct such ordinary predecessors below \(Y\) for all sufficiently large \(Y\), where the onset can depend on \(a,m\). At each selected \(y\), uniform counting in every sufficiently large central exact clock row gives the same bound up to an arbitrarily small additional error. None of the assertions sets an onset for the terminal clock uniformly over these selected targets.

## A conditional empirical identity for actual transition probabilities

For any fixed finite ternary residue condition \(C\) and any bounded function \(f\) of the next \(d\) gaps, let \(P_x f\) denote its expectation on the actual canonical continuation from the specified positive unit \(x\). Along \(P_a\)-almost every ray, for any such fixed test,
\[
 \lim_{I\to\infty}\frac1I\sum_{i<I}\mathbf1_C(X_i)P_{X_i} f
        =\mathbb E_{\mathrm{iid}}\!\left[\mathbf1_C(R_3)f\right],      \tag{2}
\]
where iid gaps have probabilities \(2^{-e}\), and \(R_3=\sum_{j\ge1}3^{j-1}2^{-S_j}\) in \(\mathbb Z_3\) is their ternary offset. The finite-gap empirical laws at each ordinary unit are in [ORDINARY_INVERSE_SHELLS.md](ORDINARY_INVERSE_SHELLS.md); the joint coordinate identity is in [ORDINARY_STATIONARY_RAYS.md](ORDINARY_STATIONARY_RAYS.md). Here the left side uses the **whole actual positive continuation law at its current state**, so the test no longer requires observing a future realization.

Indeed \(X_i\bmod 3^h\) is read from the next \(h\) gaps of the realized ray by affine congruence. The empirical frequency law of the next \(\max(d,h)\) gaps therefore gives the right-hand side with \(f\) evaluated on those realized gaps. Countable-alphabet word frequencies imply convergence for any fixed bounded test by tightness, since the limiting word probabilities sum to one. To replace this observed \(f\) by \(P_{X_i}f\), subtract its conditional expectation given the history through \(i\). Multiply by its history-measurable indicator \(\mathbf1_C(X_i)\), and separate \(i\) into its \(d\) residue classes modulo \(d\) for \(d\ge1\). In each class the resulting differences are bounded martingale differences on disjoint blocks. Their Cesàro averages tend to zero almost surely, for instance by the exponential martingale inequality. The zero-length case is immediate. A countable family of tests has a common full-probability set.

## The signed fixed point as a conditional comparison

Take \(C=(-1\bmod 3^m)\). Write \(W_m(-1)\) for the total unnormalized gain of all legal signed inverse words of length \(m\) there. The iid probability of \(C\) is \(3^{-m}W_m(-1)\). The all-one word has gain \((3/2)^m\). At signed \(-1\), any other word makes \(l\) complete one-gap laps before its departure. Its remainder is a first-hit path into \(-1\), of bounded total gain at each depth by [PR 221, rational first-hit estimate](https://github.com/GettysburgResearch/collatz/blob/96b55be5efe90dfdae0892a2e49de6b287ae8b8b/research/astra-nine-hour-resolution-20261128/analysis/RATIONAL_ENVELOPE_CLASSIFICATION.md). Thus
\[
 (3/2)^m\le W_m(-1)\ll (3/2)^m,\qquad
 W_m(-1;\ l<\lfloor\theta m\rfloor)\ll(3/2)^{\theta m}.
\]
Consequently \(C\) itself occurs along each typical ordinary inverse ray with limiting frequency \(\asymp 2^{-m}\). By (2), conditioned on its occurrences the time average of \(P_{X_i}(l<\lfloor\theta m\rfloor)\) is \(O((3/2)^{-(1-\theta)m})\). Markov's inequality at its square-root threshold gives (1) on all but an exponentially small relative upper frequency of these occurrences. A positive canonical ray is eventually simple, including after its almost-sure exit from a periodic root's cycle. The inverse-ray growth law \(\log X_i/i\to\log(4/3)\) yields the counting assertion.

Finally for fixed positive \(y\), each fixed prefix's probability in a central exact row converges to its canonical probability by [PR 195's fixed-root local limit](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md), by dividing shifted and unshifted counts. The requested initial all-one string is a single such prefix. This realizes the bias at arbitrarily deep terminal conditioning as well. Compare [the explicit positive arithmetic progression at depth \(N\)](MOVING_EXACT_CLOCK_BRIDGES.md). The high roots constructed in (1) lie upstream of the same fixed \(a\), and their forced strings terminate at varying physical predecessors. The fixed bounded origin at the far end of a putative escape trunk is a different condition.
