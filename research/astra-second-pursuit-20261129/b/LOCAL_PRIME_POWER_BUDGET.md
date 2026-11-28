# Large prime powers on a bounded number of ordinary odd steps

**PROPOSED written theorem, conditional only on the standard p-adic Subspace Theorem.** For a finite set of primes \(P\), put \([x]_P=\prod_{p\in P}p^{v_p(x)}\). Fix \(k\ge1\). Take any actual positive odd segment
\[
  2^{e_i}x_{i+1}=3x_i+1,\qquad 0\le i<k,\qquad E_j=\sum_{i<j}e_i .
\]
There is no cap on the \(e_i\), and the final state can be small. Uniformly as the starting odd integer \(x_0\) tends to infinity,
\[
  2^{E_k}\prod_{j=0}^k[x_j]_P\ \le\ x_0^{\,1+o_{k,P}(1)}.                 \tag{1}
\]
The initial 3-part may always be included in the product. Since \(2^{E_k}x_k\ge3^k x_0\), this gives
\[
                 \prod_{j=0}^k[x_j]_P\le x_k\,x_0^{o_{k,P}(1)}.           \tag{2}
\]
Both estimates are ineffective. In particular an arbitrarily large \(P\)-smooth odd source retains \(x_j=x_0^{1+o(1)}\) at every fixed odd date, while the product of the smooth parts at the next \(k\) odd dates is \(x_0^{o(1)}\). In this last conclusion the prime pool tested at the later dates can be enlarged by any fixed finite set.

### A different time-density consequence

On any one escaping orbit, fix \(0<\delta\le1\). Consider odd dates at which \([x_j]_P\ge x_j^\delta\). In every fixed-width window sufficiently late, their number is at most
\[
                       \min\{|P|,\lfloor1/\delta\rfloor\}.                \tag{3}
\]
For a specified single prime, gaps between successive such dates tend to infinity. These are uniform statements on the location of the time window. In particular the exceptional dates have zero upper Banach density. The same fixed-window bound holds uniformly throughout primitive positive cycles whose minima tend to infinity. It says nothing about a particular bounded cycle after indefinite repetition.

Indeed start a window at its first exceptional site \(a\), end at its last \(b\), and let its width be at most \(k\). Formula (2) gives \(\log x_b\ge(\delta-o(1))\log x_a\). Each intervening odd state is at least \(2^{-k}x_b\), since each odd step increases by at most a factor two. If there are \(h\) exceptional sites, (2) gives \(h\delta(\log x_b-O_k(1))\le\log x_b+o(\log x_a)\), hence \(h\le\lfloor1/\delta\rfloor\) eventually. Singletons cause no difficulty.

