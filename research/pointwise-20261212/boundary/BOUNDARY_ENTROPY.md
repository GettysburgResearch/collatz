# The full collision-free language of dyadic boundaries has zero entropy

**Proposed written theorem.** The number of length \(n\) words passing the finite test below is \(2^{o(n)}\). This is a uniform bound even before choosing a positive integer, an invariant coloring or any infinite continuation. It implies zero subword entropy for every persistent boundary address and zero upper box dimension for the full set of permitted fractional addresses. [BoundaryCollision.lean](BoundaryCollision.lean) formalizes the affine calculation and its necessity for true boundaries. The entropy proof below is on paper.

The boundary construction and earlier strict improvement on the dimension bound \(1/2\) are from [PR 221](https://github.com/GettysburgResearch/collatz/blob/f8602319553c29b7ed11d180369f7ef381fb0c5e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md). Comparing different levels and using fusion along powers of three have precedents in [Rational persistent boundaries](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md). Here the main new step is an encoding argument using a common cut, including cuts *before* the word being encoded.

## 1. A finite test

Use the shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\). Let \(Q_t(y)\) count odd departures during the first \(t\) steps from \(y\). The first \(t\) parities depend only on \(y\bmod 2^t\), and
\[
 T^t(2^t z+y)=3^{Q_t(y)}z+T^t y.                                      \tag{1}
\]
These facts hold also in \(\mathbb Z_2\), by induction.

For a binary word \(w\), cut \(k\) and position \(i\ge k\), let \(P_{k,i}\) be the integer written by the bits \(w_k,\ldots,w_{i-1}\) in the usual order, with empty value zero. Define the two integers
\[
 q_{k,i}=1+Q_{i-k}(3P_{k,i}+2),\qquad
 b_{k,i}=T^{i-k}(3P_{k,i}+2).
\]
The word passes the test if for every \(k\le i,j\) in the word,
\[
 (q_{k,i},b_{k,i})=(q_{k,j},b_{k,j})\quad\Longrightarrow\quad w_i=w_j.     \tag{2}
\]
Write \(\mathcal L_n\) for the passing length \(n\) words. Every contiguous factor passes as well.

For \(f:\mathbb N_{>0}\to\{0,1\}\) with \(f(Tx)=f(x)\), orient an unlike pair by complementing \(f\) if necessary so \(f(x_0)=1\), \(f(x_0+1)=0\). Set
\[
 w_i=f(3x_i+2),\qquad x_{i+1}=2x_i+w_i.
\]
The midpoint \(2x_i+1\) has color \(w_i\), so each pair \(x_i,x_i+1\) retains its orientation. By (1),
\[
 T^{i-k}(3x_i+2)=3^{q_{k,i}}x_k+b_{k,i}.
\]
Thus equality in (2) forces equal colors. This conclusion even holds for the indicated recursion without the unlike-pair assumption.

## 2. Reduction to a stationary law

Suppose \(\limsup n^{-1}\log_2|\mathcal L_n|=h_*>0\). Choose a uniform passing word along a subsequence realizing this limit, pad by zeros on both sides, and average its law over shifts centering the origin at its \(n\) positions. A weak subsequential limit is stationary on two-sided sequences and supported on words passing every internal test. Its entropy rate is at least \(h_*\). Indeed, for a fixed length \(m\), decompose the original word into disjoint length \(m\) blocks with two incomplete ends, for each of the \(m\) possible phases. Subadditivity, summing over phases, and concavity give
\[
 m\log_2|\mathcal L_n|\le n H_{\mathrm{averaged}}(w_0,\ldots,w_{m-1})+2m^2.
\]
Pass to the limit and then let \(m\) grow. By ergodic decomposition and affinity of entropy rate there is a stationary ergodic law of positive entropy supported on the testing condition. Fix such a law and use base-two entropy throughout.

