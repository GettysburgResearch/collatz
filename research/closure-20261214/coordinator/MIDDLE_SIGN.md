# A middle sign and a single finite difference detect both kinds of failure

**Proposed written theorem.** Apply the same positive linear operator t times on each side of multiplication by the elementary sign modulo four. Take one extra application minus the original output. There is no test for a visit to one, even in the supremum. All weights and cutoffs in the experiment are explicit. The only estimate needed for convergence in (1) is an upper bound tending to zero. We do not have that bound.

The starting objects are the uncorrected columns of [PR 231, UNCORRECTED][U]. Its positive mass at one already gives a scalar criterion. We use a sign **inside** the transfer to cancel the contribution from first arrivals to the standard cycle, while retaining two different signals from failure. See [PAIR_SPECTRUM](../algebra/PAIR_SPECTRUM.md) for a different positive second-moment approach. The argument below uses [FLUX][F], UNCORRECTED, [TERNARY_TRACE][T], [BLOCKLAW](../trits/BLOCKLAW.md) and [JOINT_WINDOW](JOINT_WINDOW.md), with their stated research dependencies.

[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/UNCORRECTED.md
[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/FLUX.md
[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[L]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md

## 1. The finite assertion

On positive odd integers put
$$
 Sx=\frac{3x+1}{2^{v_2(3x+1)}},\qquad
 (Lf)(y)=\sum_{Sx=y} f(x),\qquad
 (Mf)(x)=\chi(x)f(x),\qquad
 \chi(x)=\begin{cases}1&x\equiv3\bmod4,\\-1&x\equiv1\bmod4.\end{cases}
$$
Thus $\chi=1$ precisely for an odd departure with gap one. Take $f_t(x)=x^{-1}\mathbf1_{t\le x\le 2^{10t}}$. Use the supremum over **all** positive odd integers. Let $\nu=\frac12\ln(4/3)$ and $d_C$ be the natural density among all positive integers of the component C, and put $a_C=\nu d_C$.

Then, with an empty maximum interpreted as zero,
$$
 \boxed{\displaystyle
    \lim_{t\to\infty}\|(L-I)L^t M L^t f_t\|_\infty
     =\begin{cases}
       +\infty & \text{if there is a nonstandard positive cycle},\\
       2\max_{C\ {\rm escaping}} a_C &\text{otherwise}.
      \end{cases}}                                                   \tag{1}
$$
In particular **a zero lower limit implies ordinary Collatz**. If there is an extra cycle of odd period p in C the norm divided by t has lower limit at least $2a_C/p$. No rate of escape is required in either conclusion. For evaluation one may form just
$$
 \sum_{\substack{t\le x\le 2^{10t}\\x\ {\rm odd}}}
       \frac{\chi(S^t x)}x
             \left(\delta_{S^{2t+1}x}-\delta_{S^{2t}x}\right).    \tag{2}
$$
The sum of the coordinates vanishes identically. Controlling the largest coordinate is the problem.

## 2. A middle gap at a fixed nonperiodic address

Write $R_j=L^j(1/x)$. We need the following consequence of strict inverse mixing. Let y be a fixed nonperiodic odd positive integer. Whenever $k,b\to\infty$ with their ratio bounded above and away from zero,
$$
    \sum_{S^{k+b}x=y}\frac{\chi(S^k x)}x=o_y(1).                    \tag{3}
$$
The same holds with any lower cutoff $x\ge B\to\infty$ satisfying $\log B=o(k+b)$. Indeed a path with no repeated site from a fixed x cannot hit y at more than one odd depth, but to handle **growing** B we will also use the strict cone sizes below.

Here is a finite-to-infinite comparison we use in proving (3). On strict legal inverse words from any positive odd integer z, let $S_j^z$ be the raw measure with weights $A_w=3^j2^{-|w|}$ stopped exactly at the j-th one as in [TERNARY_TRACE (4)][T], retaining the word. For fixed $\delta>0$, on the prefix through $r\le(1-\delta)j$ ones this measure differs from the infinite strict measure of mass $\Lambda(z)$ by $O_{\delta,P}(j^{-P})$ in sum norm for every P, uniformly in z.

To prove it compare successive columns with the same prefix test of absolute value at most one. Restrict the first word's length s to $|s-2j|\le\sqrt j\log j$, losing less than any inverse power by the convolution and tail estimate [BLOCKLAW (3)](../trits/BLOCKLAW.md). For $s>4j$ use its arbitrarily high polynomial tail in s itself. The mass multiplier on extension by one gap is at most three. In the retained range the score $22s-35j$ is linear and positive, so appending zeros and a one automatically preserves strictness. With x the current odd source, the multiplier from summing the legal extensions is
$$
          3\sum_{g\ge1:\ 2^g x\equiv1\bmod3}2^{-g}
                  =\begin{cases}0&x\equiv0,\\1&x\equiv1,\\2&x\equiv2
                     \end{cases}\qquad\text{with the cases taken modulo three.}
$$
Its mean over the three classes is one.

For clarity, the cancellation against this mean is valid with the whole prefix test present. All x lie in a positive interval of length $O(2^s3^{-j})$ since the strict intercept is bounded. Peel the first forward odd step from x to $p=(3x+1)/2$. Thus p occupies the class 2 modulo three, and specifying x modulo three picks one of its three lifts modulo nine. Partition the full interval of p, enlarged at the ends if necessary, into pieces of lengths between $2^{\epsilon j}$ and $2^{\epsilon j+1}$ for sufficiently small fixed $\epsilon$ depending on $\delta$. Apply [LP (1)][L] separately in each piece, comparing the three classes modulo nine to the full interval. The pair of accumulated count and state at LP's comparison date specifies everything remaining. In fact the elapsed forward steps including the peeled one are fewer than $j-r$, so all the prescribed outer gaps remain available. The forward score through this initial part is strictly below the final score by the deterministic upper bound of 22 per step. Consequently the exact hit, grade and strict test are determined at the cut just as in BLOCKLAW §2. Counting the classes with their ordinary lengths and multiplying by $3^j 2^{-s}$ gives $O_{\delta,P}(j^{-P-3})$ discrepancy per s by taking the power in LP sufficiently high. This also covers arbitrary choices of signs on the prefix cells. Sum over s, then telescope the column comparisons with r held fixed to infinity. The limiting strict law is the one in TRIT_FIBRES, since its counts tend to infinity almost surely and the limit of each finite prefix is specified there. This proves the comparison.

For a nonunit z the column vanishes at every positive grade. At a unit z under the infinite normalized strict law the sign of the r-th gap tends to a fair sign jointly with each fixed initial binary prefix, as $r\to\infty$. To see it use JOINT_WINDOW at date $\lfloor 2.1r\rfloor$ with a terminal window of length $\lfloor0.2r\rfloor$, keeping the given prefix and the count just before that window. By the count coupling, the r-th one falls well inside with high probability. Conditional on the count at the left boundary, in the independent comparison the last gap to that one is geometric of parameter $1/2$ with probability of truncation $o(1)$, uniformly on the central counts. The success index from the start of the window exceeds one, so the sign uses only the window. This proves the assertion. The small-window version of BLOCKLAW can instead be used by taking a shorter window still straddling $2r$, conditioning on the fixed prefix, and splitting off the last relative minimum with bounded credit as in [DYADIC §1](../trits/DYADIC.md).

Now use the record cut of [UNCORRECTED §2][U]. Each path to y splits at the first maximum of $22i-35Q_i$ into a strict cone ending at z and a final segment of d odd steps from z to y, $(z,d)\in\mathcal J_y$ in that note. For nonperiodic y these pairs have $\sum1/z<\infty$. At strict grade $j=k+b-d$ the reciprocal row is
$$
       \frac1z\int\frac{z}{\max(z-B_w,c_0z)}\,dS_j^z(w),            \tag{4}
$$
with an absolute $c_0>0$ from reciprocal packing. Its unsigned mass is $\ll1/z$. At a fixed pair and large k,b, the desired sign is the gap at inverse index $b-d$ on this column. Both that index and its distance from j are a positive fraction of j. The integrand in (4) is uniformly approximable by a function of a fixed initial prefix, by exponential contraction on strict words. The column comparison and the fair sign just proved give convergence to zero. A source on the strict column satisfies $x\ge c_0 z\,2^{|w|}3^{-j}\ge c_0 z(2^{35/22}/3)^j$, which eventually exceeds B for each fixed pair. Dominated convergence proves (3), also with the lower cutoff.

## 3. On the cycles

For now remove the upper cutoff in $f_t$ and retain the lower one. Write
$$
                B_h(y)=(L^h M L^t f_t)(y).
$$
Consider first y equal to one. Since $S1=1$, $B_{t+1}(1)-B_t(1)$ gets contributions only from x with first arrival exactly at odd date $2t+1$. Their last site v before one is a nonperiodic odd predecessor of one, and their signed mass for each v is (3) with $k=b=t$. By [UNCORRECTED §3][U] the sum over all these predecessors of $J(v)=\lim_j R_j(v)$ is finite and $R_j(v)\ll J(v)$ uniformly for $j\ge1$. Indeed this is (5) and its limiting comparison. Dominated convergence proves cancellation at one **even if there are other components**.

For any fixed positive cycle of odd period p in component C, and cyclic y, let $y_{-i}$ denote its cyclic predecessor i odd steps back. For $h=t,t+1$ we claim
$$
              B_h(y)=\chi(y_{-h})\,t\,a_C/p+o(t).                 \tag{5}
$$
The paths on the cycle by time t have mass $(L^t f_t)(y_{-h})$ and the displayed sign. By [UNCORRECTED (2)][U] this is $t a_C/p+o(t)$ in unsigned mass, since removing starts below t costs at most $O(\log(2t))$.

The rest enter the cycle at some time $t+i$, $1\le i\le h$, from a nonperiodic odd predecessor v of $y_{-(h-i)}$. For each i their unsigned sum is bounded by a constant depending on C, by the same summability as at one. For $i\ge\epsilon t$ the signed sum is $o(1)$ uniformly in i by (3) with $k=t$, $b=i-1$, using domination over the finitely many sets of possible predecessors. The other i cost $O_C(\epsilon t)$ in total. Let $\epsilon\downarrow0$ to obtain (5).

Every nonstandard positive cycle has both signs. Gaps all at least two strictly decrease every odd x above one, and gaps all one strictly increase it. Thus one adjacent sign difference on the cycle has magnitude two. Taking y at the corresponding moving phase in (5) proves the lower bound $2a_C/p$ after dividing by t.

## 4. Uniform control off the cycles

For any fixed nonperiodic y both terms in the difference tend to zero by (3). For moving nonperiodic $y\to\infty$ we claim
$$
     \limsup_{t\to\infty} (L^{t+h} f_t)(y)
                      \le \max_{C\ {\rm escaping}} a_C,
                           \qquad h=t,t+1.                        \tag{6}
$$
Indeed by [FLUX §3][F] and [UNCORRECTED (5)][U], to exceed a fixed positive threshold along such a sequence we may pass to one of finitely many fixed escaping orbits. Use (4) there. For large z the long and short split of FLUX §3 makes the bound by the sum of $O(1/z)$ uniformly small, since a nonperiodic y uses each z at most once. Equivalently use the octave argument of [DELAY_WINDOW §2](DELAY_WINDOW.md) with each u counted once. For fixed z that contributes infinitely often, the path from z lies in the same escaping component and never gains above its initial score. If $j=t+h-d$ tends to infinity, the contribution is at most $\lambda_z/z+o(1)$ by [UNCORRECTED §2][U]. If j stays bounded, the contribution tends to zero by $x\ge t$ and summability of each fixed column. Negative j contributes nothing. These alternatives suffice for the limsup since one can take subsequences on any finite list. The sum of $\lambda_z/z$ over these permanent roots is $a_C$ by the record decomposition. This proves (6), hence the upper bound in (1) when there are no extra cycles.

Conversely take any escaping component C and choose an odd z far along one of its escaping trajectories. There are arbitrarily late occurrences of $\chi(z)\ne\chi(Sz)$. Otherwise either all future gaps are at least two, impossible on an escape, or all are one, forcing $(3/2)^j(z+1)$ integral for every j. For fixed such z put $y=S^{t+1}z$. In $B_{t+1}(y)$ the paths through z at date t have sign $\chi(z)$ and unsigned mass tending to $J(z)$ by (4), the strict lower size bound there and dominated convergence. The paths through $Sz$ at date t in $B_t(y)$ analogously have the opposite sign and mass tending to $J(Sz)$. The proof of (6) bounds the unsigned mass of each entire term by $a_C+o(1)$ on this orbit. Therefore
$$
  \liminf_t\|B_{t+1}-B_t\|_\infty
          \ge 2J(z)+2J(Sz)-2a_C .
$$
Along the chosen trajectory $J(z),J(Sz)\to a_C$ by [UNCORRECTED §2][U]. This gives the reverse bound. The maximum exists when escapes exist since the positive $a_C$ are summable.

## 5. Restoring the finite cutoff

At a fixed target y, consider sources above X with j odd steps to y. A bound using the reciprocal correction is uniform on the simple part of a path. Repeated laps can have small total correction, so we separate them before counting.

In the first-arrival prefix of each word let the number of odd steps be $i\le j$ and the total length be r. At a given y the continuation for the remaining $j-i$ steps is unique. For $i\ge1$ the first-arrival paths are simple and there are at most $\binom{r-1}{i-1}$ gap words of length r, so the tail is at most
$$
 X^{-1}+\sum_{i=1}^j\sum_{r\ge i}\binom{r-1}{i-1}
              X^{-1/2}c_0^{-1/2} 3^{i/2}2^{-r/2}
         \ll X^{-1/2}\left(\frac{\sqrt3}{\sqrt2-1}\right)^j .
$$
The first term accounts for $x=y$. With $j\le2t+1$, $X=2^{10t}$ this tends exponentially to zero. Thus the finite cutoff preserves all conclusions.

[middle_sign_check.py](middle_sign_check.py) checks the finite identity (2), the first-entry cancellation at one and unrestricted-gap weights at small sizes. The estimates above concern the limit, far beyond these checks.

