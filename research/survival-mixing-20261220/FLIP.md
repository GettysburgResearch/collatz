# Changing one input bit of a survivor

**PROPOSED written theorem.** A different coupling from [Log](LOG.md). Log compares a distribution to a product, keeping a coarse record. Here the second input is an **actual deterministic edit of the first input**, with no external coins. We study empirical word frequencies across dates, with a simultaneous guarantee over the edit. Exact mergers have to be treated separately.

## 1. Statement

Use $T(2x)=x,\ T(2x+1)=3x+2$ and let $e_i(x)=T^i x\bmod 2$ and $Q_i(x)=\sum_{j<i} e_j(x)$. Set $\lambda=\log_2 3,\ p=1/\lambda$. The populations from [the first note](Collatz-Mixing-After-Survival.md) are
$$
 G_n=\{0<x<2^n:T^i x>x\ (1\le i\le n)\},\qquad
 A_n=\{x\in G_n:\nexists\,0<m<x,\ j\ge0,\ T^j m=T^n x\}.
$$
Sample $x$ uniformly on either. For
$$
        y=x+2^a g,\qquad 0\le a<n,\quad g\text{ odd},
$$
call a date $i\in[a+1,n]$ a fusion if $T^i y=T^i x$ **and** $Q_i(y)=Q_i(x)$. The first $a$ parity symbols agree and symbol $a$ differs. Integers of either sign are allowed in this comparison.

Fix $\epsilon,\eta>0$, a positive block length $l$, and arbitrary fixed $A,D>0$. Except on a set of probability $O(n^{-A})$, the following all hold **simultaneously** for $a<n,\ |g|\le n^D$.

* If there is no fusion, on every interval $I\subset[a,n)$ of length at least $\eta n$ the empirical distribution of pairs of length-$l$ parity words, starting and finishing in $I$, is within $\epsilon$ in total variation of
$$
           \operatorname{Bern}(p)^{\otimes l}
              \otimes\operatorname{Bern}(1/2)^{\otimes l}.        \tag{1}
$$
* If $a\ge\eta n$, there is no fusion. For $A_n$ and $0<y<x$, there is no fusion at **any** scale, by definition.

The same proof allows a prescribed family of at most $n^D$ odd multipliers with $\max_g\log(2+|g|)=o(n)$. In particular the bit and the direction of the flip may be selected after seeing $x$. For a uniform survivor, changing an interior bit changes the post-edit odd frequency from $\log_3 2$ to $1/2$, with disagreement density $1/2$. These are statements about a randomly selected launch and a uniformly scanned date interval. They do not assert statistical independence of the two full words.

For the $G_n$ result we give the reduction to iid symbols below. The $A_n$ result uses only the proposed $|A_n|\gg 2^{h_2(p)n}(1+n)^{-3/2}$ from [PR 248, Tail](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/growth/TAIL.md). The other external arithmetic input is the [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2), so the thresholds are ineffective.

### Sources and changes

* [PR 237, G10 and §§1–3](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/grid/BIASED_RELEASE.md) gives convergence in probability for a separately specified shift under an iid biased source, even with unrestricted binary unit. We need much smaller exceptional sets to select a bit and to condition on rare growth. We specialize the occupation and prediction arguments.
* [PR 244, Rematch §3](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/REMATCH.md) uses the binomial count in a long agreement before a return. Here **the next fixed number of symbols immediately after the run** is enough. This removes the need to enumerate a schedule of intervening runs. A separate arithmetic estimate deals with the exponentially large displacement created by editing an interior bit.
* [PR 233, Slopes §§1–3](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SLOPES.md) supplies the one-output stationary entropy argument. We include the needed case.

## 2. Experiment and clock

First work with iid Bernoulli-$p$ parity symbols of $x$. A prefix of $n$ symbols identifies its unique launch in $[0,2^n)$ since the parity transform permutes binary residues. We can extend the tape by iid symbols on $\mathbb Z_2$ without changing any test used through $n$. At the edit date start the comparison from
$$
 U_0=T^a x,\qquad Y_0=T^a y=U_0+3^{Q_a(x)}g.
