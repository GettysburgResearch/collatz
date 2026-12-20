# The exponential cost of a polynomial band

**PROPOSED strengthening of [EXACT](EXACT.md).** The trajectory restrictions can cost just the natural small-deviation exponent of a centered walk. We give the changes in the sampling and comparison estimates explicitly. This result relies on the two-block arithmetic separation used in [LOG §4](LOG.md), with ineffective thresholds.

Write $a=\lceil\log_2 n\rceil$, $t=n+\lfloor ca\rfloor$, $c\ge0$ fixed. Use $S_i(X)=\lambda Q_i(X)-i$, where $\lambda=\log_2 3$ and $Q_i$ counts odd departures of the shortcut map. Let $M_n(C)$ count **exactly $n$-bit** launches with
$$
       0<S_i(X)\le C a\quad(1\le i\le t)
$$
for which $X$ is the least positive ancestor of $T^t X$, allowing every incoming depth. Equivalently every smaller positive launch is excluded at every target date through $t$, by extending a common suffix. For each sufficiently large fixed $C=C(c)$ and also for all larger fixed constants,
$$
                \log_2 M_n(C)= H n-\Theta_{C,c}(n/a^2),
         \qquad H=h_2(1/\lambda).                                \tag{1}
$$
The same estimate holds if one also requires $T^i X>n^{10} X$ for $Ca\le i\le t$ and a later visit below $X/2$ by $n+\lfloor n/2000\rfloor$. The constants in the two sides of the $\Theta$ need not coincide. Equation (1) does not assert a positive relative density inside the band.

**Ordinary height formulation.** For every sufficiently large fixed $d$, (1) also holds when the score test is replaced by
$$
                   X<T^i X\le n^d X\qquad(1\le i\le t)
$$
with the same unrestricted ancestor requirement. Indeed along any such path
$$
         2^{S_i}\le T^i X/X\le 2^{S_i}\exp(t/(3X)).
$$
Thus the upper argument in §1 needs only the harmless enlargement of the strip to $[-o(1),da]$ and a constant factor in its lower bound on atom masses. Conversely the lower construction at a fixed score constant $C$ meets this height condition for every $d>C$, by the displayed inequalities and positivity. The two versions therefore have the same order of loss in the exponent without identifying the leading constant.

## 1. Upper bound and a new reference law

Take independent Bernoulli-$p$ letters with $p=1/\lambda$. A qualifying word of length $n$ has mass at least $2^{-Hn}$ since $S_n>0$. Cut into disjoint full blocks of length $\lceil C' a^2\rceil$. In each such block the absolute score increment is at most $Ca$. The largest binomial atom is $O(1/(\sqrt{C'}a))$, so this event has probability below $1/2$ for large enough $C'$ depending on $C$. Multiplying the independent bounds proves the upper estimate using the parity bijection through $n$.

For the lower bound retain $A,B,b,N,k,D_0,L,F=a^4,P=F^3$ of EXACT §2. We again choose $A$ large, then $B$ much larger than $A+c+1$. All probability estimates are for $n$ sufficiently large depending on these constants. Use $k$ deterministic ones, then the following process on $L-k$ letters.

Split the latter part into consecutive chunks with lengths between $a^2$ and $2a^2$. At each, condition independent Bernoulli-$p$ letters on ending within absolute score $a$ measured from the end of the initial ones, and never leaving $[-C_0 a,C_0 a]$ in that score. The entering score is at most $a$ in magnitude. For sufficiently large constant $C_0$ this conditioning has probability at least a constant $c_0>0$ uniformly at every chunk. Indeed the binomial formula within a fixed number of standard deviations gives a constant probability of the end condition, and the maximal inequality bounds loss to the outer limit by $2\lambda^2/(C_0-1)^2$. This is the block estimate of [STRIP §1](STRIP.md).

Two consequences will be used.

1. On any interval of length $l$ replace all chunks intersecting it by independent Bernoulli-$p$ bits, at cost
$$
                       \exp(O(1+l/a^2)).                        \tag{2}
$$
This is a pointwise bound on each affected conditional kernel by $c_0^{-1}$ times the unconditioned law. It gives an upper estimate for a local event whose reference bound is uniform in the preceding history. If the interval starts inside a chunk, replace the entire chunk and average over its initial fragment. The deterministic initial ones remain in place. For a bounded number of intervals use the same estimate with their total length.
2. Each word has probability at most $2^{-Hn+O(n/a^2)}$. Indeed there are $O(n/a^2)$ chunks, $n-(L-k)=O_B(a)$ and the final post-ascent score has magnitude at most $a$.

## 2. The first affine meeting at the new sampling scale

We verify [EXACT §2a](EXACT.md) for this law. The bounds on global trit probabilities for a much longer winner are unaffected since the initial trit launch is still independent. For long affine comparisons we cannot simply multiply the loss in (2) by a bound of order $\exp(-c a)$ when $l$ is large.

