# One-bit slice rigidity from the irrational angular speed

**PROPOSED theorem.** The one-bit case admits a global argument avoiding any real-height occupancy assumption or ergodicity hypothesis. All ranks in this note are slice ranks over $\mathbb F_2$. There is also a transfer from rational slice rank for an exactly integral table. The proof uses arbitrary common step sizes in the lag sets, extending [Odometer §1](rank/ODOMETER.md).

For a binary word $u_0,\ldots,u_{N-1}$ consider
$$
       A(i,j,t)=u_{i+j+t}.
$$
For the circular table all three indices range from 0 through $N-1$ and subscripts wrap. For the open table take $0\le i,j<m$ and $0\le t\le N-2m$, where $m=\lfloor bN\rfloor$ with any fixed $0<b<1/2$. Let a rank at most r tensor differ on fraction $\epsilon$ of the entries, and put $K=2^{3r}$, $l=K+1$.

**Circular assertion.** Changing at most $3K^2 l^2\epsilon N$ letters makes the word periodic with period dividing N and at most $K^2$. In particular its original fraction of ones differs from a rational with denominator at most $K^2$ by at most $3K^2 l^2\epsilon$.

**Open assertion.** For fixed r, as $N\to\infty$ and $\epsilon\to0$ the word is within $o(N)$ edits of a single periodic word with period at most $\operatorname{lcm}(1,\ldots,K)$. The word can vary with N. The conclusion concerns global agreement, stronger than convergence of fixed-length block counts.

## 1. Many multiples are approximate periods

Given a positive integer h, select $l$ consecutive multiples of h translated by an offset on each of the i and j legs. In circular indexing the two offsets can be chosen so that at most $l^2\epsilon N$ dates have even one bad cell, by expectation over uniform offsets. Repeated indices cause no problem because pulling back a tensor along a list cannot increase slice rank. Drop those bad dates. On the remaining table the row across dates depends only on the sum s of the two **list positions**. The $2l-1$ rows of date vectors span a space of dimension at most $3r$.

Indeed take annihilators of the singled-out vectors on the two lag legs. These have dimensions at least $l-r$. Products of their polynomial coefficient lists span a space of dimension at least $2l-2r-1$ by taking increasing leading degrees in each space, running first along one list at the smallest degree of the other, then along the second at the largest degree of the first. Each product gives a linear combination of the date rows lying in the space of the at most r singled-out date vectors. Passing to all coefficient lists adds at most $2r$ dimensions. There are therefore at most K distinct rows. Two of the first $K+1$ agree. Translating back over the entire circle gives, for **every** h,
$$
   \exists\, 1\le d\le K:\quad
   D(dh)\le l^2\epsilon,\qquad
   D(z)=N^{-1}\#\{t:u_{t+z}\ne u_t\}.                              \tag{1}
$$

## 2. From lag information to one circular period

For some common d, at least $N/K$ choices of h modulo N satisfy (1) for that d. Their images $dh$ form a set of size at least $N/K^2$ since each image has at most d preimages. Adjoin negatives and zero to form B, and let G be its generated subgroup. Every member of G is a sum of at most $3K^2$ elements of B. Indeed along a shortest path from zero in the Cayley graph, translates of B at every third vertex are disjoint by minimality, and all lie in G. Thus $D(z)\le 3K^2l^2\epsilon$ for all $z\in G$ by subadditivity. The index of G is at most $K^2$.

Average over G. In each coset with fraction v of ones the probability of a mismatch of two independent letters is $2v(1-v)\ge\min(v,1-v)$. Replacing that coset by its majority bit therefore proves the circular assertion.

## 3. Global period on an open word

Let $P=\operatorname{lcm}(1,\ldots,K)$. Fix $0<\eta<\min(b,1-2b)/100$. For $1\le h\le\eta N/(Pl)$ we show
$$
 \#\{t\in[12\eta N,N-12\eta N]:u_{t+P h}\ne u_t\}
                        =O_{\eta,r,b}(\epsilon N).                \tag{2}
