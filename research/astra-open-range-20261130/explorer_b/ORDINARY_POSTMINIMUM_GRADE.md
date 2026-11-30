# A finite common-clock grade detects the smaller factor's actual basin

**SOURCE-QUALIFIED written theorem.** Let $T$ be the shortcut map and $Q_t(n)$ its number of odd departures before time $t$. Let $q$ be uniform in $(X,2X]$, either among ordinary integers or among primes. Choose any odd integer multiplier $P=P_X$ with
$$
 L=\log X,\qquad \sqrt L=o(\ell),\qquad \ell=\log P=o(L).
$$
The multiplier may itself be a prime. Write $\nu=\log2-\frac12\log3$, $\mu=1/\nu$, $N=\lfloor\mu\log(PX)\rfloor$, and set
$$
       J_X=\frac{Q_N(q)-Q_N(Pq)}{\ell},\qquad
       \gamma_0=\mu\!\left(\frac{\log2}{\log(10/3)}-\frac12\right)>0 .
$$
For every $0<\gamma<\gamma_0$,
$$
 \Pr\!\left\{\mathbf1_{\{J_X>\gamma\}}\ne
                 \mathbf1_{\{q\ \text{never reaches }1\}}\right\}=o(1).
 \tag{1}
$$
All elements of the test $J_X$ are finite and decidable. Both natural-number and prime-parameter classification errors in (1) are unconditional, using Leen and the cited counted-fusion theorem. There is no arithmetic exception list for $P$ and no independent-grade assumption. In particular for genuine semiprimes this single comparison detects the large prime's ordinary fate with vanishing misclassification, even without knowing its limiting marginal probability.

A nonstandard cycle of least odd phase $m$ and raw odd fraction $\rho$ gives the sharper grade $J_X=\mu(\rho-\frac12)+o_{\Pr}(1)$ conditional on its specific global minimum label, for every such label having positive lower sampling probability. On an escaping tail the lower bound sharpens to $J_X\ge1/\log3-o_{\Pr}(1)$ in the sense that the probability of an exception on that event tends to zero. Under the cited ordinary positive-precursor theorem, for uniform integer $q$ the vanishing of $\Pr(J_X>\gamma)$ along any unbounded sequence of scales is equivalent to full Collatz convergence. Under the source-qualified ordinary RH prime sampling theorem the same equivalence holds with **two genuine prime factors**. The unconditional prime assertion (1) is the identification with that prime sample's own fate.

### Marginal estimates at a growing multiplier

For a uniform ordinary input $z$ in a fixed-ratio octave of scale $Y$, use the tight ordinary laws
$$
  m(z)=O_{\Pr}(1),\quad
  \tau(z)=\mu\log Y+O_{\Pr}(\sqrt{\log Y}),\quad
  Q_{\tau(z)}(z)=\tau(z)/2+O_{\Pr}(\sqrt{\log Y}).
  \tag{2}
$$
Here $m$ is the global minimum and $\tau$ is its first attainment date. The last assertion follows either from Leen's endpoint theorem or from the exact log height with the harmonic toll on the distinct departures before that minimum. Uniform bounds on a fixed enlarged octave follow by domination. See [Leen, *Brownian motion in Collatz orbits*](https://doi.org/10.5281/zenodo.23269488) and [the one-source derivation](TRUE_PREMINIMUM_PAIR_WORDS.md).

For ordinary $q$, transfer (2) to $Pq$ by averaging shifts $0\le j<P$. The integers $Pq+j$ cover one contiguous interval, up to end cells, and thus satisfy the ordinary tight bounds at scale $PX$. Fix $u=\lfloor cL\rfloor$ for $0<c\log2<1/4$. With $j$ fixed, counted fusion from $Pq$ to $Pq+j$ fails by $u$ on at most $O(\sqrt{(1+\log P)/u})=o(1)$ of binary residues. Multiplication by odd $P$ permutes the residues modulo $2^u$. Counting full periods in the $q$ octave (period over height $o(1)$) preserves this bound. On success the two states coincide at the same date with equal counts. Every state before that merger is greater than $X^{1/2}$, so on any event where the shifted minimum is bounded they have identical minimum, first date, and odd count at that date. This proves the tight bounds in (2) for $Pq$ with $\log Y=L+\ell$.