$$
Use local dates $j$ after $a$, with parities $e,f$ for $U_j,Y_j$. At each date write $Y_j=3^{-K_j}U_j+B_j$ with $K_0=0$, $B_0=3^{Q_a(x)}g$. Then
$$
 K_{j+1}=K_j+e-f,\qquad
 2B_{j+1}=3^fB_j+f-3^{-K_{j+1}}e.                              \tag{2}
$$
The coefficients are known before exposing $e$. In particular $J_j=1_{\{e\ne f\}}=B_j\bmod2$ is predictable. At a jump the sign of the change in $K$ is positive with probability $p>1/2$. If $M_j=\sum_{i<j}J_i$, the process
$$
                 \exp(-\xi K_j+cM_j)
$$
is a nonnegative martingale with $\xi=\frac12\log(p/(1-p))>0$, $c=-\log(2\sqrt{p(1-p)})>0$ (natural logs). Thus
$$
       \Pr(\exists j:\ K_j=0,\ M_j\ge b)\le e^{-cb}.             \tag{3}
$$
Take $b=\lceil C\log n\rceil$ with $C$ arbitrarily large as needed for a prescribed polynomial error. A fusion corresponds exactly to $(K,B)=(0,0)$. At slope one, i.e. $K=0$, a nonzero $B$ gives exactly $v_2(B)$ agreements before a jump. This duration is known before reading their symbols.

## 3. No individual agreement of linear length at slope one

Except with probability $O(e^{-c_1n^{1/3}})$,
$$
          \max_{i\le n}|\lambda Q_i(x)-i|\le n^{2/3}             \tag{4}
$$
by the bounded-increment estimate. At a local date $j$ with $M_j\le b$ the second string's counts on every subinterval up to $j$ differ from the first string's by at most $b$. Let $D_u,D_v$ be the integer numerators of the affine offsets in the two local words of length $j$, as in §2 of the first note. Each summand is $2^i$ times three to the number of subsequent ones. Therefore
$$
              |D_u|+|D_v|\le 2^{j+O(n^{2/3}+b+\log n)}.
$$
At $K_j=0$ put $P=3^{Q_{a+j}(x)}g$ and $D=D_v-D_u$. Direct substitution gives
$$
                   2^j B_j=P+D .                                \tag{5}
$$
A nonzero translation allowing $r$ further agreements requires $2^{j+r}\mid P+D$. For $D=0$ this forces $j+r=0$. Otherwise apply the Subspace Theorem to $(P,D)$ with $X,Y$ at infinity and 3 and $X+Y,Y$ at 2. The product of absolute values is bounded above by
$$
  |g|\,2^{j+O(n^{2/3}+b+\log n)}\,2^{-j-r}=2^{-r+o(n)}.
$$
The height is at most $2^{O(n)}$. Thus $r\ge\delta n$ for fixed $\delta>0$ forces finitely many rational lines. On each, $v_2(P+D)$ is fixed since $P$ is odd and $P+D\ne0$. This proves $r=o(n)$ uniformly, for nonzero translations. Moreover if $a\ge\eta n$, (4) gives $|P|\ge 2^{a+j-n^{2/3}}>|D|$ for large $n$, ruling out zero translation as well. With (3) this proves the second bullet of §1.

The bound $o(n)$ per visit cannot just be multiplied by $O(\log n)$. The next step is needed even for a single edit chosen in advance.

## 4. Reading the count after a long agreement

Consider a nonzero visit at $K=0$ with $r=v_2(B)\ge\sqrt n$. Write $B=2^r V$, $V$ a binary unit. If there is room for this run and the next
$$
               h=\lfloor(\log_2 n)/8\rfloor
$$
symbols, mark the $h$ dates **immediately after** the $r$ agreements. This decision is made at the visit start. Call a mark sparse if at most $h/8$ of its dates are mismatches.