For the single-prime assertion suppose \(x_a,x_b\) are both \(p^\nu\)-heavy at exponent \(\eta>0\), meaning \(p^{v_p(x_i)}\ge x_i^\eta\), and \(1\le b-a\le k\). The preceding comparison applied with \(P=\{p\}\) gives \(\log x_b\ge(\eta-o(1))\log x_a\). Their common \(p\)-power then has size at least \(x_a^{\eta^2-o(1)}\). It divides the positive odd return numerator
\[
 A=\sum_{\ell=0}^{h-1}3^{h-1-\ell}2^{E'_\ell},\qquad
 2^{E'_h}x_b-3^h x_a=A,\qquad h=b-a ,
\]
where \(E'_0=0\) and the exponents start at \(a\). The binary digit sum of \(A\) is bounded solely in terms of \(k\), by subadditivity of digit sum. Also \(A\ll_k x_a\), since \(2^{E'_\ell}x_{a+\ell}\le4^k x_a\). Bugeaud's sparse-digit theorem gives \([A]_{\{p\}}\ll_{\epsilon,k,p} A^\epsilon\) for each \(\epsilon>0\), contradicting the common power. For \(p=2\) there are no unbounded odd heavy states; for \(p=3\) there is at most the initial ternary nonunit. If \([x_i]_P\ge x_i^\delta\) then some \(p\in P\) contributes at least \(x_i^{\delta/|P|}\). Pigeonholing proves the other bound in (3); the empty pool gives no large heavy sites. Partitioning long intervals into blocks of any fixed width, followed by increasing the width, proves the upper Banach claim. [Bugeaud, *On the digital representation of integers with bounded prime factors*, Theorem 1.1](https://irma.math.unistra.fr/~bugeaud/travaux/StroblRev1.pdf).

### Proof of (1)

Ignore 2 in \(P\) and treat 3 at its own place. Define
\[
  U_i=2^{E_i}/3^{i+1},\qquad F_j=x_0+\sum_{i<j}U_i
       =2^{E_j}x_j/3^j.                                                  \tag{4}
\]
Suppose (1) fails by a fixed power along a sequence \(x_0\to\infty\). Extract subsequences freely in this proof with \(k,P\) fixed. Each \(x_j\) is constant or tends to infinity on a subsequence. If some state is constant, truncate at the first such arrival. Its entire remaining fixed-length forward continuation is then fixed by determinism, so truncation changes the left of (1) by a constant factor. Use \(k\) for the possibly reduced positive length. All the departures \(x_0,\ldots,x_{k-1}\) now tend to infinity. Formula (4) and
\[
   2^{E_i}x_i/x_0=\prod_{\ell<i}(3+1/x_\ell)\le4^k
\]
give \(\max_{i<k}U_i=o(x_0)\).

Partition the summands in temporal order into clusters by taking each consecutive difference of exponents \(E_{i+1}-E_i\) either constant or tending to infinity on a further subsequence. A divergent difference starts a new cluster. Let \(V_1,\ldots,V_g\) be the first \(U_i\)'s of the clusters. Each \(U_i\) in cluster \(b\) is \(V_b\) times a fixed positive rational number with denominator a power of three. Also \(V_1=1/3\), \(V_b/V_{b+1}\to0\), and \(V_g/x_0\to0\). The coordinates \(\mathbf z=(x_0,V_1,\ldots,V_g)\) cannot belong infinitely often to any one proper rational subspace, since the largest real coordinate with nonzero coefficient in a fixed linear relation dominates the others.

Apply the p-adic Subspace Theorem with places \(\infty,2,3\) and the primes of \(P\setminus\{2,3\}\). At infinity and at three use the coordinate forms. At two use \(F_k,V_1,\ldots,V_g\); they are independent since the coefficient of \(x_0\) in \(F_k\) is one. At each remaining prime \(p\) use \(F_0=x_0\) and, for every cluster \(b\), one partial sum \(F_{i+1}\) after adding a term \(U_i\) of that cluster. Choose an index maximizing \(v_p(F_{i+1})\) within that cluster; finitely many choices permit fixed forms on a subsequence. The forms are triangular with positive nonzero diagonal coefficients at the respective \(V_b\)'s. For two different partial sums in that cluster their difference is a fixed nonzero rational times the \(p\)-unit \(V_b\). Therefore all but the largest of their \(p\)-valuations are bounded by a constant on this subsequence. At \(p\) the product of the selected absolute values is at most a fixed constant times \(\prod_{j=0}^k|F_j|_p=\prod_{j=0}^k|x_j|_p\).

Each \(V_b\) is a positive \(\{2,3\}\)-unit, and \(|F_k|_2=2^{-E_k}\). All selected products at the stated places taken together are at most a fixed multiple of
\[
             {x_0\over 3^{v_3(x_0)}2^{E_k}
                    \prod_{j=0}^k[x_j]_{P\setminus\{2,3\}}}.
\]
Every arrival \(x_j\), \(j>0\), is a ternary unit. The assumed violation makes this product \(O(x_0^{-\epsilon})\) for some \(\epsilon>0\). For clarity about height, all coordinates become integral after the fixed multiplication by \(3^k\). Its first cluster entry is then \(3^{k-1}\), the tuple norm is \(O_k(x_0)\), and its common divisor is bounded. Clear the fixed rational denominators of the forms at a constant cost. The integer-vector p-adic Subspace Theorem now forces the tuples into finitely many proper rational subspaces, contradicting the real separation already proved. This proves the uniform assertion, including the bounded-terminal case. [Bugeaud, Theorem 2.1, standard p-adic Subspace Theorem](https://irma.math.unistra.fr/~bugeaud/travaux/StroblRev1.pdf).

### Calibration and scope

The exponent one in (1) is attained in order: take odd starts \(p^n\) with one fixed odd prime \(p\in P\). The initial factor alone is \(x_0\). The upper estimate says this spends essentially all the available logarithmic height. For any integer \(m\ge2\), one may also realize \(m\) distinct smooth-heavy sites on a single fixed short segment at any exponent \(\delta<1/m\) when the pool has at least \(m\) primes greater than three. Choose different \(p_0,\ldots,p_{m-1}\). Prescribe \(x_0\equiv-1\bmod 2^{m+1}\), so \(x_j+1=(3/2)^j(x_0+1)\) through date \(m-1\). For each \(j\) the condition \(p_j^{\lceil H/\log p_j\rceil}\mid x_j\) gives one residue on \(x_0\) at that prime power. CRT supplies an \(x_0\) between one and two times the product modulus. Then \(\log x_j=mH+O_{m,P}(1)\), while the specified prime power has log at least \(H\). These are changing finite sources.

Weaver's prime-power return equation and relative-height result already prove \(O(N/\log N)\) exceptions in long prefixes for fixed pools, even permitting a bounded-cardinality pool chosen with the prefix. Here the prime pool is fixed in advance, the individual exponents are unrestricted, and the product bound and separated odd dates concern windows at arbitrary locations. Weaver's dictionary excursion theorem gives an independent sharp exponent for fixed piece budgets. Neither those results nor (1) restrict the changing largest prime factor of every state on a putative cycle or escape. No ordinary counterexample or global exclusion follows. Verification here is by written argument, with the two classical inputs attributed above. [Weaver 138/v1, (13), (35c)](https://rstation.ai/problems/collatz/papers/138/v1) · [Weaver 15, Theorem 2](https://rstation.ai/problems/collatz/papers/15).
