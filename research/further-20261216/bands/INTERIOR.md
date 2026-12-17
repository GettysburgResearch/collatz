# Two uniform Fourier bounds inside the range of a parity block

**Proposed written theorem with a finite mask input.** Use the
twelve-bit bound [Six (7)](SIX.md) and the summable pure-phase
estimate [Edge (7)](../pressure/EDGE.md). No Subspace Theorem
or hypothesis on inverse records is used. All logarithms are binary.

Let $w$ be uniform among b-bit words with k ones, and put
$$
  D(w)=\sum_{i=0}^{b-1}w_i 2^i3^{\sum_{l>i}w_l},\qquad
  \Phi_{b,k}(x)=\mathbb E e^{2\pi i xD(w)},\qquad \gamma=\log 3 .
$$
Write $\|x\|$ for distance to an integer and use infinite depth
at an integer. There is an open interval I about $1/3$ such that
for $k/b\in I$ and **all real x**, with
$d=-\log\|x\|$ and $d'=-\log\|3^k x\|$,
$$
 \boxed{\displaystyle
 |\Phi_{b,k}(x)|\ \ll\
 \left(1+\max\left\{0,\min(d,b-d),
                     \min(d',b-\gamma k-d')\right\}\right)^{-1/2}.} \tag{1}
$$
In the maximum discard the term of an infinite depth. The same
estimate holds if we additionally prescribe the last fixed number
of bits, or just their count, for every feasible prescription.
The constant can then depend on that number. The bound is useful
even at distances $2^{-o(b)}$ from the ends of the range. Its
uniformity in the real phase matters.

## 1. Reducing the phase along a word

Take $|x|\le1/2$ by periodicity. Write $q_i$ for the number
of ones in the first i bits. After those bits, set
$$
 S_i=2^i3^{k-q_i}x,\qquad n_i=\text{nearest integer to }S_i,
    \qquad z_i=S_i-n_i,\quad u_i=-n_i .
$$
Fix a half-open convention. On the remaining word the conditional
phase for its digit is $2^i x$. Thus, in the convention of Six §2,
the character with real and trit components $(z_i,u_i)$ applied to
the remaining digit divided by $3^{k-q_i}$ is exactly the required
character. A global conjugation compared to Six is harmless.
A prefix contribution to the full exponential depends on the
subsequent word only through its grade. Conditional on the grade
of a segment the order within it is uniform and independent of the
remaining order.

Call i active if $|z_i|\ge1/8$ or $3\nmid n_i$. Otherwise both
$z_i,n_i$ are multiplied by $2/3^{w_i}$ to give $z_{i+1},n_{i+1}$.
A time interval of h inactive positions thus has no reductions.
We will expose single bits in these intervals and blocks of length
12 at active positions. At a block reveal only its grade and
average its phase. By the triangle inequality, each possible
continuation is weighted by its conditional grade probability times
the modulus of this average. These weights are at most the true
conditional probabilities. The phase at the next boundary is
determined by the grade.

Here are three facts about exact grades. Choose nested closed
intervals around $1/3$ with successively smaller interiors, the
largest inside the region of the two mask estimates. Use I inside
the smallest, with a fixed positive margin. Call a remaining count
typical if its fraction belongs to the middle interval.

1. If there are m remaining bits, the count fraction is typical
   and the position is active, the total weight at this block is
   at most $\rho<1$ for all sufficiently large m. Indeed, sampling
   twelve bits without replacement differs in total variation by
   $O(1/m)$ from sampling with replacement at that fraction.
   The conditional orders at each grade are the same, so Six (7)
   and continuity give the estimate.
2. In a remaining word of length m with a typical prescribed
   fraction, averaging a block of length $t\le m/2$ at any fixed
   phase costs at most a constant times its iid grade-summed
   amplitude $G_t$ from Six, with the typical fraction as the
   iid parameter. The same bound applies to the absolute value
   of the whole remaining expectation. Indeed the grade
   probabilities have the binomial correction factor
   $\beta_{m-t,k'-q}/\beta_{m,k'}=O(1)$ for remaining grade
   $k'$, by the central binomial lower bound and the binomial
   maximum at that parameter.
3. The probability that **any** suffix of length at least l has
   atypical fraction is $O(e^{-c l})$, by the hypergeometric
   deviation bound summed over suffix lengths. This bound costs
   no factor b. It applies also to the total weight of histories
   stopped at their first such failure by the domination above.

## 2. A long inactive run must end with time to spare

Take T equal to either of the two positive minimum terms in (1)
and assume T large. Begin scanning from $s\le T/4$. Let j be the
first active position at or after s, taking $j=b$ if absent.
We claim, deterministically,
$$
                           b-j\ge T/4 .                           \tag{2}
$$
There is nothing to prove for $j=s$. During the preceding run
we have
$$
 n_j=2^{j-s}3^{q_s-q_j}n_s,\qquad
 z_j=2^{j-s}3^{q_s-q_j}z_s,\qquad |z_j|\le1/2.
$$

For the test at d, if $n_s=0$ then $|S_j|\le1/2$ gives $j\le d$.
Otherwise $3^{q_j-q_s}\mid n_s$ and
$|n_s|\le2|S_s|=2^{1+s-d}3^{k-q_s}$. Hence
$\gamma(b-j)\ge\gamma(k-q_j)\ge d-s-1$, which suffices.