Conditional on the past before the visit, the probability of a sparse mark is at most $n^{-\gamma}$ for some absolute $\gamma>0$ and sufficiently large $n$. Indeed at the end of the run the translation is $3^Q V$ with $Q\sim\operatorname{Bin}(r,p)$. Reveal the first tape of the mark, independent of $Q$. The input residue modulo $2^h$ is determined. Each proposed mismatch subset specifies the second parity word there, hence also its residue. Their difference determines $3^Q V\bmod 2^h$, so it fixes $Q\bmod 2^{h-2}$ by the order of three. For a unimodal probability mass function, each residue class modulo $L$ has mass at most $1/L+2\max_j\Pr(Q=j)$ by comparing with the adjacent groups of $L$ terms on the two sides of the mode. Consequently the desired conditional probability is bounded by
$$
     2^{h h_2(1/8)}(2^{2-h}+O(r^{-1/2}))\le n^{-\gamma}.         \tag{6}
$$
One can take any $\gamma<(1-h_2(1/8))/8$. A binomial local bound without the residue-class sum would be insufficient at this value of $h$.

Use the following greedy scan. A visit starts at time zero or just after a jump.

* At a visit start with $K=0$ and $M_j<b$, use the known $r$. If $B=0$, stop. If $r\ge\sqrt n$ but there is insufficient room, count this as a final clipped visit and stop. Otherwise for $r\ge\sqrt n$ expose this entire run and its mark, then resume at the first **new visit start** at or beyond the end of that mark.
* At every other visit reveal through its jump or the horizon. Stop once the jump budget is exhausted, except for finishing a mark already selected.

All chosen blocks are disjoint, and initiation uses only exposed data. Before reaching $b$ jumps there are at most $b+1$ visits of any kind. One mark can skip at most **one** other visit of duration $\ge\sqrt n$, since the mark length is smaller than $\sqrt n$. Thus if at least $\delta n$ dates have $K_j=0$ before any fusion, outside the exceptional event of (3) and (4) there must be arbitrarily many chosen marks as $n\to\infty$. Here the $O((b+1)\sqrt n)$ dates in shorter visits, the jump dates and any one final clipped visit contribute $o(n)$ in all, by §3. At most $8(b+h)/h=O_C(1)$ chosen marks can be nonsparse, by the jump budget.

