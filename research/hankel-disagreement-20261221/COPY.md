# The exact error for copied columns and arbitrary fixed filters

**PROPOSED, SOURCE-QUALIFIED.** The constants below depend on the unreviewed fixed-shift comparison. We do not assume any of the coefficients vanish.

## 1. Inputs and normalization

Use the positive shortcut map $T(2m)=m$, $T(2m+1)=3m+2$. Let $f$ be a Boolean label invariant above a fixed cutoff with natural mean $p$. In particular take the indicator of ever reaching 1. Set $X=2^k$, $N=X/32$, $\mu=1-\frac12\log_2 3$, $V=p(1-p)$ and $C=4\sqrt{\mu/\pi}$. Write

$$
 H_{ij}=f(X+i+j),\qquad 0\le i<X,\quad 0\le j<N.
$$

The comparison used here is [PR 251, Local Law (1)][LL], with its stated inputs. See also [PR 237, Boundary (3)][BD] for the affine-pair version. For a fixed integer $d$, put $a_0=0$ and

$$
 a_d=\lim_{m\to\infty}\mathbb E|Q_m(U+d)-Q_m(U)|,
$$

where $Q_m$ counts odd departures and $U$ is uniform modulo $2^m$. The proposed input for **true** labels, on every fixed $0<A<B<\infty$, is

$$
 \frac{\sqrt k}{X}\sum_{AX\le x<BX}|f(x+d)-f(x)|
 \ \longrightarrow\ (B-A)CV a_d. \tag{1}
$$

Only fixed integer shifts are needed. The binary constants are finite under the same inputs, symmetric, and $a_d\ge1$ for $d\ne0$. Indeed, the odd-count difference is a martingale in the revealed bits since each arm has a fair next parity. At date $1+v_2(d)$ the absolute difference is one. We use none of the claims about time-varying caps for (1).

Under failure of Collatz, $V>0$ for the reaches-1 bit. This uses existence of the natural mean and [positive lower predecessor density][PP]. A failure has a failing odd iterate prime to three after an odd departure and removal of twos. Its entire predecessor set fails. The target 1 has positive lower predecessor density as well. For a control, the visits-5 indicator has positive variance even under universal convergence, by the two disjoint basins of 5 and 85.

## 2. Averaging the actual Hankel entries

For fixed width $w\ge2$ set $Z_{ij}=f(X+i+w\lfloor j/w\rfloor)$. Then

$$
 \boxed{\lim_{k\to\infty}\sqrt k\,\frac{\|H-Z\|_F^2}{XN}
   =\frac{CV}{w}\sum_{d=1}^{w-1}a_d.} \tag{2}
$$

For displacement $d$ in block $b$, the contribution per column divided by $X$ is the disagreement probability on the interval $[X+bw,2X+bw)$. The scaled cumulative counts in (1), started at 1 in units of $X$, are nondecreasing functions of the right endpoint. They converge uniformly on $[1,3]$ by squeezing between a finite mesh and using continuity of the limit. Thus every complete block has the asserted limit uniformly, without an independence or random-phase assumption. At most $w-1$ leftover columns have scaled cost $O(w\sqrt k/N)$. This proves (2).

In [Shakov's width-16 notation][CT], with $\eta=\|H-Z\|_F$, the limit of $\sqrt k\,\eta^2/N^2$ is **$2CV\sum_{d=1}^{15}a_d$**. A single nontrivial component prevents any little-oh saving even on a subsequence, assuming (1) and positivity. Our derivation does not transfer (1) to the finite stay or cycle bit. For the common deadline $5k$ on an ordinary octave one can instead use the finite comparison in [Local Law §6][LL] for each fixed pair of columns. The finite deadline and the true label are distinct tests.

## 3. Every fixed real filter has a strictly positive cost under failure

The following strengthens the copy calculation. Condition on (1) with $V>0$. For real taps $b_0,\ldots,b_s$ of sum zero,

$$
 \lim_{k\to\infty}\frac{\sqrt k}{X}\sum_{x=X}^{2X-1}
    \left|\sum_{j=0}^s b_j f(x+j)\right|^2
   =-\frac{CV}{2}\sum_{i,j} b_i b_j a_{j-i}. \tag{3}
$$

This follows by expanding squared differences. The form on the right is **positive definite on the zero-sum subspace**. Here is a proof that avoids any assumption on the spectral type of the limiting measure.

First $a_d$ is unbounded but grows subquadratically. For unboundedness average over $0\le d<2^m$ at date $m$ and apply conditional Jensen for later dates. The two residues are independent uniform after this averaging. Their odd counts are independent fair binomials by the parity bijection. The mean absolute difference grows at least as a constant times $\sqrt m$ by the central limit theorem. For the upper bound one may use [Ties §§1–2][T] and the tie drift estimate in [Local Law §7][LL], or the following short argument. The limiting first absolute moment at a grade tie and displacement $D$ is at most $C'(1+\sqrt{|D|})$ by the expected number of future ties in [Ties §2][T], since each tie contributes at most one to its expectation. Until the first tie after any restart the expected absolute grade gap stopped there stays equal to the initial gap. The bound on the square-root displacement at that tie in [Ties (1)][T] therefore gives an upper bound $h+C''(1+\sqrt{|D|/3^h})$ from a pair $x,3^h x+D$. In particular $a_d=O(1+\sqrt{|d|})$.

Form a real inner product space by quotienting the finitely supported zero-sum lists on $\mathbb Z$ by the nullspace of $-\frac12\sum b_i b_j a_{j-i}$, positive semidefinite by (3) and translation. The shift $S$ is an invertible isometry. With $u=[e_1-e_0]$, we have

$$
 \|u+Su+\cdots+S^{d-1}u\|^2=a_d.
$$

A nonzero null list would give a nonzero Laurent polynomial annihilating $u$, since every zero-sum Laurent polynomial has a factor $z-1$. Its two extreme coefficients give a recurrence both ways. Hence the translates of $u$ would span a finite-dimensional space. On that space an orthogonal operator splits into its fixed vectors and a complement where $I-S$ is invertible. The displayed squared norm would be either bounded or at least a positive constant times $d^2$. Both contradict the bounds just proved.

For fixed $s$, entrywise convergence of these finite Gram forms gives uniform convergence on the unit sphere. Thus even optimizing the real zero-sum taps separately at every $k$ cannot give the desired gain. Predicting each member of a fixed block from an arbitrary linear combination of the others with coefficients summing to one is covered, including unbounded coefficients by normalization. There is no uniform-in-width lower bound asserted here.

## 4. What this leaves open

[Principia's exact theorem][HK] gives full column rank over every field at width $N$ on failure. Equation (3) controls the **size** of fixed real relations at the disagreement scale. Neither implies an upper estimate on the true-label variance. In particular, a locally invariant control such as visits to 5 passes the same obstruction. A construction trying to remove the coefficient needs to use the distinction at small integers or some consequence of it.

[LL]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/LOCAL_LAW.md
[BD]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/neighbors/BOUNDARY.md
[T]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
[PP]: https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html
[CT]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity/copy-threshold.md
[HK]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity/hankel-windows.md