At the cut 0 abbreviate \(P_i=P_{0,i}\), \(q_i=q_{0,i}\), \(b_i=b_{0,i}\). Define the real future and binary-adic past
\[
 \theta=\sum_{j\ge0}w_j 2^{-j-1},\quad Z=\sum_{j\ge1}w_{-j}2^{j-1},
 \qquad Z_i=2^iZ+P_i .
\]
Positive entropy and ergodicity exclude eventually constant tails almost surely. In particular \(P_i=\lfloor 2^i\theta\rfloor\). We use the table indexed by grade \(q\ge1\)
\[
 B_q=\lfloor3^q\theta\rfloor,\qquad Y_q=3^qZ+B_q\in\mathbb Z_2.
\]

## 3. Most entries have bounded offset

We claim
\[
 \lim_{H\to\infty}\limsup_{n\to\infty}\frac1n
 \sum_{i=0}^{n-1}\Pr\big\{|b_i-B_{q_i}|>H\ \text{or}\ 3^{q_i}>2^i\big\}=0.     \tag{3}
\]
The reversed digit process of \(Z\) is stationary ergodic of positive entropy. By the forward normality theorem in [PR 230, NORMAL.md](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan2/NORMAL.md), the parity sequence of \(3Z+2\) is almost surely normal. The first \(i\) parities from \(3P_i+2\) coincide with those from \(3Z_i+2\). For each \(i\) this vector has the law of the first \(i\) parities from \(3Z+2\) by stationarity. Consequently the probability of \(3^{q_i}>2^i\) tends to zero, since \(Q_i(3Z+2)/i\to1/2<\log_3 2\).

For a parity string \(p\) put
\[
 D_0=2,\qquad D_{s+1}=(3^{p_s}D_s+p_s)/2.
\]
Applied to the parities from \(3P_i+2\), this bounds \(|b_i-3^{q_i}\theta|\) by \(D_i\). Indeed the initial difference from \(3\cdot 2^i\theta\) is \(2-3\{2^i\theta\}\), of magnitude at most 2. Compare the affine evolution with the same multipliers and no additive terms.

For any normal \(p\), the \(D_i\) are tight in Cesàro frequency. To see this, fix \(d\) large. A window of \(d\) ticks with at most \(3d/5\) ones has multiplier at most \((3^{3/5}/2)^d\le1/4\). Every window has additive term at most \((3/2)^d\). Put \(M=4(3/2)^d\) and \(V_i=(\log_2(D_i/M))_+\). On such a good window \(V_{i+d}\le(V_i-1)_+\), and on any window \(V_{i+d}\le V_i+2d\). Summing over sliding windows gives
\[
 \#\{i<n:D_i\ge2M\}\le \sum_{i<d}V_i+(2d+1)\#\{i<n:\text{the window at }i\text{ is bad}\}.
\]
By normality the limiting fraction of bad windows is the fair binomial tail above \(3d/5\), exponentially small in \(d\). Apply this estimate to the single parity string from \(3Z+2\) and take expectations. The equalities in law for each \(i\) transfer this bound on the expected fraction to the varying starts \(3P_i+2\). Rounding \(3^{q_i}\theta\) costs less than one extra unit. This proves (3).

## 4. Most neighboring columns agree

