# One corrected trit row measures both kinds of failure

**PROPOSED.** The following construction gives an elementary total-mass formula with an exponentially small increment error. Its split into two pieces detects the **same** variance as the copied Hankel error. In particular an extra cycle is retained even after arbitrarily many laps. The density identification uses repository draft inputs, specified below. We have no upper proving that all the excess reaches the pair $\{1,2\}$.

## 1. A finite row with two distinguished entries

Use the shortcut $T$, natural logarithms, $\nu=\log(2/\sqrt3)$, $\mu=\nu/\log2$, $P_i=3^i$. Write $r_i(x)$ for the representative of $x$ in $[1,P_i]$ modulo $P_i$. Define a function of period $P_i$ starting from $R_0=1$ by
$$
 c_i(x)=1+\frac1{3r_i(x)},\qquad
 R_{i+1}(y)=\frac12 R_i(2y)
 +\frac32\mathbf1_{y\equiv2\bmod 3}\ c_i((2y-1)/3)R_i((2y-1)/3).
 \tag{1}
$$
Omit the entire second term when the division is illegal. All entries are nonnegative rationals. Use
$$
 m_i=P_i^{-1}\sum_{y=1}^{P_i} R_i(y),\quad
 L_i=\sum_{y=1}^{P_i}\frac{R_i(y)}y,\quad
 B_i=R_i(1)+R_i(2)/2,\quad
 J_i=L_i-B_i
$$
with the split $B_i,J_i$ used for $i\ge1$. There is no choice of cap or input-dependent restart. The extra factor in (1) is evaluated at **the current depth**, with no extra trits beyond the usual shortcut conductor. Compare the [unmodified shortcut row][S], [odd harmonic trace][H] and [adaptive odd multiplier][A] of Shakov and collaborators. The exact cancellation below uses a different multiplier, and we claim no local divisibility properties for it.

**Mass and split.** There exist $m\in[1,\infty)$ and $a>0$ such that, unconditionally,
$$
 \begin{aligned}
 m_i&=m+O(e^{-ai}),\\
 L_{i+1}-L_i&=m(\log3+\nu)+O(e^{-ai}),\\
 B_{i+1}-B_i&=R_i(4)/4 \quad(i\ge1).
 \end{aligned}                                                     \tag{2}
$$
Write $f$ for eventual arrival at 1, $p$ for its natural mean. Under the mean, deadline and adjacent-change inputs in §4,
$$
 \boxed{\quad
  \frac{B_t}{m_t t}\to\nu p,\qquad
  \frac{J_t}{m_t t}-\log3\to\nu(1-p).\quad}                         \tag{3}
$$
This also gives a two-way calibration of the width-16 error in [COPY](COPY.md). Set $z_t=(J_t/(m_t t)-\log3)/\nu$. With the additional fixed-shift inputs there,
$$
 \frac{\sqrt t\,\eta_t^2}{N_t^2}
   - 2C\left(\sum_{j=1}^{15}a_j\right)z_t(1-z_t)\longrightarrow0.   \tag{4}
$$
Here $C=4\sqrt{\mu/\pi}$, $N_t=2^t/32$ and $\eta_t$ is the true copied-column error. No equality between the two finite tests is asserted. Under positive predecessor density, $p>0$ and a single failure forces $p<1$. Thus the **one-sided** inequality
$$
               \liminf_t J_t/(m_t t)\le\log 3                        \tag{5}
$$
would give full convergence. Equivalently one may try $\limsup_t B_t/(m_t t)\ge\nu$. Formula (2) alone allows many possible splits.

## 2. No loss on an internal edge

For positive $x$ put
$$
 d_i(x)=
 \begin{cases}
 1,& x\ \mathrm{even},\\
 c_i(x)/(1+1/(3x)),&x\ \mathrm{odd}.
 \end{cases}
 \qquad A_t(x)=\prod_{i<t}d_i(T^i x).
$$
One has $1\le d_i\le4/3$ and $d_i(x)=1$ for $x\le P_i$. The ordinary positive identity is
$$
                R_t(y)/y=\sum_{T^t x=y} A_t(x)/x.                   \tag{6}
$$
Indeed $y=T x$ has the parent $2y$ and, on the indicated residue, the positive odd parent $(2y-1)/3$. The factor for the latter after dividing by $y$ is exactly $d_i(x)/x$. This proves (6) by induction. For each fixed $x$, $T^i x\le (3/2)^i(x+1)-1$, so $A_t(x)$ stabilizes to a finite number at least one. This holds on *every* cycle, including a hypothetical additional one.

For $i\ge1$, the entries at 1 and 2 obey $R_{i+1}(1)=R_i(2)/2$ and $R_{i+1}(2)=R_i(4)/2+2R_i(1)$, proving the last identity in (2). The definition in (1) uses the periodic extension for $R_1(4)$.

