# A quadratic extension in the parity drift

**Proposed refinement of [Beyond](BEYOND.md).** Keep its notation. For $p>\alpha$ sufficiently close to $\alpha$, put $a=\lambda p-1$. There is an absolute constant $c>0$ such that in the first-failure estimate one can take
$$
    \Pr_p(\text{first failure at }t)\le C_a\exp(-c a^2 t).         \tag{1}
$$
The prefactor may depend on a. Consequently for some absolute $c'>0$ the two-clock lower bound in Beyond holds for $N=n+\lfloor c'a^2 n\rfloor$. In particular, for all sufficiently small **fixed** $\varepsilon>0$,
$$
 \liminf_{n\to\infty}\frac1n\log_2
 \#\left\{\begin{array}{l|l}
  0<x<2^n &
   T^i(x)>x\quad (1\le i\le N)\\
          & T^i(x)\ne T^j(m)\quad (0<m<x,\ 0\le i,j\le N)
 \end{array}\right\}
 \ge h_2(\alpha)-O(\sqrt\varepsilon),\qquad
          N=n+\lfloor\varepsilon n\rfloor .                       \tag{2}
$$
All starts and clocks in the set are integers. The same lower bound holds in the top octave if the second test uses $j\le i$. No explicit constant is claimed in (2).

There are two changes to the proof. The initial segment fixes a residue of the translation, leaving polynomially many possible values even at long delays. A random walk estimate controls the cost of sparse mismatches on the scale $a^2$.

## 1. Only polynomially many translations