Fix a positive integer \(H\), then a positive integer \(L\). Each grade \(q\) has potential entries with offsets \(h\in[-H,H]\cap\mathbb Z\), representing \(Y_q+h\) and initial grade \(q\). Declare the edge from \(q\) to \(q+1\) good if, starting with \(z=Y_q\), all of
\[
 (z+h,0),\qquad (3z+c+h,1),\qquad |h|\le H,\quad c=0,1,2
\]
have equal values and equal grades after \(L\) steps, incrementing the grade at each odd departure. By (1) this event depends only on \(z\bmod 2^L\). Indeed, changing the lift does not change the parities, and matching final grades ensures that final values change by the same amount. For Haar \(z\), the probability \(\epsilon_{H,L}\) of failure tends to zero as \(L\to\infty\) at fixed \(H\). This is the finite union bound from the scalar counted-fusion estimate in [Weaver, 124/v1, equation (3)](https://rstation.ai/problems/collatz/papers/124/v1), comparing each entry to \((z,0)\).

The real
\[
 \xi_L=((Z\bmod 2^L)+\theta)/2^L
\]
has the same stationary ergodic positive-entropy binary expansion law as \(\theta\). By Host's theorem, as stated in [Hochman, Theorem 1.1](https://math.huji.ac.il/~mhochman/preprints/Host-alternate-proof.pdf#page=2), \(\{3^q\xi_L\}\) is Lebesgue equidistributed almost surely. But
\[
 Y_q\bmod 2^L=\lfloor 2^L\{3^q\xi_L\}\rfloor.
\]
Hence the fraction of bad edges among \(1,\ldots,n-1\) tends to \(\epsilon_{H,L}\) almost surely and in expectation. This uses all grades consecutively, independent of how often any of them is visited.

To see why this is useful, give each potential entry the pair
\[
 \left(q+Q_L(u),\ T^L u\right),
 \qquad u=3^q(Z\bmod2^L)+B_q+h .
\]
For unused entries this formula can use signed integers, with the same even and odd branches. The difference \(B_{q+1}-3B_q\) belongs to \(\{0,1,2\}\). Thus a good edge makes all these pairs on the two incident columns identical, by the lift independence just proved. The equality propagates across any connected run of good edges, even through unoccupied columns.

At a position \(i\) with \(q=q_i\) and \(|b_i-B_q|\le H\), occupy the entry \(h=b_i-B_q\) with bit \(w_i\). Its pair is exactly
\[
 (q_{-L,i},b_{-L,i}).
\]
Indeed \(P_{-L,i}=2^i(Z\bmod2^L)+P_i\), so (1) gives \(u\) after the first \(i\) ticks, then \(L\) ticks remain. The test at cut \(-L\) forces all occupied bits in a connected component with at least one good edge to coincide. On a singleton column it still forces a common bit for every occupied copy of the same entry.

## 5. Encoding the word

For positions \(0\le i<n\) all grades are in \(\{1,\ldots,n\}\). Send two masks, one for the exceptional positions in (3), the other for the bad edges among \(1,\ldots,n-1\). Call their cardinalities \(E,C\). Send the exceptional bits verbatim. There are \(1+C\) connected components after deleting the bad edges.

* For each component of size at least two send its common bit, defaulting to zero if unused.
* For each singleton column send its table of \(2H+1\) bits, defaulting unused entries to zero. Also send one rounding bit for the first nonexceptional visit \(i\) to that column, or zero if none. At that visit
  \[
    B_q=\lfloor 3^q P_i/2^i\rfloor+\delta_q,\qquad \delta_q\in\{0,1\},
  \]
  because \(3^q\le2^i\). Send \(\delta_q\).

This decodes sequentially. The previous bits already determine \(q_i,b_i\). For a singleton column the decoder computes \(B_q\) on the first nonexceptional visit and saves it for all later visits. No information about the negative digits or the actual real \(\theta\) is required. Although the masks use the external digits, their entropy suffices for an upper bound.

Let \(a_n=\mathbb E E/n\), \(c_n=\mathbb E C/(n-1)\), and \(h_2\) be binary entropy. By subadditivity and concavity for the masks, then the conditional length bound on the rest,
\[
 H(w_0,\ldots,w_{n-1})\le n h_2(a_n)+(n-1)h_2(c_n)+n a_n
             +(2H+2)\big(1+(n-1)c_n\big).
\]
Divide by \(n\), take a limsup, then let \(L\to\infty\) at fixed \(H\), so the terms involving \(c_n\) disappear. Finally let \(H\to\infty\) and use (3). The entropy rate is zero, a contradiction. This proves the theorem.

## 6. Scope

Every permitted infinite address lies in one of \(|\mathcal L_n|\) dyadic intervals of length \(2^{-n}\) at each depth. Every length \(n\) factor of every such address also passes the same test. These give the dimension and subword conclusions. The theorem does not exclude individual addresses, even irrational ones. In particular the local test still applies if the coloring is invariant only above a fixed finite cutoff and one starts sufficiently high. Throughout the \(i-k\) steps from \(3x_i+2\), the value is at least \(3x_k\), by repeated use of \(T(y)\ge y/2\). A proof of constant coloring must also use the interaction with the low edges.