For the test at $d'$, $3^{q_s}z_s=2^s z_0+L$ with L integral.
If $L=0$ then $|z_j|\le1/2$ gives $j\le d'+\gamma k$.
Otherwise $|3^{q_s}z_s|\ge1/2$ by $s\le d'/4$. Hence
$j\le s+\gamma q_j\le s+\gamma k$, which again proves (2).

## 3. The two ways to reach activity

Condition on the history at s with a typical remaining fraction,
and consider exits at $j-s\ge H\ge1$, where $H\le T/4$.
Use (2) and only exits with typical remaining grade.
We claim that the expected absolute value of the remaining
conditional transform at j, restricted to these exits, is
$$
                              O((1+H)^{-1/2}).                    \tag{3}
$$
Here the history up to j is sampled by ordinary exact-grade
bits, with no phase cancellation needed before j.

Put $r=v_3(n_s)$ and $w=-\log|z_s|$, with infinity allowed.
For $h=j-s$ and $q=q_j-q_s$ the two remaining distances are
$$
                      r-q,\qquad w-h+\gamma q .
$$
The first is the trit order and the second the real depth.
At exit both are nonnegative, and at least one is at most
three. Let R be their maximum. The remaining transform is
$$
                    O\big((1+\min(R,T))^{-5/4}\big).               \tag{4}
$$
For bounded R this is trivial. For large R use a block of length
$t=\lfloor\min(R,T)/16\rfloor$. If the trit order is large,
the real component is active and the trit component gives
no phase on this block. Use the real pure estimate of Edge.
If the real depth is large the trit component is a unit.
Removing the real part has error $O(2^{t-R})$ by
$D_t/3^{q_t}\le 2^t$ in the normalized character, and we use the
trit pure estimate of Edge. In both cases use fact 2 of §1 and
$t\le(b-j)/2$. These arguments include infinite R.

For each $1\le u\le T$, the event $R\le u$ forces both r,w
finite and
$$
                 |q-r|\le u,\qquad |h-(w+\gamma r)|\le(1+\gamma)u .
$$
Take the nearest integer to $w+\gamma r$ clipped to the possible
interval $[\lceil H\rceil,\lfloor b-s-T/4\rfloor]$ for h, omitting
the event if the interval is empty. This time is **deterministic
given the history at s**. Its bit count must be within $O(u+1)$
of r because a single bit changes the count by at most one.
On $m=b-s$ remaining bits with typical grade, the maximum atom
at a fixed time l in this range is $O(H^{-1/2})$. Indeed the
conditional mass is a product of two binomial atoms divided by
the central atom, hence $O(\sqrt{m/(l(m-l))})$.
We obtain
$$
                      \Pr(R\le u,\ h\ge H)\ll(1+u)H^{-1/2}
$$
on the exits under consideration. This avoids a second union
bound over possible dates. Summing (4) on dyadic shells up to T
now costs $O(H^{-1/2})$ because $5/4>1$. Larger values cost
$O(T^{-5/4})$. This proves (3).

## 4. Iterating the short runs

At stage i, starting at zero, scan from the current s to the next
active j. Use threshold
$$
                         H_i=T/(64(i+1)^2).
$$
If $j-s\ge H_i$ use (3) and stop. Otherwise expose a twelve-bit
block at j as in §1 and begin stage $i+1$ just after it. Stop
after $L=\lceil C\log T\rceil$ stages for C large enough that
$\rho^L\le T^{-1}$. Throughout these stages $H_i\ge1$ for large T
and $s\le\sum_i H_i+12L\le T/4$. By (2) all tested suffixes
have length at least $T/4$ at the exit, and at least $T/8$
even just after the block. Stop and bound trivially at any
atypical suffix tested, with total loss exponentially small
by fact 3. The surviving weight on entering stage i is at most
$\rho^i$. Therefore
$$
 |\Phi_{b,k}(x)|\ll e^{-cT}+\rho^L+
                \sum_{i<L}\rho^i H_i^{-1/2}\ll T^{-1/2}.
$$
This gives both estimates. For the last-bit prescriptions split
off the prescribed length J and grade l. The first block now has
length $b-J$, grade $k-l$, and frequency $3^l x$. The depth $d'$
is unchanged, and d changes by at most a fixed amount when it
is large. If it is bounded that test is trivial. The new grade
fraction stays inside the range of the proof after shrinking I,
and all bounded lengths can be absorbed in the constant.
Averaging over fixed terminal words proves the final assertion.

## 5. Larger intervals with a Diophantine input

With the hypotheses of [Pure](PURE.md), (1) holds throughout any
compact subinterval of $(0,1/\gamma)$. The two pure estimates in
(4) now follow from Pure (1). For fact 1 at an active position one
can just expose **two** bits. The mixed pair has phase difference
$\chi_{(z_i,u_i)}(1/3)$, whose distance in turns from an integer
is at least $1/24$. Indeed, for a trit unit it is at least $1/6$
by $|z_i|\le1/2$, and otherwise use $|z_i|\ge1/8$. The mixed
probability has a fixed positive lower bound on compact intervals.
Thus its two-order average of modulus at most $\cos(\pi/24)$
gives the required fixed contraction. The rest of the proof is
unchanged.