$$
First, on any interval of length at most $(N-2m)/2$ in the larger interior $[10\eta N,N-10\eta N]$, choose the two offsets in $[0,m-1-Kh]$ so that **all** its dates, after subtracting their sum and any $sh$, $0\le s\le K$, lie in $[0,N-2m]$. There are $\gg_{\eta,b}N^2$ such choices. Indeed for an interval $[a,c]$ the permitted sum interval is
$[c-(N-2m),a-Kh]\cap[0,2(m-1-Kh)]$.
Its length is at least a constant times $\eta N$ by the margins, so the claim follows by counting pairs. The mean number of bad dates in the lag block is $O_{\eta,r,b}(\epsilon N)$ since each of its $l^2$ positions translates the allowed offsets injectively into full lag pairs. The argument of §1 then gives some d on that interval. Cover the interior by a bounded number of intervals of this length. The d's may differ. We use their common multiple P **within each interval** as follows.

For $1\le h\le\eta N/(Pl)$, chain the $d h$ equalities $P/d$ times. Use a covering by consecutive intervals of length at most $(N-2m)/4$, extending their right endpoints by $\eta N$ before applying the preceding argument, and use the smaller interior $[12\eta N,N-12\eta N]$. This proves (2).
For any positive multiple of P of size at most N split it into $O_{\eta,r}(1)$ such smaller multiples and telescope, counting only pairs of dates within the smaller interior. Thus every such shift has $O_{\eta,r,b}(\epsilon N)$ mismatches there. Averaging over pairs of equal residue modulo P gives $O_{\eta,r,b}(\epsilon N)$ majority errors on that interior. The exterior costs at most $24\eta N+O(1)$ errors. Let N tend to infinity and then $\eta$ tend to zero, proving the open assertion.

## 4. Consequences for Collatz

Use the shortcut map $x_{t+1}=(3^{u_t}x_t+u_t)/2$, $u_t=x_t\bmod2$. For any family of primitive cycles whose minima s grow,
$$
 0\le \log_3 2-N^{-1}\sum_t u_t\le 1/(3s\log3).
$$
This follows by multiplying the equations around a lap. Put $\Delta(Q)=\min_{1\le q\le Q}\|q\log_3 2\|/q>0$. Then **any** rank r circular fit satisfies
$$
               3K^2l^2\epsilon+1/(3s\log3)\ \ge\ \Delta(K^2).
$$
By any fixed finite irrationality measure of $\log_3 2$ this gives
$r=\Omega(\log(1/(\epsilon+1/s)))-O(1)$ when the right-hand scale grows. The explicit inequality itself needs no such measure. In particular the result applies to cycles with no restriction on their spread or frequency of visits near the minimum.

On a fixed escaping shortcut orbit, the states are distinct. Thus
$$
 N^{-1}\sum_{t<N}u_t=\log_3 2+\frac{\log x_N-\log x_0}{N\log3}
                                 +O(\log(N+1)/N).
$$
On **any** prefix subsequence with subexponential terminal heights, even if huge excursions intervene, the open assertion excludes bounded slice rank up to vanishing error. If instead such a bounded-rank approximation works on every sufficiently long prefix with vanishing error, the full parity word differs in density zero from one fixed periodic word. Indeed use the common period P and compare fits on prefixes of lengths between N and $2N$ on their common part. Two different P-words disagree on at least $\lfloor N/P\rfloor$ letters there. Hence the fits stabilize by overlapping dyadic ranges. The limiting rational density must then exceed $\log_3 2$, forcing positive exponential speed.

Any exactly integral tensor of bounded rational slice rank reduces modulo two to bounded binary slice rank by the saturated basis argument in [All moduli §3](rank/ALL_MODULI.md). This includes integral approximations to the actual shortcut heights with **arbitrary even changes** on the good cells. Arbitrary rational denominators on bad cells would need extra work in this particular reduction.

The missing inequality is an upper bound of the required kind from non-descent or an obstruction to sparse edits of an expanding periodic word. None of the arguments here supplies it.