For any fixed $k$, the probability of $k$ or more sparse chosen marks is at most $\binom{b+1}{k}n^{-\gamma k}$. Use (6) successively at the designated visit starts, indexed by **order of selection**, with a missing mark treated as failure. There is no conditioning on the good events (3) or (4) in this estimate. First choose $C$ and then $k$ sufficiently large. We have proved for every fixed $\delta,R>0$
$$
  \Pr\left(\#\{j<n-a:K_j=0,\ B_j\ne0\}\ge\delta n\right)
                         =O_{\delta,R}(n^{-R}).                 \tag{7}
$$
In particular this works with no quantitative rate for the Subspace Theorem. On a path with a fusion there are no more nonzero visits at slope one afterwards.

## 5. Nearby slopes and the stationary limit

We detail this step since merely excluding the exact equality is insufficient in $\mathbb Z_2$. For $K\ne0$ let $v=v_2(3^{-K}-1)$, finite and at most $2+\log_2(2n)$ here. For $m\ge3$, $v\ge m$ implies $K\equiv0\bmod 2^{m-2}$. For a modulus $L$ use the periodic function $f(j)=1/L-1_{\{j=0\bmod L\}}$. The periodic sequence
$$
      d_j=p^{-1}\sum_{k\ge0}((1-p)/p)^k f(j-k)
$$
sums to zero over a period, has sum of absolute values over a period at most $2/(2p-1)$, and satisfies $p d_j-(1-p)d_{j-1}=f(j)$. Take it as the forward difference of a bounded periodic potential. Its expected increment at jumps is $f(K_j)$. Telescoping and Azuma give
$$
      \sum_{j<n-a} J_j1_{\{K_j=0\bmod L\}}
             \le n/L+O(n^{2/3})
$$
except with probability $O(e^{-c_2 n^{1/3}})$. Use the moduli $2^{m-2}$ up to the valuation bound. Weighting by $1+v$ yields
$$
 \sum_{j<n-a:\ m\le v_j<\infty}J_j(1+v_j)
             \ll n(m+1)2^{-m}+n^{2/3}\log(2+n)                   \tag{8}
$$
simultaneously, shrinking $c_2$ if needed. We use $v_j=\infty$ when $K_j=0$.

At each visit start $s$ of finite valuation predict the input tape by the T-parities of $-B_s/(3^{-K_s}-1)$ if this is binary integral, and by zeros otherwise. If there are $l'$ agreements then $(3^{-K_s}-1)U_s+B_s\equiv0\bmod 2^{l'}$, forcing at least the first $(l'-v_s)_+$ predictions to be right. Each visit including a final jump thus costs at most $1+v_s$ errors. Yet a predictable prediction errs with conditional probability at least $1-p$. Applying Azuma on dates with $m\le v_j<\infty$, and adding a possible unfinished visit, gives
$$
   \#\{j<n-a:m\le v_j<\infty\}
           \ll n(m+1)2^{-m}+n^{2/3}\log(2+n) .                   \tag{9}
$$
The error probability is again stretched exponential. This bound holds also with $K_0$ any integer in $[0,n]$ and any independent initial translation. The total exponent magnitude is then at most $2n$.

To see the consequence of (7) and (9), use empirical path measures on a macroscopic interval of dates, recording the future of $(U,Y,3^{-K},B)$ in the compact binary integers. In any limiting measure the dynamics (2) and stationarity hold by continuity and telescoping. At each fixed precision of the coefficients and for each fixed length of future input word, the empirical joint frequencies agree up to $o(1)$ with the product of the empirical coefficient frequencies and the iid input law, except with stretched exponentially small probability. Indeed split dates by residue modulo the word length, and apply a bounded martingale difference estimate for each test, say with deviation $n^{2/3}$. A union over $O(n^2)$ intervals is harmless. Thus in a limit the input has the iid parity law independently of the coefficients. Also the slope is almost surely different from one on nonfusing samples, since congruence to one modulo $2^m$ has limiting mass $O_\eta((m+1)2^{-m})$ by (7) and (9).

More explicitly, if the asserted polynomial exceptional bound for a given word test failed, choose an offending subsequence with probability at least $n^{-R}$ for some fixed $R$. Along it choose a further subsequence and individual offending records satisfying successively more of the fixed tests above, including (7) with successively smaller fixed $\delta$, using error exponent greater than $R+1$ where necessary. Compactness gives a limiting measure with all the stated properties and still failing the word test by at least $\epsilon$. The last $l-1$ dates of a scan do not affect this argument. The following lemma contradicts the failure.

## 6. Why the second tape must be fair

Write the limiting relation as $Y=A U+B$ and the joint word of length $m$ as $W_m=(E_m,F_m)$. The input $U$ has iid Bernoulli-$p$ parities independent of $(A,B)$, $A$ is odd, and $\Pr(A=1)=0$. At a mismatch the slope is multiplied by $3^{-1}$ or $3$ with probabilities $p,1-p$ given the coefficients. Otherwise it is fixed. Hence the subprobability law of $A$ restricted to mismatch is stationary for this random walk. Modulo $2^m$ it is uniform on each orbit by the maximum principle. Each orbit has $2^{m-2}$ elements for $m\ge3$, giving bounded density against Haar on the units. The first mismatch occurs almost surely, since equality of the infinite tapes would imply $(A-1)U=-B$, of conditional probability zero by non-atomicity. The slope is unchanged until that mismatch, so its full law is absolutely continuous by stationarity and a countable union over dates. It follows that $H(A\bmod 2^m)=m-o(m)$ by restricting to sets of arbitrarily large mass with bounded density.

Write $h$ for the entropy rate of the joint tape in bits. For every $b$,
$$
      I(A\bmod2^b;W_m)\le H(W_m)-mh=o(m).
$$
Indeed for $r$ successive blocks the entropy is at most $b+rH(W_m\mid A\bmod2^b)$, since initial slope and preceding words determine each new slope at that precision. Divide by $r$ and let $r\to\infty$.

Fix a nonconstant input prefix $w$ of length $d$. Start with the law conditioned on a different prefix $v$ of the same length and count and replace it by $w$ leaving the input suffix and coefficients alone. This gives the law conditioned on $w$, and changes $U$ by a fixed nonzero binary integer $D$, since the inverse branches have equal slope and distinct residues. The two output words together recover $A\bmod2^{m-v_2(D)}$ by their difference $AD$. Conditional on $v$, the slope retains its distribution and the mutual information estimate above remains $o(m)$ by the chain rule, as $v$ has fixed positive probability and is readable from $W_m$. Thus the changed output word has conditional entropy at least $m-o(m)$ given $W_m$. In particular given just the changed input word it has this lower bound. Average over $w$, then let $d\to\infty$, discarding mass $p^d+(1-p)^d$. This gives $H(F_m\mid E_m)/m\to1$. By stationarity the conditional block entropy is subadditive, so it is maximal at every length. This proves (1).

## 7. Returning to ordinary launches

For strict survivors $x\ge n$ the accumulated log correction is bounded, so $\lambda Q_n(x)-n\ge-O(1)$. The iid mass of any such word is at least a constant times $2^{-h_2(p)n}$. The size lower bounds of §1 and the first note therefore cost only $O(n^{3/2})$ in the transfer of bad-event probabilities, plus an exponentially small error for $x<n$. This uses no regularity of the conditioned word law. Take a union over the polynomial list of edits and use arbitrarily large $R$.

One consequence is isolation. For typical $x$ in $A_n$ no smaller positive $y$ in the edit list with $n-a\ge\eta n$ can itself belong to $G_n$. Indeed $Q_a(x)=pa+o(n)$ uniformly by (4), while (1) gives at most $(1/2+\epsilon)(n-a)+O(1)$ further ones in $y$. Take $\epsilon<p-1/2$. For $y\ge n$ this contradicts the necessary terminal bound. Small $y$ can be omitted with exponentially small cost over the polynomial list. For $G_n$ the same exclusion holds for both signs of edits with $\eta n\le a\le(1-\eta)n$. A typical survivor can still have an exceptional history of its own. This isolation theorem does not exclude a single permanent least ancestor.

## 8. Finite diagnostic on a fixed-count slice

Run **python3 -B edit_sample.py** for [the saved output](edit_sample.txt). This is a seeded sample with replacement, **not** a census and **not** the whole $G_n$ law. It uses the subpopulation of positive words with $q=\lceil pn\rceil$, whose size is $\gg 2^{h_2(p)n}(1+n)^{-3/2}$ by the rotation argument of the first note. The transfer in §7 applies also to this slice.

At each of the three chosen lengths, the code checks with integers that $\lambda q-n$ is smaller than every strictly positive score of a shorter word. Indeed for $j<q$ the best length is $\lfloor\lambda j\rfloor$ and for $j\ge q$ shorter lengths only increase the score. Rotate a uniformly shuffled word after the minimum partial score to get a positive one. This is the only positive rotation. Any other cut in that positive word would need a positive partial score strictly below the terminal one in order to be positive at the old endpoint. There is no shorter period, and each output therefore has exactly $n$ preimages under this construction. The code inverts each word to an ordinary launch and checks the full parity word. It toggles each bit from $\lceil n/4\rceil$ through $\lfloor n/2\rfloor$ inclusive. The original and edited frequencies and their disagreements are **averages of suffix proportions over edits**. The last two columns in the output are the median and 90th percentile over launches of the largest $|\text{edited proportion}-1/2|$ on their lists.

| Length | Launch draws | Edits | Original odd | Edited odd | Disagree | Edited strict survivors |
|---:|---:|---:|---:|---:|---:|---:|
| 84 | 1,024 | 22,528 | 0.569847 | 0.496340 | 0.508577 | 2,536 |
| 569 | 1,024 | 145,408 | 0.606533 | 0.499592 | 0.501404 | 20 |
| 1,054 | 1,024 | 270,336 | 0.612930 | 0.499800 | 0.500756 | 0 |

All three samples recorded zero fusions. For the growth checks the code saves work by rejecting a negative terminal score when $3^{Q_n(y)}(y+n)<2^n y$. This is sound because strict survival gives $T^n y\le 2^{\lambda Q_n(y)-n}y\exp(n/(3y))\le 2^{\lambda Q_n(y)-n}(y+n)$ for $y>n$. Remaining cases use direct iteration. Edits of the same launch are dependent. These observations give no effective asymptotic error or universal survival test.