## 3. Proof of the elementary mass formula

The row satisfies $\max R_i\le(5/2)^i$ and
$$
                 m_{i+1}-m_i=L_i/(6P_i).
$$
For the mean identity use that doubling permutes the trit residues, and the odd parents of the active entries run once through a complete period. Since $L_i\le(5/2)^i(1+\log P_i)$, the mean increments are summable and exponentially small. This proves the first line of (2).

We need a short-period approximation in **normalized** $L^1$ on $[1,P_i]$. For some $a>0$ there is a nonnegative $F_i\le R_i$ of period dividing $3^{\lceil3i/4\rceil}$ with mean error $O(e^{-ai})$. To see this, retain the row through $h=\lfloor i/8\rfloor$ and set $c_j=1$ at subsequent updates. This loses exactly $m_i-m_h$ in mean by positivity and mean preservation of the unmodified update. Expand those $i-h$ steps into inverse words. A word with $q$ odd maps has period dividing $3^{h+q}$ and mean $2^{-(i-h)}m_h$, since each single unmodified branch divides the mean by two. Drop the words with $q>5i/8$. Their total mean is exponentially small by the fair binomial tail. This proves the assertion.

Pull $L_{i+1}$ back by (1). All $1\le x\le P=P_i$ supply exactly $L_i$ since the weights on these parents are one. The increment is
$$
 \sum_{\substack{P<x\le6P\\x\ \mathrm{even}}} \frac{R_i(x)}x
 +\sum_{\substack{P<x\le2P\\x\ \mathrm{odd}}} \frac{R_i(x)d_i(x)}x .