Use $w=zu$, $|z|=d$, $|u|=s=t-d$, $q=q(u)$, $b=q(v)=q+\ell$ as in [Beyond §1](BEYOND.md#1-quantifiers-and-first-failure). The chosen better history has $b\le q(w)$. At their common eligible endpoint,
$$
  3^q D(z)+2^d D(u)=D(w)\equiv 2^dD(v)\pmod {3^b}.
$$
Consequently $k=(D(u)-D(v))/3^q$ must obey
$$
       D(z)+2^d k\equiv0\pmod {3^\ell},\qquad |k|\le2t3^\ell.     \tag{3}
$$
Indeed $R(v)\le t$ and $R(u)\le t2^{S(z)}\le t3^\ell$ by the score comparison. Thus for each fixed z and $\ell$ at most $4t+1$ integers k are possible.

For $d\ge t/2$ the argument of Beyond already costs $C_a e^{-c a^2 t}$. To detail the constants, except at that cost $Q_d-\alpha d\ge ad/(2\lambda)$ by Hoeffding. For $s>0$ this forces a same-length excess $\ell\ge ad/(2\lambda)$ on the suffix u. In [Records §2](RECORDS.md#2-proof-of-the-first-assertion) take $\eta=c_0 a$ with small fixed $c_0>0$. Then $\mathbb E2^{-\eta S(u_0)}\le 1-c_1 a^2$ for one symbol by Taylor's formula with bounded remainder, since $\mathbb ES(u_0)=a$. The bound there on the probability of a count excess at least r becomes $C_a e^{-c_2 a r}$ because $(1-p)/p$ is bounded away from one. The case $s=0$ already needs a nonpositive score. Polynomial factors in t can be absorbed by decreasing c.

For $d<t/2$ condition on z. By (3), it suffices to prove a bound $C_a e^{-c a^2s}$ for the first visit in [Beyond §2](BEYOND.md#2-a-uniform-collision-estimate), uniformly in $\ell\ge0$ and k. Its input u retains the original independent law before imposing the witness constraints.

## 2. A uniform estimate on intervals

Let $W_i=S(u_{[0,i)})-ai$ for $0\le i\le s$ be the centered walk. Fix $\delta=1/100$. There is a sufficiently small absolute $b_*>0$ such that, except with probability $C_a e^{-c a^2s}$, **every** collection of at most $2H+2$ pairwise disjoint intervals of steps, with $H=\lfloor b_* a^2s\rfloor$, obeys
$$
                       \sum_{[i,j)} |W_j-W_i|\le\delta as .         \tag{4}
$$
Here and below it suffices to prove estimates for all sufficiently large s depending on a.

For a proof, set $R=D/a$ with a sufficiently large fixed D. Starting at zero, mark the first index when the walk has moved at least R in absolute value from its previous mark and repeat. The waiting times $\tau$ are independent with the same law, using the infinite walk. Their Laplace transform satisfies $\mathbb E e^{-\tau/R^2}\le\theta<1$ with absolute $\theta$. Indeed Kolmogorov's maximal inequality gives $\Pr(\tau\le R^2/16)\le\lambda^2/16$, since each increment has variance at most $\lambda^2$. Thus the probability of at least k marks after the initial one by s is at most $e^{s/R^2}\theta^k$. Take $k=\lceil\delta as/(6R)\rceil$. Increasing D makes this probability at most $e^{-c a^2s}$. On any interval we have
$$
             |W_j-W_i|\le2R+(R+2)\#\{\text{marks in }(i,j]\}.
$$
Each endpoint is within R of its preceding or coincident mark and each marked jump overshoots by at most two. Summing and taking $b_*$ sufficiently small in terms of D proves (4).

## 3. Zero-exponent steps occupy little time

Use the coupling, exponent $e_i$ and translation $c_i$ of Beyond §2. If there are more than H mismatches, reaching exponent zero at s already costs $C_a e^{-c a^2s}$ by the mismatch binomial bound there, since p stays bounded above $1/2$. Otherwise let r be their number. Impose (4).

Consider successive dates of exponent zero in a first visit at s. At a matched step starting with exponent zero the change of $\log_2|c_i|$ equals the score of that step. All other intervals between consecutive zero dates are excursions. Their number is at most r. For one excursion of length l with $r'$ mismatches let
$$
       B=\max_{0\le j\le l}|W_{i+j}-W_i|
$$
where i is its initial date. Every local prefix score on u is at least $-B$, and on v at least $-B-\lambda r'$. Thus the local R sums of Beyond are bounded by $l2^{B+\lambda r'}$. In the reverse formula
$$
       c_{\rm start}=2^l3^{-q'}c_{\rm end}
                           +R(u_{\rm loc})-R(v_{\rm loc})
$$
the first coefficient is at most $2^B$, since the local count $q'$ is common. The drop in $\log_2\max(1,|c|)$ is at most $B+\lambda r'+\log_2(1+2l)$. This includes the last excursion ending at $c_s=0$.

By (4) the B terms sum to at most $\delta as$, taking one maximizing prefix per excursion. By concavity the remaining terms sum to at most
$$
            \lambda r+r\log_2(1+2s/r)\le\delta as
$$
for sufficiently small a, interpreted as zero for $r=0$. The initial logarithmic size at the first zero-exponent date is nonnegative. Hence by telescoping, the score on the matched steps with zero exponent totals at most $2\delta as$. These steps form at most $r+1$ intervals. Applying (4) again shows their total length is at most $3\delta s$. If the first exponent-zero date is the final date, the set is empty and the same bound applies.

## 4. Enough separated swaps

As in Beyond put $P_i=\lambda\min(V_i,U_i+\ell)-i$. Each step changes P by at most one in absolute value. Over any interval its increment differs from the score of u by at most $\lambda$ times the number of mismatches there, by the minimum formula. In particular $P_s-P_0\ge(1-2\delta)as$ by (4).

Divide the positions into disjoint full blocks of even length $L\asymp\log(1/a)$, ignoring an incomplete tail. Pair adjacent bits within full blocks. Choose the constant in L large enough that the chance a block contains no mixed pair is at most $a^3$, using the independent pairs and p bounded away from one. Except with probability $C_a e^{-c a^2 s}$, at most $\delta as/L$ blocks contain no mixed pair. Indeed this is a binomial tail with exponent at least a constant times $as/L$, which dominates $a^2s$ for small a. This exception and (4) depend only on u. Discard them once before considering any guessed mismatch sets.

Fix a guessed set of $r\le H$ mismatches. A full block is usable when it contains no mismatch, its exponent is nonzero and it contains a mixed pair. For every remaining successful path there are many usable blocks with widely separated initial P values. To see this, consider the real levels from $P_0$ to $P_s$ and their first upward crossings by linear interpolation. The following list bounds the length of the set of levels first crossed outside usable blocks.

* Blocks containing mismatches, blocks with no mixed pair and the incomplete tail contribute at most $rL+\delta as+L\le3\delta as$, since the slope has magnitude at most one.
* All matched steps at zero exponent lie in at most $r+1$ intervals of total length at most $3\delta s$. The upward reach above the initial P in each interval is at most a times its length plus the maximal absolute centered prefix increment there. By (4) the latter terms sum to at most $\delta as$. These intervals therefore contribute at most $4\delta as$.

It follows that the union of intervals of radius L around the initial P values of usable blocks has length at least $as/2$. Take a maximal collection of such values with pairwise distances at least $2L+3$. Intervals of radius $3L+3$ about the selected values cover that union. Hence at least $c_3 as/L$ blocks are selected, for absolute $c_3>0$. Use the first mixed pair in each. Their P values are separated by at least three, regardless of chronological order.

For the conditional probability argument expose all bits in blocks with a guessed mismatch and the pair sums in the other full blocks. Also expose the incomplete tail. The usable blocks, their initial P values, the mixed pair positions and the collection chosen by a fixed greedy rule are now determined. Expose the remaining unselected orientations. Whenever the selected collection is sufficiently large, the independent unbiased orientations force a cost of at most $2^{-c_3 as/L}$ for the endpoint identity by [Beyond (5)–(6)](BEYOND.md#independent-swaps-on-separated-scales), ordering the changes by their P values. No conditioning on (4) is needed here. It served only to show that a successful path outside the discarded events must have such a collection.

There are at most $2^{s h_2(b_*a^2)}$ guessed sets. As $h_2(b_*a^2)=O(a^2\log(1/a))=o(a/L)$, this leaves a bound $C_a e^{-c a^2s}$ as required. Section 1 now gives (1). The prescribed extension in [Beyond §3](BEYOND.md#3-exponential-first-failure-and-ordinary-inputs) costs at most $\exp(O(N-n+1))$ with absolute constant as $a\downarrow0$. Choosing $c'$ sufficiently small proves the quadratic extension. Taking $a=\sqrt{\varepsilon/c'}$ and using smoothness of $h_2$ near $\alpha$ proves (2).

## 5. The exponential scale in (1) is sharp up to constants

Let $F$ denote the first failure date, with $F=\infty$ if none occurs. For some absolute positive integer L and all sufficiently large t,
$$
       \Pr_p(t<F\le t+L)\ \gg\ (1+t)^{-3/2}
                       \exp(-t\,D(\alpha\Vert p)),                 \tag{6}
$$
uniformly for $\alpha<p\le3/4$. Here $D(\alpha\Vert p)=\alpha\ln(\alpha/p)+(1-\alpha)\ln((1-\alpha)/(1-p))$ is binary relative entropy in nats.

Indeed [Sharp (2)](../logspace_audit/SHARP.md) gives an absolute H such that under the critical law $\mu_\alpha$ the mass of passing length-t words with $0<S_t\le H$ is $\gg(1+t)^{-3/2}$. For every such word of count q the likelihood ratio is
$$
      \frac{\mu_p(w)}{\mu_\alpha(w)}
       =\exp(-tD(\alpha\Vert p))
          \left(\frac{p(1-\alpha)}{\alpha(1-p)}\right)^{q-\alpha t}
       \ge \exp(-tD(\alpha\Vert p)).
$$
Append $L=\lfloor H\rfloor+1$ zeros, costing at least $4^{-L}$. The score becomes negative, so failure must occur within those L dates. This proves (6). By Taylor expansion $D(\alpha\Vert p)\asymp a^2$ near $\alpha$. Together with (1) this pins down the order of the exponential rate on bounded windows as the drift tends to zero. [Linear](LINEAR.md) improves the ordinary integer application by using two biases.