Use [DOUBLE §2](DOUBLE.md) and set $J=\lceil a^{3/2}\rceil$. Its block estimate (4) is valid with block size $J$ in place of the stated sufficient threshold $a^2$. The proof there uses only $J\gg\log n$ so that $J-2-\lceil\log_2(4n)\rceil\ge J/2$, and $J$ larger than an initial deterministic segment of length $O_B(a)$. We shall use the tie condition that the offset at each earlier tie is a nonzero integer of magnitude less than $2^J$, or the case of no earlier tie. Set $\theta,\gamma$ as in DOUBLE (3) for probability $p$. For $l\ge8J$ the probability of the conditions
$$
  \text{no earlier affine meeting},\qquad
  \Delta_l\ge z,\qquad \text{the stated tie bound}
$$
under the new process is at most
$$
      \exp(O(1+l/a^2))
      \left[e^{-c_1 l}+\exp(-\theta z-\gamma l/(8J))\right] .      \tag{3}
$$
Here $\Delta_l$ is the aligned partner count minus the count in the sampled segment. Indeed either there are fewer than $l/(8J)$ mismatches, covered by DOUBLE (4), or the tilted estimate DOUBLE (3) applies. Use (2) for the change of law. Conditional estimates for a transformation chosen from the history just before the interval are interpreted after replacing the touched chunks, so they need only hold for the unconditioned bits given that history. In (3) the distortion in $l/a^2$ is absorbed by half the negative exponents involving $l$ or $l/J$ for large $n$.

**Exclude large gaps first.** Use the alignments and offsets of EXACT §2a. At large positive initial gap $g>C_2a$ use (3) at the first tie with $z=g$, hence with no earlier ties to control. For $l<8J$, (2) has bounded cost and DOUBLE (3) gives $O(e^{-\theta g})$. For $l\ge8J$ we have $l\ge g$ at a first tie, so the total per candidate and date is $O(e^{-c_2 g})$. Candidate counts before the comparison are polynomial independently of $A,B$ as in EXACT §2a. Thus the large positive gaps cost $o(1)$ for large $C_2$. For shorter winners this also excludes deleted lengths $d>D_0 a$ by $\lambda g\ge .4\min(k,d)$, taking $D_0$ sufficiently large. For longer winners first discard $d>D_0 a$ by LOG §2b as before. In particular the remaining negative gaps satisfy $g\ge-D_0a$.

**Bound the changes.** At the remaining gaps, offsets at ties are integers of magnitude $2^{O_B(a)}<2^J$ as in EXACT. The first affine meeting must occur. To control the distortion in (2) and the possible negative $g$, split at
$$
                         l_*=\lceil a^{11/4}\rceil .
$$
For $l>l_*$ one has $l/J\gg a^{5/4}$ and the total loss is $o(1)$ even after all polynomial sums. For $l\le l_*$ the distortion in (2) is at most $\exp(O(1+a^{3/4}))$. Bound the probability of more than $C_3 a$ mismatches through the first meeting by DOUBLE (3) with exponent $\theta D_0 a-\gamma C_3 a$ before that distortion. For sufficiently large $C_3$ this costs $o(1)$ after the polynomial sums. The constants in these choices are independent of $A,B$.

Thus all properties of EXACT §2a hold, including the description count, the trit fraction and the unchanged tail after $2F$. The winner is chosen from a joint event with the Haar trit launch and projected as there. This is why the reference word is required to be near critical only **after** its deterministic initial ascent.

## 3. Robustness under the initial changes

The unjoined comparisons of EXACT §2b used a very large tie block. Here we transfer typicality to edited words directly. On any event of §2, the selected length-$N$ word $w_*$ differs from the reference word, after alignment, by a deletion or insertion of at most $D_0a+1$ initial letters, changes at at most $C_3a$ sites, and final truncation. For a fixed $B$, with probability tending to one **every** such edit passes the following test on every segment of length $l\ge P$.

There is no comparison $U=3^gV+c'$ of the segment against a partner word simultaneously satisfying
$$
 \begin{aligned}
 &|g|\le C_4 a,\quad |c'|\le2^{C_4a},\quad
                   3^{\max(0,-g)} c'\in\mathbb Z,\\
 &R(v_{:i})\le 2^{C_4a}\quad(0\le i\le l),\quad
                     \Delta_l\ge-C_4a,\\
 &\text{no affine meeting strictly before }l .
 \end{aligned}                                                       \tag{4}