For prime $q$, use the sparse prime transfer from [the preminimum paper, §4](TRUE_PREMINIMUM_PAIR_WORDS.md): for a shift $1\le j\le X^\delta$, fuse both $q$ with $q+j$ and $Pq$ with $P(q+j)$ by the same $u$. The gaps now have logarithm at most $\delta L+\ell+O(1)$. The prime failure is $O(\sqrt{\delta/c})+o(1)$ by Brun–Titchmarsh on the binary cylinders. Fixed-shift averaging over primes visits each ordinary parameter at most $O_\delta(1)$ times its uniform weight. For precision, a tight ordinary family stays tight: given a desired probability error choose $\delta$ small first, then pick the ordinary tightness constants to make its failure smaller than the desired error divided by the fixed $O_\delta(1)$ comparison constant, then take the large-scale limit. Equivalently any event whose ordinary failure is $o(1)$ has prime failure $o(1)$ after $X\to\infty$ followed by $\delta\downarrow0$. If either shifted arm has bounded minimum, both its first minimum and its associated grade agree exactly with its fused source. This proves the needed joint tight estimates under prime sampling as well, with both ordinary arms now controlled. No prime marginal limit for the component labels is used.

### The separating interval

Write $\tau=\tau(q)$, $\tau'=\tau(Pq)$. The preceding estimates give, simultaneously,
$$
   N-\tau=\mu\ell+O_{\Pr}(\sqrt L),\quad
   N-\tau'=O_{\Pr}(\sqrt L),\quad
   Q_N(Pq)=N/2+O_{\Pr}(\sqrt L).
   \tag{3}
$$
Odd counts change by at most one in a step, including when $N$ falls on either side of $\tau'$. The first date $\tau$ precedes $N$ with probability $1-o(1)$. Put $h=N-\tau$ there and $a=m(q)$. There is an exact comparison up to the displayed negligible error,
$$
              J_X=\frac{Q_h(a)-h/2}{\ell}+o_{\Pr}(1),\qquad
              h/\ell\longrightarrow \mu .
   \tag{4}
$$
The future from $a$ is the actual deterministic ordinary orbit. If $a=1$ then $Q_h(a)=h/2+O(1)$. If $a>1$ it is odd and at least three, and every future state from $a$ remains at least $a$. At time $h$, multiplying the true step gains gives
$$
  1\le T^ha/a
   \le 2^{-h}(3+1/a)^{Q_h(a)},\qquad
  Q_h(a)\ge h\,\log2/\log(3+1/a).
$$
This proves (1) with the same margin for every nonstandard fate. For an eventual nonstandard cycle from a fixed minimum label, $Q_h(a)=\rho h+O_a(1)$, even when $a$ is a preperiodic entry smaller than every cyclic phase. Truncating the tight values of $a$ gives the analogous in-probability statement for all labels in any one specified cycle component. For an escaping $a$, the first $h$ states are distinct positive integers, so their cumulative height toll $\sum\log(1+1/(3T^ia))$ at the odd departures is $O(\log(h+1))$, uniformly in $a$. The product identity gives $Q_h(a)\ge h\log2/\log3-O(\log(h+1))$. Since $\mu(\log2/\log3-\frac12)=1/\log3$, this proves the stated escape bound.

For ordinary $q$ the convergence density $b_1$ exists and any nonstandard component has positive density by the source-qualified [ordinary basin and precursor inputs used in PR224](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/FINITE_FACTOR_DISCREPANCY.md). Thus the probability of the positive-drift test converges to $1-b_1$. Under [Paper 233, §3](https://rstation.ai/problems/collatz/papers/233) the prime convergence density also equals $b_1$ under ordinary RH, which has [externally reported independent checker runs at ShortGRH 72fead1](https://math.mit.edu/~drew/shortgrh/). That external package was not rebuilt here.

**OPEN for convergence.** Zero limiting frequency of this strictly positive drift would close the ordinary problem. Near-exponential preminimum word concentration controls only the portion before the smaller arm reaches its minimum. During the additional $\asymp\log P$ steps, the smaller arm is the deterministic orbit of a typically bounded integer $a$. Observing that pair-word frequency errors are $o(1)$ on the whole $N$-date interval permits $O(\log P)=o(N)$ grade on that strip, exactly the signal in (1).
