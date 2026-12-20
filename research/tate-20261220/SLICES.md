# A distributed construction for a growing number of inputs

**PROPOSED.** We can implement the entire normalized rank profile of the [imported test](Collatz-Tate-rank-test.md) to vanishing additive error with a short list of one-dimensional templates, for
$$
      2\le d\le c\,\log k/\log\log k,\qquad 0<c<1.
$$
This works for every finite Boolean mark, without assumptions. It reaches a growing number of summands but does not reach the range in [MASKS](MASKS.md). It approximates rank fractions. It need not approximate the matrices in rank distance.

The idea uses the private-randomness simultaneous-message model and the classical row/column intersection technique for equality. See [Fischer, Oshman and Zwick, §§1 and 4][FOZ] for background on the multi-party setting. Here we test a modular **sum** of possibly unrelated inputs and then interpolate a profile on its valuations.

## 1. A public list of deterministic tests

Use $A=\mathbb Z/3^{2k-1}$ and any $1\le b\le 2k-1$. For $m=\lceil(512k)^{1/d}\rceil$, there is a table $(h_w)_{w\in[m]^d}$ of residues modulo $3^b$ such that for every nonzero $z\bmod3^b$, at least one sixth of the entries satisfy
$$
              \|h_w z/3^b\|_{\mathbb R/\mathbb Z}\ge 1/4.
$$
Indeed a uniform multiplier gives a uniform point on a nontrivial subgroup of odd order $t\ge3$ in the circle. At least a third of those points pass (count integers in $[t/4,3t/4]$). Hoeffding and a union bound give failure probability at most $3^{2k}\exp(-m^d/18)<1$. Fix a table once and for all for each desired $b$.

At a shared table entry each cell would report its phase $h_w a_i/3^b$ rounded down on the circle to a multiple of $1/(16d)$. Sum the rounded phases. Reject when the distance to zero exceeds $1/8$. The net error is at most $1/16$. Thus no true zero modulo $3^b$ is rejected, and each separated entry rejects.

## 2. No shared random index

Independently in each cell choose $j_i\in[m]$ uniformly. The cell supplies this index and the rounded phases on the slice $w_i=j_i$. The referee has a common entry at $w=(j_1,\ldots,j_d)$, exactly uniform. Use $R$ independent trials. Reject on any detection, giving miss probability at most $(5/6)^R$. For the *same* tuple rule in every cell supply the slices $w_h=j_i$ for all axes $h$, and select the required one at the referee. Local sampling uses independent private randomness. A public random multiplier available to all cells without paying for it would change the problem.

## 3. Obtaining the whole profile

By [POSTERIOR §3](POSTERIOR.md), $g(z)=1-\rho(D_z)$ equals $G_{v_3(z)+1}$ for nonzero $z$ and vanishes at zero. The $G_b$ decrease to $G_{2k}=0$. Round $g$ down in multiples of $1/J$. For each $j=1,\ldots,J$ the event $g(z)\ge j/J$ is either empty or $3^{b_j}\nmid z$ for some $b_j$. Send the above data for these at most $J$ thresholds, reusing the sampled indices. The referee returns the fraction of thresholds detecting a nonzero sum. The expected answer is between $g(z)-1/J-(5/6)^R$ and $g(z)$.

Realize this as a matrix test. Use a memory with basis $[m]^R$, and letters projecting onto the seed vectors giving each possible local transcript. These are diagonal matrices. Each coordinate uses a one-dimensional template indexed by its transcript. For each tuple of transcripts use the tensor product of their indicator letters, tensored with the diagonal matrix on $J$ coordinates retaining precisely the thresholds that did **not** reject. Sum over all transcript tuples. The resulting test equals the identity at zero. For **every** decomposition of **every** sum,
$$
          0\le \rho(T)-\rho(D_z)\le J^{-1}+(5/6)^R.
$$
All finite mark statistics used here can be calculated from the finite table. The test has no efficiency guarantee for precomputing that table.

The log list size is bounded by
$$
     R\log m + RJd m^{d-1}\log(16d).
$$
With $J=\lceil\log\log(k+16)\rceil$ and $R=\lceil 6\log J\rceil+1$, this is $o(k)$ throughout the claimed range. In fact $m^d\le512k\exp(d/(512k)^{1/d})=O(k)$ and $m\gg(\log k)^{1/c}$. The memory dimension $m^R$ is also $\exp(o(k))$.

Thus a separate-input construction exists even for controls of positive limiting variance. What changes at large $d$ is the cost of finding a common observation without a shared random choice. Under the positive-gap hypothesis [POSTERIOR](POSTERIOR.md) already forces $\log L=\Omega(k)$ in this direct-sum model at $d\asymp k$ with perfect completeness and sufficiently small error. The transition between these ranges remains open here.

[FOZ]: https://www.cs.tau.ac.il/~roshman/papers/FOZ16.pdf