$$
Take any sufficiently large fixed $C_4=C_4(A,B,c)$ for the application below. At ties DOUBLE (2) gives a nonzero integer of magnitude $2^{O_{A,B,c}(a)}<2^J$, since scores of edited-word intervals are $O_B(a)$. Fix the edit positions and bit flips, inserted or deleted prefix, and the segment. Compare the edited segment to independent Bernoulli-$p$ digits. Beyond the cost (2) for the original segment, the possible deterministic initial bits and flips change probabilities by a factor at most $2^{O_B(a)}$ since there are only $O_B(a)$ affected digits. Now apply (3) with this additional factor and with $z=-C_4a$. The number of edits, segments and candidate transformations combined is at most $2^{O_{A,B,c}(a^2)}$ using the site choices. Since $l\ge P=a^{12}$, the negative exponential in $l/J$ absorbs all losses. This proves (4) with high probability.

## 4. Ordinary lifts

Use the lifts of EXACT §3, conditioning on the retained good reference set at bounded cost. Again, any shorter-clock or small-delay last-entrance witness with delay $u\le b/3$ would first meet after date $N$. Use the alignment starting at $d=\max(0,-u)$ on the target and $z_0=\max(0,u)$ on the partner, of total length $l=i-d$ up to the first meeting.

If $l\ge P+4F$, use (4) **on the selected edited word itself** from $d$ to $N$, with no further deletion. Indeed $N-d\ge P$. The aligned gap $g$ is $O_B(a)$ by EXACT (4). The partner has deleted only $z_0\le b/3$ letters, so all its aligned prefix intercepts are $O(n)2^{z_0}$. The target intercepts are also $2^{O_B(a)}$ by the strip. The full meeting thus gives $U=3^g V+c'$ with $|c'|\le 2^{O_B(a)}$ and the denominator in (4). The count difference at $N$ is at least $g-(i-N)=-O_B(a)$, with no earlier affine meeting. This violates (4) for large enough $C_4$.

In the short alignment of EXACT §3 use the same candidate count given the target prefix and one of the fixed descriptions from §2. The needed advantage through date $N$ is at least $.05k$. All earlier ties have nonzero integer offset of magnitude $2^{O_B(a)}$ by the intercept bounds. For comparison length at least $8J$ use (3) with $z=.05k$, and otherwise use DOUBLE (3) with bounded distortion. The result is $O(e^{-c_5 k})$ per candidate for $n$ sufficiently large, since $J/k\to\infty$. It beats the polynomial number of candidates upon choosing $B$ large enough. This use of descriptions rather than all Hamming edits for short alignments avoids paying $2^{O(a^2)}$ here.

## 5. Shortened horizon and final count

Apply EXACT §4 to the residue lists for $b/3<u\le\lfloor n/2000\rfloor$. To verify the probability bounds under the new law, replace the chunks intersecting the prescribed suffix of length $u-b$ (when positive) and the two selected interiors of length $\lfloor.99u\rfloor$ (when used) by unrestricted Bernoulli-$p$ chunks. By (2) the total cost is $\exp(O(1+u/a^2))$. The other chunks retain their conditional kernels, which depend on preceding letters only through the score at entry. For entering scores outside $[-a,a]$, define the kernel arbitrarily as a probability law if the original process would not reach them. This upper comparison retains every original path with the stated domination factor.

In the sum over exterior letters in EXACT §4, at each removed interval insert its specified total score increment in the running score. All affected chunks were replaced in full, so the product of all remaining transition probabilities is independent of the removed interiors at their fixed counts and sums to one over the exterior letters. For the terminal suffix, any unused letters after it are simply summed out. In particular there is no factor from the total number of chunks of the trajectory. Each compared interior or suffix now has its Bernoulli-$p$ probability, and every interval score used there differs by at most $2C_0 a$ as before. The total change $\exp(O(1+u/a^2))$ is covered by the allowances in EXACT §4 with any fixed small $\xi>0$ at $u>300b$ and by a constant for $u\le300b$. The good-location argument, additive formula and conditional XOR estimate therefore give the same negligible total losses.

Each launch has probability at most $2^{-Hn+O(n/a^2)}$ by §1 and the polynomial reverse multiplicity of EXACT §5. Its exponentially small final loss to very long delays or a late half-height visit remains negligible. Thus the retained launches have cardinality at least $2^{Hn-O(n/a^2)}$ and satisfy all the restrictions of (1) including the additional trajectory bounds. This proves the lower estimate.

**Limit.** Both the strip constant and the first required length can be very large. The result does not supply all lengths for one fixed trajectory. It gives no fixed positive lower fraction of this set within the unconstrained growth population.

**Finite replay.** Run `python3 -B critical/check_band.py` from the packet root. This counts exactly $n$-bit launches at a separate small width $0<S_i\le\log_2 n$ without the later height conditions. For $n=18$ and $t=18$, 3,768 launches have strictly positive scores, 1,905 stay inside the band, and 479 also exclude all smaller arrivals with no incoming deadline. At $t=23$ the three counts are 2,652, 1,012 and 229. The computation follows the entire forward orbit of each smaller launch up to a previously certified suffix, with the cycle of one checked directly. It provides no threshold for (1).
