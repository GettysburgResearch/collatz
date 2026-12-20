# A lower bound past the input length, including unlimited incoming clocks

The interval between the two costs in this earlier argument is closed by [Ancestors](ANCESTORS.md). The alignment estimates here remain useful.

**PROPOSED.** Combine the Fourier upper bound in [Long](LONG.md) with a different coupling in each of two possible arrival ranges. This gives fairly close exponential rates for additional survival. We do not assume the high digits of the launch can be resampled. The bound is for genuine ordinary integers with **every** smaller starting value and **no deadline** for those competitors.

## 1. Result

Use the shortcut $T(2a)=a,\ T(2a+1)=3a+2$. For $0<x<2^n$, impose $T^i x>x$ at every $1\le i\le t$. Write $G(t;n)$ for these launches, $A(t;n)$ for the subpopulation satisfying also
$$
     T^j m\ne T^t x\qquad(0<m<x,\quad 0\le j<\infty).
$$
Earlier meetings at target dates $i\le t$ are included by extension. Put
$$
 \lambda=\log_2 3,\quad p=\lambda^{-1},\quad H=h_2(p),\quad
 \mu=1-\lambda/2,\quad
 L_*=(p-1/2)\log_2\frac p{1-p}=0.1012851561\ldots .
$$
With $k\to\infty,\ k=o(n)$ and $\log n=o(k)$,
$$
 \boxed{\quad
 Hn-L_*k-o(k)
     \ \le\ \log_2 |A(n+k;n)|
     \ \le\ \log_2 |G(n+k;n)|
     \ \le\ Hn-(1-H)k+o(k).
 \quad}                                                         \tag{1}
$$
Here $1-H=0.0500444728\ldots$. Thus the extra cost per step is between about 0.050 and 0.101 bits. For $k/n\to\delta>0$ sufficiently small, replacing the two outer expressions by
$$
         Hn-L_* k-O(\delta^2 n),\qquad
         Hn-(1-H)k+O(\delta e^{-c/\delta} n)
                                                                    \tag{2}
$$
works in the sense of lower and upper limits after division by $n$. The order is first $n\to\infty$, then $\delta\downarrow0$. All thresholds are ineffective. For the ratio to $|A(n;n)|$, the lower bound $2^{-(L_*+o(1))k}$ and upper bound $2^{-(1-H-o(1))k}$ hold for **all** $k\to\infty$ with $k=o(n)$ on using [Log](LOG.md) and its sources for the log range and bit-horizon count. The $G$ ratio has the same bounds. In the log range the sharper cost $1-H$ is attained up to a bounded multiplicative factor.

The upper side follows from Long. For the lower side we accumulate a reserve of $\mu k$ bits in the score before the launch runs out of binary digits. A fair continuation spends about that amount in the next $k$ steps. By concavity, paying for the entire reserve in advance costs more than spreading out the bias over all $n+k$ dates. This is the gap in (1). We prove that many such launches yield actual least ancestors by allowing a small loss of time and then recovering it from an extra buffer of steps.

### Source boundary

