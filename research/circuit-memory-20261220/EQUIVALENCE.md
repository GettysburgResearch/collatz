# First descent recovers every polynomial-time Collatz observation

**PROPOSED.** This is about arbitrary inputs. It uses no simulation of a Turing machine by Collatz, no conjecture about its future, and no hardness premise.

Use the positive shortcut $T(2z)=z,\ T(2z+1)=3z+2$. For binary length $n=\ell(X)$ define
$$
 F(X)=T^n(X)\bmod 2,\qquad G(X)=[\exists j\in[1,n]:T^j(X)<X].
$$

**Claim.** Both $F$ and $G$ recover the full trajectory of an arbitrary positive $x$ up to any prescribed polynomial horizon by **one parallel batch** of queries followed by nonuniform $\mathrm{TC}^0$ arithmetic. Query generation is also in nonuniform $\mathrm{TC}^0$. With randomness both stages can be made uniform (§5). For $G$ the main point is an inverse-polynomial probability gap for testing any threshold on an unknown odd count. A polynomial number of shifts, common to all launches of one bit length, suffices. Query lengths are linear in the requested time plus a constant.

Consequently bit-length parity, bit-length first descent and polynomial-horizon prediction have equivalent power under these truth-table reductions. Membership of one decision observable in L/poly, nonuniform NC¹, or nonuniform TC⁰ transfers to the other. Hardness for P **under these reductions** transfers too. This does not give a many-one reduction or establish P-hardness. The [special two-output reduction of PR 248](https://github.com/GettysburgResearch/collatz/blob/6f2276043280d001087592199764d5c88476a0fc/research/complexity-20261220/programs/REDUCTION.md) has a different advantage, a single query with a large promise gap.

## 1. Hide an arbitrary prefix behind an ascent

Fix $t\ge1$. Let $c=Q_t(x)$ count odd departures in the first $t$ steps. For each $q\in[0,t-1]$ distinguish $c\le q$ from $c\ge q+1$. Write $\lambda=\log_2 3$, $b=\lambda-1$. Choose $r\in\{2t+2,\ldots,2t+6\}$ and $L=O(t+1)$ as in §3. Take
$$
  1\le u\le2^t,\qquad 3^r u\equiv x+1\bmod2^t,\qquad
  X=2^r(u+2^t H)-1 ,
$$
where $H$ is uniform on $[2^L,2^{L+1})$ in integers. Using the **positive** residue for $u$ ensures exactly $n=r+t+L+1$ bits even when $u=2^t$.

After $r$ odd departures the value is $3^r(u+2^t H)-1$. Its next $t$ departures are exactly the requested prefix. The multiplier throughout the copied part is at least $2^{br-t}>1$, so there was no earlier descent. At this point the value is a fixed integer plus $3^{r+c}H$. Thus modulo $2^L$ it is exactly uniform. The next $L$ departure parities are independent fair bits: lifting a residue by $2^j$ preserves the first $j$ departures and flips the next one. The **last** step at the bit-length deadline is not sampled by this argument.

## 2. A test that tolerates the last step

Let $W$ be the minimum of $\lambda Q'_j-j$ over $0\le j\le L$ for the fresh suffix, and $D=\lambda(r+q)-r-t$. Define probabilities under the fair suffix law
$$
 p_-=\Pr(D+W\le -1/8),\qquad p_+=\Pr(D+W<1-\lambda).
$$
The bracket thresholds are in decreasing order. We have
$$
 c\le q\implies\Pr(G(X)=1)\ge p_-,\qquad
 c>q\implies\Pr(G(X)=1)\le p_+.
$$
Indeed, in the first case on the lower event some multiplier through time $n-1$ is at most $2^{-1/8}$. If there were no descent so far, the ratio of the actual height to $X$ would be at most
$$
 2^{-1/8}(1+1/(3X))^n \le 2^{-1/8}\exp(n/(3\cdot2^{n-1}))<1,
$$
a contradiction ($n\ge14$ below). This handles the exact additive term, even if a previous peak was very large. In the second case outside the upper event the true score through the fresh suffix is at least one at every date. Even a final forced halving leaves a nonnegative score. All additive terms are nonnegative, so strict descent is impossible.

## 3. Give the gap positive mass

Let $r_0=2t+2$ and take
$$
 z=\left\lceil\frac{\lambda(r_0+q)-r_0-t}{2-\lambda}\right\rceil .
$$
Then $z\ge4$. Among $r_0,\ldots,r_0+4$ choose $r$ so that the fractional part of $\lambda(r+q+z)$ is between $1/2$ and $7/8$. This always succeeds. The five rotations by $j b$ for $j=0,\ldots,4$ have largest circular gap less than $1/4$, as seen from $0.584<b<0.586$ and the order $0,2,4,1,3$. Set
$$
 L=\lceil\lambda(r+q+z)\rceil-r-t .
$$
One has $2z\le L\le 2z+3$ since $D-(2-\lambda)z$ lies in $(-(2-\lambda),4b]$. In particular $n\ge14$. For every suffix with exactly $z$ ones,
$$
 -1/2\le D+\lambda z-L\le-1/8.
$$
If the minimum is at the end then this is inside the probability gap since $1-\lambda<-1/2$. At least one of every word's $L$ rotations has the minimum at the end. For example reverse the word, rotate at a maximum of partial scores to keep all new partial sums nonpositive (the total is negative), then reverse back. Counting marked rotations, including periodic words, yields
$$
 p_- - p_+\ \ge\ \frac1{L\,2^L}\binom Lz
               \ \gg\ L^{-3/2}.
$$
Everything here can be scheduled by comparing integer powers. The probabilities are dyadic rationals with denominator $2^L$. They can be computed offline by a walk on (time, count) deleting paths on the indicated boundary, with $O(L^2)$ entries and polynomial bit arithmetic.

## 4. From probability to a parallel computation

Use independent $H$'s for repetitions and threshold their yes-count at the midpoint of the two probabilities. Hoeffding's inequality gives error at most $\exp(-m(p_--p_+)^2/2)$ for $m$ repetitions. For input length $a$ and an integer polynomial horizon $P=P(a)\ge1$, take $m=O((P+1)^3(a+\log(P+1)+1))$ with sufficiently large absolute constant. A union bound over fewer than $2^a$ inputs and $O(P^2)$ thresholds permits fixing all shifts ahead of time. Finding a deterministic uniform list of this size is open here.

Residue selection, shifting, counting and thresholding are constant-depth threshold operations with fixed polynomial-size advice. The thresholds give all $Q_t$, hence all parities by differencing, taking $Q_0=0$. The full states then follow simultaneously from
$$
 2^t T^t(x)=3^{Q_t}x+\sum_{i<t}(Q_{i+1}-Q_i)2^i3^{Q_t-Q_{i+1}},
$$
using bit selection from fixed tables and iterated addition. There is no dependence between oracle calls. In particular composing two such deterministic truth-table reductions still takes one batch.

In the other direction a parity oracle returns departure $j$ on any $x$ using just the required residue $x\bmod 2^{j+1}$ and the six-step length wrapper from [Stérin's draft](https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf), detailed in [CRITICAL §3](CRITICAL.md). Use $j\ge1$; departure zero is a raw bit. Reconstruct all states as above, testing $G$ by parallel comparison.

## 5. A uniform reduction without probability advice

The shift list need not be supplied if random bits are allowed. Even the two probabilities in §2 can be omitted. Take a fixed positive integer polynomial horizon $P$ in the input length $a$ (more generally a logspace-computable polynomially bounded horizon). There is a **logspace-uniform randomized constant-depth threshold truth-table reduction** to $G$. With probability greater than $2/3$ over its coins the same circuit works on *all* $a$-bit inputs at once.

One trial uses a fair bit string $U$ of length $10P+3$. Use its first $L$ bits to specify $H-2^L$ in ascending bit order. Independently of how the actual trajectory uses this shift, interpret those **same bits** as a hypothetical fair parity walk with minimum $W(U)$. For each threshold compute
$$
 V=2G(X)-[D+W(U)\le-1/8]-[D+W(U)<1-\lambda].
$$
The last two bits are computable by parallel prefix counts and comparisons of integer powers. They are not oracle calls. Their expectations are exactly $p_-$ and $p_+$. Hence $\mathbb E V$ is at least $\delta=p_--p_+$ on the low-count side and at most $-\delta$ on the high-count side. This needs no independence between the three terms.

For explicit constants, $z$ is central or one below central in row $L$. The central binomial probability is at least $1/(4\sqrt L)$ by Chebyshev on an interval of radius $\sqrt L$ about $L/2$, and the adjacent probability at least half this. Thus $\delta\ge 1/(8L^{3/2})$. Use
$$
                 m=2048(10P+3)^3(a+P+1)
$$
independent copies of $U$ and decide by the sign of the total vote. Share all strings across all inputs and thresholds. Since $-2\le V\le2$, the chance of a wrong sign or tie on one comparison is at most $\exp(-m\delta^2/8)\le\exp(-4(a+P+1))$. A union bound over $2^a P(P+1)/2$ choices proves the simultaneous claim.

Here are the uniformity details. The formula in §3 gives $4\le z\le5t$ by $1.584<\lambda<1.586$, hence $L\le10t+3$. Enumerate all candidate indices for the schedule in parallel and select the first legal ones. The ceiling defining $z$ tests $3^{r_0+q+z}<2^{r_0+t+2z}$. If $J$ is the bit length of $A=3^{r+q+z}$ then the rotation test is $A^2\ge2^{2J-1}$ and $A^8\le2^{8J-1}$. The inverse $3^{-r}\bmod2^t$ follows by taking the $r$th power of $\sum_{j=0}^{t-1}(-2)^j$ and truncating. All these powers use polynomially many polynomial-bit factors. Apply [uniform threshold arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9) and parallel comparisons throughout. If the oracle gates need prescribed input lengths, allocate all candidate lengths and substitute a fixed positive dummy input of the corresponding length into each unused gate. This costs polynomial size. The parity wrapper in §4 also has a uniform construction, by checking the constant number of nearby representatives in parallel.

Fixing a successful tape recovers the nonuniform result. An efficient *deterministic uniform* reduction remains open here. The randomized statement makes no randomness assumption about a given Collatz input.

## Checks

[The replay](audit.py) checks 1,830 distinct schedule entries through $t=60$, the probability gap by exact path counts for 55 thresholds, and all 288,256 individual queries in its small lift tests, including the exact sum of the shared-randomness votes of §5. No sampling is used for those tests. Run `python3 -B audit.py`. The inspection of all polynomial-size shift lists is not part of the finite check.
