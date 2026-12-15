# Uniform size of the support at an unscaled root

**Proposed written theorem, with the source qualifications of [the coordinator's cover](../coordinator/COVER.md) and [BLOCKLAW](BLOCKLAW.md).** The normalization here is different. The intercept is measured in absolute units at the target. We use the grouping and pole argument of the coordinator, first **averaged over a whole octave of targets**. The passage to a single arbitrary root uses a new cut and a short trit observation. We need neither clock recovery nor small Rényi orders as inputs.

[PR 229, SHARP](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md) already gives the neighborhood order in the target-normalized coordinate, uniformly for arbitrary stopping sets. [PR 230, COVER](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/COVER.md) gives a localized estimate and a critical Hausdorff result. [PR 234, CONTENT](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CONTENT.md) even calculates the limiting neighborhood constant for the first-hit log residual at each fixed target. The point here is to remove the target factor in the **absolute intercept** for strict words, allow repeated visits, and establish an octave average for all bounded intercepts. The subsequent [zero-margin examples](CRITICAL.md) show why the normalization matters.

Use the notation of [ENTROPY](ENTROPY.md), and the strict law of BLOCKLAW. For $0<p<1$ define $K_y(p)$ to be the closure of the intercepts $\beta_w$ of legal inverse words at the positive integer $y$ satisfying
$$
           S_j=j-\alpha q_j>p j
$$
at every positive prefix length. Here $\alpha=\log_2 3$, and as in ENTROPY we put $\rho=1-22\alpha/35$. Write $V_r$ for an open $r$-neighborhood in the line.

**Theorem.** Uniformly in all positive integers $y$ and $N\ge 2$,
$$
       |V_{2^{-N}}(K_y(\rho))|\ll N^{-1/2}.                        \tag{1}
$$
The bound has no factor growing with the target. For $3\nmid y$ the reverse bound holds with an absolute positive constant. Indeed the strict intercept law sits on this set, and (6) of ENTROPY at order two gives the reverse bound by Cauchy–Schwarz on the occupied bins. Its support alone therefore has the same two-sided bound, regardless of which additional words are included in the closed set.

Consequently the entropy formula of ENTROPY holds for **every order $s\in[0,\infty)$**, with order zero the logarithm of the number of occupied bins. The upper bound follows from (1) by monotonicity in the order. The lower bound follows from (6) of ENTROPY by using any larger order above one. In particular $P_y^\circ\{p_{y,N}(b_N)\le \sqrt N\,2^{-N}/R\}\ll 1/R$ for all $R\ge1$ just by counting. The earlier proof of a weaker power bound in ENTROPY used a different input, the finite simultaneous decoder.

## 1. An octave average with no score constraint

Throughout this note logarithms are to base two. For each fixed $C\ge1$ let $B_y(C)$ be the closure of **all** legal inverse intercepts $\beta\le C$ at $y$, including arbitrary lengths, repeated visits and even roots. We claim
$$
  \frac1Y\sum_{Y\le y<2Y}|V_{2^{-N}}(B_y(C))|
                      \ll_C N^{-1/2}\qquad (Y\ge4C+4).             \tag{2}
$$
Only the upper bound is asserted here. Constants in §§1–3 are allowed to depend on $C$.

For a word of $t$ steps ending at source $x$ in outward order, we have $T^t x=y$, grade $n=Q_t(x)$, $h=3^n2^{-t}$, and
$$
          \beta=y-hx,\qquad
          \frac{Y}{2x}\le h\le \frac{2Y}{x},\qquad
          \frac{hx}{y}=\prod_{\substack{0\le i<t\\T^ix\ {\rm odd}}}
                   \frac{3T^ix}{3T^ix+1}\ \ge 1-C/Y.             \tag{3}
$$
**Bounded multiplicity.** For each fixed $x$, only $O_C(1)$ dates $t$ qualify in this entire target octave. In fact each earlier visit to the octave at an odd state contributes a factor at most $1-1/(6Y+1)$ to (3). There can be only $O_C(1)$ such occurrences before any qualifying visit. An even visit is followed by a state below $Y$, and before the next visit there must be an odd departure below $Y$, with at least the same loss. These departures for different even visits are distinct. This proves the bound including the last visit.
## 2. The averaged seed estimate

Index an odd-ending outward word by its total odd count $n\ge1$, so $x$ itself is odd. For $L\ge1$ and integer $H\ge1$ form $U_{y,n}$ as the union of
$$
                 [\beta,\beta+Lh]\cap[0,C+1]
$$
over the above words with $x<Y2^H$. We have
$$
         \sum_{Y\le y<2Y}\sum_{n\ge1}|U_{y,n}|
                         \ll_C Y L^{1-\theta}\sqrt H               \tag{4}
$$
for an absolute $\theta>0$. Here are the changes to [the coordinator's seed proof](../coordinator/COVER.md#1-large-seed-intervals-at-all-depths). They matter because even at fixed $n$ the source cutoff and the target both vary on potentially huge scales.

At each covered point and for each $(y,n)$ choose a word of least $t$. Group its source in the octave $X\le x<2X$ with $X=Y2^b$. We may include negative $b$ if $x<Y$. The total cost for all $x\le 4Y$ is $O_C(Y)$ by bounded multiplicity and clipping. In large octaves put $m=\lfloor b/3\rfloor$, $d=\min(\lfloor\log L\rfloor,\lfloor m/2\rfloor)$. At most $O(Y2^m)$ source and date pairs have $t<m$, by summing over the roots and using binary branching. Each costs $O_C(\min(1,L2^{-b}))$.

For $t\ge m$ group by state and count after $d$ forward steps as in that proof. The largest integer $x^*$ in the group satisfies $0\le x^*-x<2^d$, and has the same terminal root, grade and time. Thus $\beta^*=y-hx^*$ still belongs to $[0,C]$. Even without a first-visit restriction there are only $O_C(1)$ such terminal pairs per $x^*$ by (3). At each pair all the original intervals cost $O_C(\min(1,L2^{-b}))$ together.

Use $v=x^*$ if it is even, $v=x^*+1$ otherwise. Then $1\le v-x\le 2^d\le L$. If $v$ has merged in count and state with $x^*$ by $m$, it has the same terminal pair. Strip its initial $e=v_2(v)\ge1$ even steps. They end before time $t$ because $n\ge1$. The resulting odd source is no larger than $x$, and its word at time $t-e$ has intercept $\beta-h(v-x)$ in $[0,C]$. Its interval covers the original one by $2^e L-(v-x)\ge L$, contrary to least time. Thus $x^*$ is odd and its adjacent pair fails to merge by $m$. No check of earlier visits is necessary.

The maximal-class and conditional pair calculation in the cited seed proof gives density $\ll 2^{-c d}/\sqrt m$ for these maxima modulo $2^m$. It concerns binary digits only. The interval $[X,3X)$ is a union of complete periods, so the cost of this octave is at most
$$
  C_C(Y2^m+Y2^b 2^{-c d}/\sqrt m)\min(1,L2^{-b})
       \ll_C Y\min(L,2^b)^{1-\theta}/\sqrt b .
$$
Summing proves (4).

## 3. Poles on one path and the very large states

Write the odd increments of a fixed word in outward order as
$$
          \beta_i-\beta_{i-1}=h_i/3,\qquad
          h_i=3^i2^{-t_i},\qquad X_i=y_{w|t_i},
$$
where $t_i$ is the position of its $i$-th one, $\beta_0=0$. Thus $\beta_i=y-h_i X_i$, and $\beta_n=\beta$ even when the word has trailing zeros. Put $r=2^{-N}$ and consider $u\in[\beta+r,\beta+2r]$. With
$$
    z_i=-\log(u-\beta_{i-1}),\quad
    \ell_i=\log\left(1+\frac{h_i}{3(u-\beta_i)}\right),
$$
the intervals from $z_i$ to $z_i+\ell_i$ telescope to total length $\log(u/(u-\beta))$. In the octave $Y2^b\le X_i<Y2^{b+1}$,
$$
 z_i\le b+O_C(1)\quad\text{always},\qquad
 z_i=b+O_C(1)\quad(\ell_i>1),\qquad
 \ell_i\le t_{i+1}-t_i\quad (i<n).                               \tag{5}
$$
The first two follow from (3). For the last use $u-\beta_i\ge h_{i+1}/3$ and $h_{i+1}/h_i=3\cdot 2^{t_i-t_{i+1}}$.

For a positive integer $v$ in octave $b$ large, expose $m_b=\lfloor b/2\rfloor$ binary digits. Except for $O_\epsilon(Y2^{(1-c_\epsilon)b})$ values in this octave,
$$
 T^{m_b}v\le Y2^{(1-2\eta)b},
 \qquad
 \text{sum of complete odd gaps longer than }B
    \text{ during these steps}\le\epsilon b                       \tag{6}
$$
for some absolute $\eta>0$ and $B=B(\epsilon)$. This is the binary calculation in [the coordinator's pole proof](../coordinator/COVER.md#3-large-steps-on-a-single-telescope), now using $b$ only for the *excess* over the target scale. The interval still contains an exact number of complete periods, and the affine offset bound $(3/2)^{m_b}$ fits the stated height. Choose $\epsilon<\eta/100$ and $B>1$ correspondingly.

**Large terms.** Let $F=\sqrt N$. For each root discard those test points for which on some word there is a step $\ell_i>B$ with either $z_i\ge F$ and $X_i$ exceptional in (6), or $\ell_i>\epsilon\max(F,z_i)$. The sum of discarded lengths over roots is $O_C(Y e^{-cF})$. In the first case $b\ge F-O_C(1)$ and the length at each qualifying $(X_i,t_i)$ is $O_C(2^{-b})$. Use (6) and bounded multiplicity in the target octave. In the second case it is $O_C(2^{-b}2^{-\epsilon\max(F,b)})$ by (5). Sum over states and use bounded multiplicity again. Here $X_i$ cannot be arbitrarily small relative to $Y$ when it is on such a prefix, since $h_i\le 3C$ by its increment and $h_iX_i\ge Y/2$.

For a retained word and point the total cost from large steps starting below $F$ is $\le(1+\epsilon)F+O_C(1)$ by the consecutive intervals. At any large step starting at $z_i\ge F$ look forward from $X_i$ for $m_b$ steps. If all $i$ odd departures have been counted, the gaps $t_{j+1}-t_j$ for $j<i$ are all visible. Otherwise $k=i-Q_{m_b}(X_i)\ge1$ and $X_k\le T^{m_b} X_i$. Hence
$$
        z_k\le(1-2\eta)b+O_C(1)\le(1-\eta) z_i
$$
for $N$ large. Thus all earlier large steps starting in $((1-\eta)z_i,z_i]$ have their following gaps complete in the observed segment. By (5)–(6) these earlier lengths total at most $\epsilon b$, and $\ell_i\le\epsilon z_i$. Selecting the last remaining large step successively, the starting heights decrease geometrically. This bounds the total of all large steps by
$$
             (1+\epsilon)F+O_C(1)+3\epsilon N/\eta<N/8
$$
for large $N$.

**Very large states at any depth.** We still need to remove $X_i\ge Y2^H$ with $H=\lceil C_1 N\rceil$ and $C_1$ large enough. A count of distinct states alone could lose a factor depending on $Y$. Instead, on the entire word, write $h(s)=3^{q_s}2^{-s}$ for the slope at every raw inverse date $s$. We have
$$
                       \sum_{s=0}^{|w|} h(s)\le 2+6C              \tag{7}
$$
because the slopes on odd dates sum to $3\beta$, and intervening zeros give geometric tails.

Fix $b\ge H$. At indices in this octave satisfying (6), necessarily $t_i\ge m_b$ for large $b$, since reaching $y<2Y$ takes at least $b-1$ steps. Map each such $t_i$ to the distinct raw date $s=t_i-m_b$. The state there is $\le Y2^{(1-2\eta)b}$. By (3) the slope there is $\ge 2^{-1-(1-2\eta)b}$. Consequently
$$
                \sum_{i\ \mathrm{in\ octave}\ b,\ (6)}h_i
                    \ll 2^{-2\eta b}\sum_s h(s)\ll_C2^{-2\eta b}.
$$
For exceptional states the sum of all their $h_i$ over **all possible prefix pairs** $(X_i,t_i)$ and roots is $\ll_C Y2^{-c_\epsilon b}$ by (6) and bounded multiplicity. Since $\ell_i\ll h_i/r$, choose $C_1$ so that the first bound summed over $b\ge H$ costs $o(1)$ on each word, and the exceptional bound after summation costs $o(Y)$ over roots. We may remove $o(Y)$ roots for which the exceptional cost exceeds one. In fact both errors are exponentially small in $N$ after normalization. The uniform bound (7) is used on single words only.

Finally, for each $y,i$ take the supremum of $\min(B,\ell_i)$ over prefixes with $X_i<Y2^H$ and $\beta_i<u$, or zero. Its strict superlevel at height $v\in(0,B)$ is covered by the intervals in (4) at $L=\max(1,1/(3(2^v-1)))$. Integrating (4) over $v$ gives a bound $\ll_C Y\sqrt N$ for the total integral summed over all roots and indices, since $\theta>0$. On every retained test point with $\beta\ge\sqrt r$ the telescope has total at least $N/2-1$ and the above exclusions leave at least $N/4$ in the capped sum. This bounds the summed length of the unions of $[\beta+r,\beta+2r]$ by $O_C(Y/\sqrt N)$ including the part near zero and discarded sets. Two translates cover the open neighborhoods. This proves (2).
## 4. From all targets on average to each strict root

Take $p=\rho/2$. For any positive integer $x$, let $K_{x,d}(p)$ use only legal words as in $K_x(p)$ of length at most $d$. This finite set depends only on $x\bmod 3^d$, by the inverse formulas. With $C_p$ a large fixed constant,
$$
          K_x(p)\subseteq K_{x,d}(p)+[0,C_p2^{-p d}],
                       \qquad K_x(p)\subseteq B_x(C_p).           \tag{8}
$$
Indeed the strict absolute slope bound sums the intercept tail. Given $m\ge2$ take $d=\lceil (m+\log C_p+2)/p\rceil$. At $r_m=2^{-m}$ the function
$$
                     G_m(x)=|V_{2r_m}(K_{x,d}(p))|
$$
thus majorizes $|V_{r_m}(K_x(p))|$. Its trit mean is $\ll m^{-1/2}$ by (2) at $Y=3^d$ because the representatives $[3^d,2\cdot3^d)$ run through all classes once. Bounded small $m$ can be absorbed into constants.

Extend each finite strict word at $y$ by zeros forever, leaving its intercept unchanged. Put $M=\lfloor N/4\rfloor$ and on each such path choose the last $t$ with
$$
                         S_t-p t\le M .
$$
Then $M-1<S_t-p t\le M$, $M-1<t\le M/(\rho-p)$, and $S_t\le 2M$. At each $t$ the strip fixes at most one grade $j$. The remainder from that cut is strict for $p$, hence all intercepts arising with prefix $w$ at that cut lie in
$$
                    \beta_w+2^{-S_t}K_{y_w}(p).
$$
There are only finitely many possible cut words, so their compact pieces cover the closure too. Take $m=\lfloor\epsilon_1 N\rfloor$ for a sufficiently small constant $\epsilon_1>0$. Since $N-S_t\ge m$, the piece from $w$ has $2^{-N}$-neighborhood length at most
$$
                         A_w G_m(y_w).
$$
Sum this over all strict words and grades in the indicated strip, retaining the original requirement of legality at $y$.

When $3\nmid y$, (5) in ENTROPY, at $M$ instead of $N$, gives total $U_y(t,j)$ over the strip $O(1)$. Grades with $|j-t/2|>\sqrt t\log t$ have total $O(N^{-5})$ by the stronger tail in BLOCKLAW §1. For the remaining grades use (5) of BLOCKLAW without a binary observation, taking $\epsilon_1$ so small that $d$ fits the trit budget at every such $t$. Since the error is proportional to the trit mean, the resulting sum is
$$
              \ll\big(1+N\cdot N^{-10}\big)\int G_m\,dm_3
                              \ll N^{-1/2}.
$$
This proves (1) for unit roots. At a multiple of three all legal inversions are even forever, so $K_y(\rho)=\{0\}$.

The estimate (2) has no strictness or first-visit condition, but it is averaged. The last argument does use strictness at the individual root. [The construction at zero linear margin](CRITICAL.md) rules out a uniform version for all bounded intercepts at every positive root.
## 5. Every positive linear margin works

In fact for every fixed $0<a<\rho$, (1) holds for $K_y(a)$ with an implied constant depending on $a$. Thus (1) as an upper estimate extends by monotonicity to every positive linear margin. [The zero-margin construction](CRITICAL.md) shows this is sharp, even for first hits with bounded runs.

Use the same last cut as in §4 with $p=a/2$ and the initial requirement $S_t>a t$. We still have $S_t\le2M$, $t\asymp_a M$ at the cut. We must sum $A_w G_m(y_w)$ over $a$-strict prefixes in the cut strip, now with the test for the new $p$. Decompose such a word $w=v u$ at the last minimum of the **original** $D_t=22t-35q_t$. Thus $v\in\mathcal N$ is $a$-strict and $u$ is $\rho$-strict at $y_v$. The proof of (3) in ENTROPY, without the upper factor $\Lambda$, gives
$$
   \sum_{\substack{|v|=l,\ v\in\mathcal N,\ {\rm legal\ at}\ y\\
                   v\ {\rm is}\ a\text{-strict}}} A_v\ll_a e^{-c_a l}.
$$
Indeed the legal sources are in an interval of length $O_a(2^{S_v})$ at each grade, and their first $\lfloor a l\rfloor$ forward bits have at least $22/35$ ones in proportion by the weak minimum.

Terms with $|v|>M/2$ are exponentially small even after summing over all $O_a(M)$ possible suffix lengths, by the uniform strict row bound for $u$ and boundedness of $G_m$. For the other terms fix $v$. The strip for $u$ has upper level
$$
                 M'=M-(S_v-p|v|)\in[M/2,M]
$$
and width one. Apply the same central-grade LP calculation as in §4 at $y_v$ with this shifted level. The proof of (5) in ENTROPY is unchanged for a real $M'$ and this $p$ in place of $\rho/2$ there, since the binomial center is now $M'/(1-\alpha/2-p)$ and the lengths are comparable to $M'$. This bounds the suffix sum by $O_a(N^{-1/2})$ uniformly in $v$. The nonunit case has only an even suffix and is immediate. Sum with the displayed bound on $A_v$ to obtain the claim.