$$
Removing $d_i$ costs at most $L_i/(3P)$, exponentially small. Replacing $R_i$ by $F_i$ costs $O(e^{-ai})$ since all denominators exceed $P$. The new parity-restricted functions have period at most $2\cdot3^{\lceil3i/4\rceil}$ with mean half the mean of $F_i$ by coprimality. On any subinterval their centered sums are bounded by a constant times that period, by nonnegativity and bounded mean. Partial summation thus gives
$$
 L_{i+1}-L_i=\tfrac{m}2(\log6+\log2)+O(e^{-a'i}).
$$
This proves (2) on decreasing the constant $a$. In particular the full harmonic row has a constant second term and an exponentially small remainder. The argument with the short-period approximation was applied **only beyond the first period**. An error small in normalized mean need not be small against $1/y$ at its beginning.
## 4. Realization on the ordinary positive integers

Use the proposed mean and late-arrival bound [PR 248, Renewal (1)–(2)][R] and just $o(2^k)$ adjacent changes on octave $[2^k,2^{k+1})$ for $f$, as in [COPY (1)](COPY.md). The latter can also be replaced by the fixed progression means of Renewal (2), after taking a fixed number of initial binary steps. No uniform power saving in an ordinary clock theorem is required.

### Average cost of the first trits

Let $\mathbb E_k$ denote the uniform law of $x$ on octave $k$. We first prove, uniformly in $t\ge l$ and $k$,
$$
         0\le\mathbb E_k[A_t-A_l]\ll(l+1)(8/9)^l.                   \tag{7}
$$
At date $i>k$ no correction is needed because $T^i x<3^i$. For $i\le k$ condition on $x=2^i z+b$, $0\le b<2^i$. The variable $z$ runs through $Z\le z<2Z$ with $Z=2^{k-i}$. With $q$ odd departures from $b$,
$$
 y=T^i x=3^q z+T^i b,\qquad y\le 3^q x/2^i+(3/2)^i-1.
$$
If $y>3^i$ is possible and $i\ge1$, then $Z\ge 3^{i-q}/4$. The representatives $r_i(y)$ run through distinct positive integers in each complete period of length $3^{i-q}$ in $z$. Thus their average reciprocal is $O((i+1)3^{q-i})$, by covering with complete periods. If $y\le3^i$ always, the increment is zero. Since $A_i\le(4/3)^i$, the average increment is at most a constant times
$$
             (4/3)^i(i+1)\mathbb E_b 3^{q-i}=(i+1)(8/9)^i,
$$
by the binary parity bijection. Date zero costs a constant. Summing proves (7). In particular the $A_t$ are uniformly integrable on these changing octaves, since $A_l\le(4/3)^l$.

For fixed $l$, $A_l(x)$ differs by $o(1)$ as $x\to\infty$ from the periodic function
$$
        M_l(x)=\prod_{\substack{i<l\\T^i x\ \mathrm{odd}}} c_i(T^i x).
$$
Its period divides $2^l3^l$ and its mean equals $m_l$. For the mean take $x$ uniform modulo $2^l3^l$. The $l$ binary departures are independent fair bits, independent of the initial trits. From a trit law of density $R_i$ modulo $3^i$, take the next fair branch and apply its multiplier before mapping. More explicitly, retain uniform lifts above the current $i$ trits through level $l$. The even map preserves uniform lifts, and the odd map sends uniform lifts of an input residue modulo $3^i$ to uniform lifts above its output modulo $3^{i+1}$. Its index three gives the factor $3/2$ in (1). Hence the weighted trit law is precisely $R_l$, proving the mean claim. The periodicity follows from the same dependence on the two residues.

Partial summation over an octave against the periodic centered mask $M_l-m_l$ gives
$$
 \sum_{2^k\le x<2^{k+1}}\frac{A_t(x) f(x)}x \longrightarrow m p\log 2
                    \qquad (\min(k,t)\to\infty).                   \tag{8}
$$
Indeed the centered partial sums of the mask are $O_l(1)$, and summing by parts costs $O_l(2^{-k}(1+\#\text{changes}))$. Use the natural mean for the unmasked sum, use (7) for the tails and finally send $l\to\infty$. The same argument works with $f=1$.

### An elementary lower bound on the time to the cycle

For any fixed $\epsilon>0$ the fraction of an octave reaching the pair by $(1/\mu-\epsilon)k$ tends to zero. Here is a way to see it that needs no mixing after transport. For $0<a<1/\mu$ divide $\lfloor ak\rfloor$ into a fixed large number $D$ of nearly equal integer blocks, so each length $b$ is less than $(1-a\mu)k/4$. At cumulative date $j$ we claim that $\log_2 T^j x$ is within $\delta k$ of $k-\mu j$ with high probability for any fixed small $\delta>0$. We include details of how the atypical sets are transported.

For an ordinary input octave $[Y,2Y)$ with $\log_2Y\ge (1-a\mu)k/2$, a block of length $b$ has fair binary parities. Apart from a set of proportion $O_A(k^{-A})$ for any prescribed $A$, its grade $q$ satisfies $|q-b/2|\le k^{2/3}$ and its affine remainder $U$ in $T^b z=3^q z/2^b+U$ is $\le k^{2A+4}$. Indeed the expected square root of $U$ is bounded by the geometric series with ratio $(1+\sqrt3)/(2\sqrt2)<1$, using the fair bits. The main term exceeds $Y/2^b$ up to equality. Hence the logarithmic error contributed by a good block is $O(k^{2/3})$.

For a given output $y$ and grade $q$ on the good set, the possible inputs lie in an interval of length $\le k^{2A+4}2^b/3^q$ by the affine formula. As $3^q\le2^b$ for all large $k$ on this set and $y\asymp Y3^q/2^b$, the fraction landing on that single $y$ is $O(k^{2A+4}/y)$ at fixed $q$. Sum over $O(k)$ grades. Consequently the good part of the output is bounded on each next octave by a polynomial times uniform probability there. This assertion also holds for an input already dominated by a polynomial times uniform probability on each of $O(k)$ octaves, by adding the input domination factors. Choose $A$ afresh at each of the fixed $D$ stages, larger than the previous polynomial degree plus three. The total discarded probability is $o(1)$, and the remaining path follows the stated height estimate at every endpoint since $D k^{2/3}=o(k)$. All octaves used satisfy the required lower bound on $Y$ for large $k$. The last height is still a positive multiple of $k$ in the logarithm. As the pair is absorbing, this proves the early assertion.

### The split

By (6), $B_t$ sums $A_t(x)/x$ on the starts reaching the pair by date $t$. All lie at $x\le 2^{t+1}$ since $Tx\ge x/2$. On octaves $k\le(\mu-\epsilon)t$ tending to infinity, the deadline misses only $o(1)$ of the eventual successes by [Renewal (1)][R]. On octaves $k\ge(\mu+\epsilon)t$ it captures only $o(1)$ by the preceding argument. These errors are uniform in the indicated joint ranges by the sequential criterion. By (7) all such vanishing proportions cost $o(1)$ in the weighted octave sums, including the single upper endpoint. Every octave costs $O(1)$, so the transition strip costs $O(\epsilon t+1)$. Apply (8) below the strip, divide by $t$, and let $\epsilon$ tend to zero. This gives $B_t/t\to m p\mu\log 2$. Subtraction from (2) proves (3).

[S]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity/shortcut-trace.md
[H]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/inverse/harmonic-trace.md
[A]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/inverse/adaptive-upper.md
[R]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
## 5. Finite audit

Run [trace.py](trace.py) with standard Python. It checks all 1,093 positive columns of (6) through depth 6 by direct forward iteration on the full possible source ranges. It also checks the periodic mask means through 6 and the exact pair and mean recurrences through 8. At depth 8 it obtains $m_8\approx1.386619540$, $B_8\approx3.608686756$, $J_8/(8m_8)-\log3\approx-0.222552037$. The last number has a large finite offset. No finite sign is a proof of (5).