The alignment and residue restriction follow [PR 248, Quadratic §1](https://github.com/GettysburgResearch/collatz/blob/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220/growth/QUADRATIC.md), the initial string of ones is related to [Critical Records §1a](https://github.com/GettysburgResearch/collatz/blob/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220/growth/CRITICAL_RECORDS.md), and the last entrance argument to [Tail](https://github.com/GettysburgResearch/collatz/blob/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220/growth/TAIL.md). Compare [Linear](https://github.com/GettysburgResearch/collatz/blob/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220/growth/LINEAR.md), which handles both clocks through the tested horizon with an unspecified linear cost. We rederive the necessary facts. For (1)–(2) the arithmetic input is the Subspace Theorem as used in Long. We do not require an independent asymptotic for $|A(n;n)|$, a general all-time merger law or the stationary entropy lemma of [Flip](FLIP.md).

## 2. A continuation inequality with a retained terminal segment

In this proof $\epsilon>0$ is fixed and sufficiently small. Write
$$
  r=\lceil\epsilon k\rceil,\qquad s=k+r,\qquad T_0=n+s,
  \qquad t=n+k=T_0-r .
$$
The letter $T_0$ denotes a time, $T$ the map. Generate the parity word of length $n$ by forcing $r$ initial ones, then drawing independent Bernoulli-$P$ letters with
$$
  q=\left\lceil p(n-r)+(p-1/2+\epsilon)s\right\rceil,\qquad
  P=q/(n-r).                                                     \tag{3}
$$
In this argument $k/n$ is sufficiently small. In particular $P$ stays in $[p,0.7]$. Take $x\in[0,2^n)$ to be the ordinary integer selected by the resulting word. Use its **actual** next $s$ shortcut bits. Write $\mathbb P$ for this experiment and $\mathbb P^\circ$ for the comparison in which just the last $s$ bits are replaced by independent fair bits. Write $W$ for the entire $T_0$-word in either law.

For any event $F$ using only the letters at positions $i\ge\lfloor9n/16\rfloor$ of $W$, and any fixed $J\ge1$ with $J(s+10)\le n/C_0$, we have for all sufficiently large $n$
$$
 \mathbb P(F)\ \le\ C(n+1)\exp(C s e^{-cJ})\,\mathbb P^\circ(F)
                       + O(e^{-c_0 n}).                           \tag{4}
$$
Here $C,c,c_0,C_0$ are absolute, enlarging $C_0$ as necessary. The retained part of the original word can contain arbitrary information about the parities in its last seven sixteenths. This is a domination inequality, with no pointwise assertion after specifying the entire $n$-word.

Indeed apply Long §§2–5 with its word length $n$, its binary output parameter $s$, and $b=K=0$. The two adjacent bands can be taken from the first even position at or after $n/4$, with $\lceil n/16\rceil$ pairs each, both ending before $\lfloor9n/16\rfloor$. Retain all letters outside the bands. The starting count exceeds $n/16$ except at exponentially small cost by the lower bound on $P$ and the forced ones. For each good prefix and each fixed suffix after the bands the proof of Long (7) works unchanged, since the bands themselves are independent with constant bias $P$. Its $\beta$ has a positive uniform lower bound. The good-date argument is deterministic. The trigonometric majorant allows any location determined after the pair sums, prefix and suffix are given. Thus each specified output word has probability at most $C(n+1)2^{-s}\exp(C s e^{-cJ})$ over the bands. Sum over the allowed words for each fixed retained suffix, then average. This proves (4).

In the sublinear regime we take $J$ sufficiently large in terms of $\epsilon$ that the exponent $C s e^{-cJ}$ is less than an arbitrarily small fixed multiple of $\epsilon^2 k$. At fixed small $\delta$ take $\epsilon=\delta$ and $J=\lfloor 1/(4 C_0\delta)\rfloor$. This gives the same inequality when $\delta$ is sufficiently small. In each use below the reference probability has an exponential saving at least $c_1\epsilon^2 k$ up to polynomial factors, with $c_1>0$ absolute. The same fixed $J$ can handle all uses.

## 3. A population with reserve

For any word $w$ use $Q_i$ for its number of ones before $i$, and $S_i=\lambda Q_i-i$ for its score. Require that the unforced part through $n$ have exactly $q$ ones and all its nonempty prefix scores strictly positive, starting anew after the forced ones. This costs only a polynomial under $\mathbb P$, with probability at least $c n^{-3/2}$. The binomial atom at its mean is $\gg n^{-1/2}$, and a cyclic rotation after a minimum produces at least one positive rotation because the final score is positive.

Require also, for $0\le j\le s$, that the scores of the last $s$ letters through $j$ are at least $-\mu j-\lambda\epsilon s/2$. Under the reference fair law the probability of violating this is $O(s e^{-c_1\epsilon^2 s})$, by Hoeffding. This violation uses only the terminal segment, so (4) makes it negligible even compared with $n^{-3/2}$. Every retained word then has
$$
 S_i>0\ (1\le i\le T_0),\qquad
 S_d\ge(\lambda-1)r\ (r\le d\le T_0).                            \tag{5}
$$
This follows by (3), which buys at least $(\mu+\lambda\epsilon)s$ additional score by time $n$ after the forced ones. In particular $x$ grows strictly all the way through $T_0$.

## 4. What an early competitor must do

Set $Y=T^{T_0}x$. We rule out, apart from a negligible loss, a smallest ancestor $m$ of $Y$ among arrivals through $2n$ having arrival time at most $t$. We first consider $m\ge n$. A word of length $l\le t$ from such an $m$ stays at least $m$ through $l$ by minimality. Its log correction is at most $2n/(3m\log 2)<1$ in bits. Since $m\le x$ it has score at least $S_{T_0}-1$.

Use $D(w)=\sum_{i:w_i=1}2^i3^{Q_{|w|}-Q_{i+1}}$ and $R(w)=3^{-Q_{|w|}}D(w)$ as in the first note. Eligibility of $v$ at $Y$ means $2^{|v|}Y\equiv D(v)\bmod3^{Q_{|v|}(v)}$. All suffixes of an eligible word are eligible at the same endpoint, by the concatenation formula. If the arriving word has more ones than $W$, remove a prefix through its excess ones. The remainder has the same count as $W$ and is strictly shorter, hence has score greater than $S_{T_0}$. Among eligible words of length at most $t$ with count at most $Q_{T_0}$ take one of greatest score. Thus we have a word $v$ with
$$
           |v|=T_0-d,\quad d\ge r,\quad S(v)\ge S_{T_0}-1.
$$
It is nonempty and has all prefix scores positive, since deleting a negative-score prefix improves the score, and nonempty scores cannot be zero. We need only the congruence of this word, even if it has no positive ordinary realization.

Write $W=zu$ at position $d$. Put $b=Q_{|u|}(u)$ and $g=Q_{|v|}(v)-b$. Then by (5)
$$
    (\lambda-1)r-1\le S(z)-1\le\lambda g,\qquad g\le Q_d(W).       \tag{6}
$$
The endpoint congruences and the affine formula show that
$$
 c=\frac{D(v)-D(u)}{3^b}\in\mathbb Z,\qquad
        2^d c\equiv D(z)\pmod{3^g},\qquad |c|\le 3 T_0\,3^g .     \tag{7}
$$
Indeed $D(W)=3^bD(z)+2^dD(u)$, and multiplying the eligibility of $v$ by $2^d$ gives the congruence through $3^{b+g}$. The bound follows from $R(v)\le T_0$ and $R(u)\le 2^{S(z)}R(W)\le 2 T_0\,3^g$. Thus for each $d,g$ only $O(n)$ translations need be tried, after reading $z$.

Given such a candidate, run the aligned coupling from input $U=T^d x$ to the binary integer $V=3^{-g}(U-c)$. It has word $v$ through $|u|$ whenever (7) comes from that word, since $3^{b+g}V+D(v)=3^b U+D(u)=2^{|u|}Y$ and the residue specifying the parity word is unique. For a general test one needs just the first tape $u$ and the translation. As in Flip (2), the exponent gap $K$ starts at $g$ and makes a predictable mismatch jump $e-f$ on first and second parities $e,f$. On a successful test it ends at **zero**. For $d\le n$, after exposing $z$, jumps in the remaining dates before $n$ have upward probability $P$. Over the final $s$ dates the reference law has jump probability $1/2$ in either direction, conditional on a jump.

We next bound the existence of these witnesses without conditioning the first tape on its count, positivity or any success.

## 5. Long comparison before the binary horizon

First, whenever $d\le n$ and $g>2s$, the walk must reach a value at most $s$ by input date $n$ to be able to end at zero. For each $d,g,c$, with $c$ chosen after the prefix $z$, the conditional probability of this is at most $\exp(-c_2 s)$ by the biased exponential martingale. Indeed $\exp(-\xi(K-g))$ is a supermartingale for a fixed $\xi>0$ since $P\ge p$. This uses only the original iid letters after the cut and before $n$. When $d>n$ there are fewer than $s$ positions left, so $g>2s$ is impossible.

For $r\le d<3n/4$ assume now $g\le2s$. The probability that the gap ever reaches zero through input date $n$ is at most $\exp(-\xi g)$ by the same inequality. In the absence of such a return there are at least $c_3 n$ jumps through that date except with probability $O(e^{-c_4 n^{1/3}})$, uniformly in the translation. Here are details of that use of [Flip §5](FLIP.md).

* The interval has length at least $n/4$ and the exponent has magnitude at most $2n$. Choose a fixed large precision $m_0$. The proof of Flip (8)–(9) is uniform for any constant input bias $P\in[p,0.7]$ and uses no condition on the initial translation. It gives at most $n/16$ dates of finite valuation $\ge m_0$ by choosing $m_0$ large. Infinite valuation would mean a return to zero.
* On the remaining dates the same predictor costs at most $m_0+1$ errors per visit, including a possible unfinished visit. Since the set of those dates is predictable and each prediction has error probability at least 0.3, Azuma forces at least $c_3 n$ visits, adjusting the constant for one final visit.

The martingale from Flip §2 with $P\ge p$ also gives
$$
  \mathbb P\{K_{\text{at } n}\le s,\ M_{\text{at } n}\ge c_3 n
                \mid z\}\le \exp(\xi s-c_5 c_3 n)
$$
for suitable fixed $\xi,c_5>0$ and number $M$ of jumps. Choose $k/n$ sufficiently small. Now (6) and a polynomial union bound over the candidates exclude this whole range except at cost
$$
                 n^{O(1)}(e^{-c_6\epsilon k}+e^{-c_4 n^{1/3}})
                        =o(n^{-3/2}).                            \tag{8}
$$
No randomness of the actual continuation is needed here. Even if every date after $n$ were a downward jump it could not repair the gap on the retained paths.

## 6. Short comparison, with the reference law

For $d\ge3n/4$ it remains to consider $g\le2s$. Except at $O(e^{-c_7 n})$ probability there are at least $2s$ ones between $\lfloor9n/16\rfloor$ and $\lceil3n/4\rceil$ (exclusive of the right endpoint). Use the iid law before $n$ and take $k/n$ sufficiently small. Now $D(z)\bmod3^g$ uses only the last $g$ ones of $z$, with their absolute positions. **The entire list (7) is visible from the retained terminal segment.** The event that any of the tests from this list with $g\ge((\lambda-1)r-1)/\lambda$ reaches zero is therefore covered by (4), imposing the indicated number of ones as part of the event.

Under $\mathbb P^\circ$ expose the retained segment up through the cut. For each candidate, if $d\le n$, the gap reaching $g/2$ or below by date $n$ costs at most $\exp(-\xi g/2)$ by the biased supermartingale. Otherwise it enters the fair part above $g/2$. For $d>n$ it starts in the fair part at $g$. There the gap is a martingale with increments bounded by one, since whether a mismatch occurs is predictable. The probability of a downward deviation of $g/2$ or more within $s$ dates is at most $\exp(-g^2/(8s))$ by maximal Azuma. Thus the reference cost after a union over the polynomial list is at most
$$
                  n^{O(1)} e^{-c_8\epsilon^2 k}.
$$
Apply (4) with $J$ chosen as in §2 to get $o(n^{-3/2})$ also for the actual continuation. This use of (4) does not retain any of the orientations in the earlier mixing bands.

## 7. Ordinary size, unlimited clocks and distinctness

Combining §§3–6 leaves mass $\gg n^{-3/2}$ of launches $x$. The first $n$ letters have fixed count and number of initial forced bits. Each has probability $2^{-(n-r)h_2(P)}$ in this experiment. Thus their number is at least
$$
                   c_9 n^{-3/2}2^{(n-r)h_2(P)}.                 \tag{9}
$$
For each fixed $Y$ only $O(n^2)$ such launches are possible. Indeed the full count has $O(n)$ choices and $x=2^{-S_{T_0}}Y-R(W)$ with $0\le R(W)\le T_0$. In particular endpoints reached by an $m<n$ through $2n$ steps cost only polynomially many launches.

For each remaining $Y$, take the least positive $m$ arriving at $Y$ by $2n$ and its first arrival $l$. We have $m\le x<2^n$ and $t<l\le2n$ from the preceding exclusions. No state through $l$ can be less than $m$, since it too would arrive at $Y$ by the deadline. Nor can $T^i m=m$ for $1\le i\le t$, by minimality of $l$. Thus $m$ grows strictly through $t$. For fixed $m$ at most $2n+1$ values of $Y$ occur.

To remove the deadline use Long (3) at **one fixed small fraction**, obtaining some $\sigma>0$ such that
$$
   \#\{0<z<2^n:T^i z\ge z/2\ (0\le i\le 2n)\}
                        \ll 2^{(H-\sigma)n}.                     \tag{10}
$$
Indeed shorten the horizon to $(1+\delta_0)n$ rounded down for a sufficiently small fixed $\delta_0>0$. The exponent per input bit is $H-(1-H)\delta_0+O(\delta_0 e^{-c/\delta_0})$. Remove the $m$ counted in (10). This costs only $n^{O(1)}2^{(H-\sigma)n}$ original launches.

If a smaller integer reaches $T^t m$ at any time, it reaches $Y$. Take the last value $z<m$ on such a path before $Y$. The remaining length $j$ must exceed $2n$, by minimality of $m$ through that deadline. Its path after the start stays at least $m$ through date $j$, so $z$ belongs to (10). Since $m$ was retained, it drops below $m/2$ by date $2n$ and this occurs after $l$. Since $T z\le 2z$ and $T z\ge m$, we have $z\ge m/2$. Hence the first positive date $d_z$ with $T^{d_z}z<z$ exists and satisfies
$$
                         j<d_z\le j+2n .
$$
For each $z$ in (10) this gives at most $2n$ choices of $j$ and hence $Y$, regardless of $m$. Thus all these removals together cost only $n^{O(1)}2^{(H-\sigma)n}$ launches. They are negligible in (9) when $k=o(n)$ or the limiting fraction is sufficiently small. Every remaining $m$ belongs to $A(t;n)$, with no upper bound on the incoming clock. The multiplicity bounds yield
$$
              |A(t;n)|\ \ge\ n^{-O(1)}2^{(n-r)h_2(P)} .          \tag{11}
$$
The count is cumulative below $2^n$. The $m$ need not have exactly $n$ binary digits.

## 8. Exponents and a remaining issue

By (3) and Taylor expansion on a compact subinterval of $(0,1)$,
$$
 (n-r)h_2(P)
    =Hn-Hr-\log_2(p/(1-p))(p-1/2+\epsilon)s
                      +O(1+s^2/n).
$$
In the sublinear regime let $\epsilon$ tend to zero **after** taking the lower limit of the normalized log ratio. In the linear regime take $\epsilon=\delta$. This proves (1) and the lower assertion in (2). The elementary upper $|G(n;n)|\ll 2^{Hn}$ and the bit-horizon lower from the first note suffice to normalize (1) when $\log n=o(k)$.

The remaining factor of about two in the cost comes from the continuation experiment. The upper bound in (4) transfers typical behavior and sufficiently unlikely bad events from the fair comparison. It does not force the actual continuation to realize an exponentially rare **favorable** upward deviation at the fair large-deviation rate. A lower estimate for just such an event, jointly with a smaller initial reserve, could narrow or close the gap.
