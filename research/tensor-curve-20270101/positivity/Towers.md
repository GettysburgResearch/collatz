# Sharp cancellation on a tower and a stronger marked trit estimate

**Explore · PROPOSED.** Sections 1–3 are elementary. Section 4 uses the [Evertse–Ferretti interval theorem][ef]. Section 5 adds two stronger bounds conditional on the companion notes Columns and Aligned. The application is to the signed launches in [Clock](Clock.md). The critical small launches remain **OPEN**.

Let $G_i$ be independent positive gaps of law $\Pr(G_i=a)=2^{-a}$, $S_j=\sum_{i=1}^jG_i$ and $Z_n=\sum_{j=1}^n3^{j-1}2^{-S_j}$. Reduce powers of two by modular inversion. Write $e(u)=\exp(2\pi i u)$ and
$$
 D_0(n)=(\log n)^2,\qquad D_1(n)=(\log n)^2\log\log n.
$$
Fix $0<\rho<1$. Uniformly for $3\nmid h$, integer $0\le m\le n^{1-\rho}$ and any mark $|w|\le1$ of the total, we claim as $n\to\infty$
$$
 \boxed{\displaystyle
 \left|\mathbb E\,w(S_n)e\left(\frac{h Z_n}{3^{n+m}}\right)\right|
       \ll_\rho \exp(-c_\rho D_i(n)) .}                           \tag{1}
$$
Here $i=0$ without a Subspace Theorem and $i=1$ with the input in §4. Both bounds also hold conditionally on $S_n=s$ throughout $|s-2n|\le n^{1-\eta}$ for any fixed $0<\eta<1$, with constants allowed to depend on $\eta$.

Section 7 gives a sharp linear threshold for arbitrary polynomial savings in the marked characters.

[PR 246, Towers][towers] proves cancellation of arbitrary inverse powers by compactness. [PR 267, ColourRate][rate] and [ColourScales][scales] give respectively $D_0(n)/\log\log n$ and $D_0(n)$ in the exponent for the extra trit, the latter using Evertse–Ferretti. Here a long interval of small phases yields a **single sign bit**. The following estimate on full towers replaces compactness and the need to count short transitions after each exit.

## 1. A bound on every tower

Use the setup in [Towers §1][towers]. A tower satisfies $3\theta_{q+1}=\theta_q$ on the circle. Let $b_i$ be independent bits of probability $p\in[.49,.51]$ for one, and define
$$
 R_i=\sum_{0\le j<i}b_j,\quad
 F_L=e\left(\sum_{i<L}b_i2^i\theta_{R_{i+1}}\right),\quad
 K_L=\sum_g|\mathbb E\,1_{R_L=g}F_L|.
$$
Then $K_L$ is nonincreasing, since given $R_L$ the next factor depends only on the next bit. Throughout take $\tau=1/20$. Uniformly in towers with $\|\theta_0\|\ge\tau$,
$$
                    K_L\ll |p-1/2|+L^{-1/2}.                    \tag{2}
$$
The rate is sharp even on the constant tower $1/2$. There $F_L=(-1)^{b_0}$, so $K_L\ge|1-2p|$, and for $p=1/2$ it equals the maximum binomial mass at length $L-1$.

Call the values $B_i=2^i\theta_{R_i}$ quiet if $\|B_i\|\le\tau$. Use centered representatives for computations.

**One long quiet interval.** Call a length $L$ word typical if $|R_i-pi|\le L^{2/3}$ throughout. The failure probability is $O(e^{-c L^{1/3}})$ by the binomial bound. Suppose there is even **one** typical word with a quiet interval $[a,b]$ of length $d=b-a\ge L^{3/4}$, where requiring quiet only every other index starting at $a$ and ending at $b$ is also allowed. For that word write $Q=R_b$. The centered identities
$$
       3^{R_j-R_i}B_j=2^{j-i} B_i
$$
hold along successive required indices since the integer difference has absolute value at most $(9+4)\tau<1$. Consequently this tower has an approximating dyadic tower $\theta'$ satisfying
$$
     2^a\theta'_Q=0,\qquad
     \theta_Q-\theta'_Q=B_b/2^b \pmod 1.                         \tag{3}
$$
Indeed $2^b(\theta_Q-B_b/2^b)=0$ and $3^{Q-R_a}2^a(\theta_Q-B_b/2^b)=0$. The second equality uses the centered identity through the interval. The common order divides $2^a$. Specify the earlier entries by multiplication by three and all later ones by its inverse on the dyadic group of order $2^a$.

Put $t=a+\lfloor d/2\rfloor$. For **any** typical word with counts $R'_i$ and $0\le i<t$, we have $R'_{i+1}\le Q$ for large $L$ and
$$
 \begin{aligned}
 \|2^i(\theta_{R'_{i+1}}-\theta'_{R'_{i+1}})\|
   &\le \tau\,2^{i-b}3^{Q-R'_{i+1}}\\
   &\le 2^{-(1-p\log_2 3)(b-i)+O(L^{2/3})}\ll e^{-cd}.
 \end{aligned}
$$
The same approximation at $\theta_0$ gives $\theta'_0\ne0$. Write $2^r$ for the common order, $1\le r\le a$. Thus $F_t$ can be replaced in $K_t$ by the dyadic phase at a total cost $O(e^{-c L^{1/3}})$ by the triangle inequality over the count classes.

On this dyadic tower, all factors after $b_{r-1}$ equal one. The bit $b_{r-1}$ contributes exactly $(-1)^{b_{r-1}}$, regardless of the preceding count, since every tower entry has odd numerator. Condition on all earlier bits. With $P$ the binomial mass at length $t-r$, the sum norm over the remaining count is
$$
 \sum_j|(1-p)P(j)-pP(j-1)|
         \le |1-2p|+2p\max_j P(j)\ll |1-2p|+d^{-1/2}.
$$
Here $t-r\ge\lfloor d/2\rfloor$. Monotonicity proves the same bound on $K_L$ under the one-word premise.

**A first bound.** Take $d$ an even integer asymptotic to $L/(A\log L)$ for a sufficiently large absolute $A$. The previous argument applies if any typical word has a quiet interval of that length at even indices. Otherwise every typical word has $\gg A\log L$ active even indices, with $\|B_{2j}\|>\tau$. Condition on pair totals as in [Towers (4)][towers], leaving a possible last bit fixed. A mixed pair has two equiprobable orientations. Its averaged phase has modulus $|\cos(\pi 4^j\theta_{R_{2j}+1})|$, at most $\cos(\pi\tau/3)$ when active. Activity is known before the pair, so the conditional mean of the modulus at an active index is at most a fixed $\lambda<1$, including unmixed pairs. The expected product divided by $\lambda$ per active index is at most one by successive conditioning. This product uses only the pair totals. Although typicality can see the orientations, the event of too few active indices has probability at most that of atypicality. We get
$$
           K_L\ll |1-2p|+\sqrt{\log L/L}.                        \tag{4}
$$

**Removing the logarithm.** Write $l=\lfloor L/4\rfloor$. If either $[0,l)$ or $[2l,3l)$ is quiet on some typical word, the long-interval argument proves (2). Otherwise find the first active index in each range and start a block of length $l$ there. On either failure to find one, pay the probability of atypicality. On success the two blocks cost at most the square of the bound (4) at $l$, which is $O(|1-2p|+L^{-1/2})$. This proves (2). For this last use of consecutive blocks, and the longer products below, the following observation justifies conditioning.

## 2. How to multiply the bounds

A search for an active index looks only at the count so far and the index. Read single bits between selected blocks. At a selected start $u$ read just its length-$l$ total, leaving the interior unobserved. The choice to start the block and its length are known before reading it. Later decisions need only that total. Given the record of single bits and block totals, the block interiors are independent with their respective conditional count laws. All external phase factors and every mark of the final count are fixed. The block at $u$ uses the fresh tower
$$
                     \vartheta_j=2^u\theta_{R_u+j}.
$$
The conditional phase modulus $C$ after averaging that block interior has mean $K_l(\vartheta,p)$ before reading its total. For a prescribed sequence of requested blocks, each with an upper bound $\kappa_j$ at its start, the expectation of the product of their moduli on complete success is at most $\prod_j\kappa_j$. Integrate the last requested block first, bounding any failure by zero in this product. No conditioning on future typicality is needed.

## 3. Many blocks for a rational tower

Condition on $S_n=s$ and put ones at positions $s-S_j$, $1\le j\le n$, starting with position zero. This gives a uniform word of length $s$ with first bit one and $n-1$ further ones. The tower to use is
$$
      \theta_q=\frac{[h2^{-s}]_{3^{m+q}}}{3^{m+q}}\pmod 1.
$$
Indeed at bit $s-S_j$ the count including this bit is $n-j+1$. Generate the free bits with $p=(n-1)/(s-1)$ and later impose the count, at cost $O(\sqrt n)$ by the binomial mass at its mean. In the stated conditional range $|p-1/2|\ll n^{-\eta}$.

Take powers of 32 in
$$
             n^{1-\rho/2}\le L\le n/2.
$$
There are $\gg_\rho\log n$ such scales, with disjoint search regions $[L/16,L)$. Except with probability $O(e^{-c L^{1/3}})$ at each scale we have $|R_i-pi|\le L^{2/3}$ through $L$, allowing the fixed first bit. In each region seek an active index through $b=\lfloor .9L\rfloor$ and start a block there of length $\lfloor L/16\rfloor$. Under the count bound it must exist. Otherwise the exact quiet identity with $a=L/16$ would give
$$
       |B_b|\ge 2^{b-a}3^{-m-R_b}>1
$$
for large $n$. We used that $3^{m+R_a}B_a$ is an integer prime to three and that $m=o(L)$. By (2) each selected block costs $O(n^{-c_\eta})$. Section 2 and the union bound on atypical paths prove (1) with $D_0$, including the conditioning cost. To remove the conditioning and retain any mark of the total one can use $\eta=1/4$, since $|S_n-2n|>n^{3/4}$ costs $O(e^{-c\sqrt n})$ by the geometric moment bound.

## 4. More blocks by the interval theorem

We now use [Evertse–Ferretti, Theorem 1.2 and (1.7)][ef] with the rounding argument of [PR 267, WindowScales §3][window]. The mechanism differs from [ColourScales][scales] after locating the long runs. We use (2) once per separated active block, without encoding the changes between runs.

**Exceptional scales.** Fix $k\ge1$. At most $\exp(O(k))$ dyadic $L$ have **any** example as follows. Use any tower of §3 with $m\le .01L$, any bit sequence with $|R_i-pi|\le L^{2/3}$ through $L$ for some $.49\le p\le.51$, and at most $k$ maximal quiet intervals $[a_j,b_j]\subset[L/16,L)$, maximal relative to that region. Require every $b_j-a_j\ge L^{9/10}$, and their sum at least $.90L$. Here quiet is tested at every index. We can discard $L\le C(k+1)^{10}$ at a cost $O(1+\log(k+1))$ for a sufficiently large absolute $C$.

Order the selected intervals chronologically and write $t\le k$ for their number. Set $\gamma=\log_2 3$. On a quiet interval the following dyadic rational is constant by the exact quiet identity,
$$
             C_j=2^{-i}3^{m+R_i}B_i,\qquad a_j\le i\le b_j.
$$
At every such $i$ it is congruent to $h2^{-s}$ modulo $3^{m+R_i}$, using ordinary inverses of powers of two. Its absolute value is at most $\tau 2^{-b_j}3^{m+R_{b_j}}$ and $v_2(C_j)\ge-a_j$.

The valuations $v_2(C_j)$ strictly decrease. For consecutive selected intervals, equality of the two constants would extend the quiet condition through the intervening gap. Indeed for $b_j\le i\le a_{j+1}$ the later constant gives a representative of $B_i$ bounded in absolute value by
$$
        \tau\,2^{i-b_{j+1}}3^{R_{b_{j+1}}-R_i}
          \le \tau\,2^{-(1-\gamma p)(b_{j+1}-i)+O(L^{2/3})}<\tau .
$$
For unequal constants the difference is divisible at three by $3^{m+R_{b_j}}$ and has real absolute value at most $2\tau 2^{-b_j}3^{m+R_{b_j}}$ by the same bound. Its dyadic valuation must be less than $-b_j$. This proves the strict decrease.

Put $Y_j=C_j-C_{j+1}$ for $j<t$, $Y_t=C_t$. Every nonempty subsum of $Y$ is nonzero, since it is a nontrivial combination of the $C_j$ with coefficients in $\{-1,0,1\}$ and has a unique term of lowest dyadic valuation. Use coordinate forms at infinity and three. At two replace the last coordinate by the sum of all coordinates. The base-two logarithms of the local absolute values of these forms have the following upper bounds up to $E=2+2L^{2/3}$ per entry.
$$
\begin{array}{c|ccc}
        & \infty & 2 & 3\\\hline
 j<t & \gamma m-(1-\gamma p)b_j & a_{j+1} & -\gamma(m+p b_j)\\
 j=t & \gamma m-(1-\gamma p)b_t & a_1 &0
\end{array}
$$
The displayed entries sum to
$$
        -\sum_j(b_j-a_j)+\gamma(m+p b_t)\le -.075 L .
$$
For $t=1$ this contradicts the product formula since the numbers are integral away from two. Otherwise divide by $L$ and round the displayed entries upward to multiples of $1/(200t)$ to obtain $r_{jv}$. Their sum is at most $-.06$ and each has magnitude at most two. There are $\exp(O(t))$ arrays since each column before the last row is monotone on $O(t)$ possible values.

Write $\bar r_v$ for the column means, $c_{jv}=(r_{jv}-\bar r_v)/32$, $Q=2^{32L}$ and $\delta=1/(1600t)$. The weights sum to zero locally and $\sum_v\max_j c_{jv}<1$. Elsewhere use coordinate forms and zero weights. In [Evertse–Ferretti (1.3)][ef] the twisted height takes the local maximum after multiplying each form value in absolute value by $Q^{-c_{jv}}$. Thus
$$
             \log_2 H_Q(Y)\le L\sum_v\bar r_v+3E
                         \le -.02 L/t=-\delta\log_2 Q .
$$
Their (1.5)–(1.6) hold and (1.7) excludes $Y$ from the special proper subspace by nonvanishing of subsums. By their Theorem 1.2 either $Q\le t^{1/\delta}$ or it lies in one of $\exp(O(t))$ intervals $[Q_0,Q_0^\omega)$ with $\omega=\delta^{-1}\log(6t)$. Each interval and the small range contain $O(1+\log t)$ dyadic $L$. Summing over arrays and $t\le k$ proves the exceptional scale bound.

**Selection.** Use $k=\lfloor c_1\log\log n\rfloor$ with a sufficiently small fixed $c_1>0$. The exceptional set removes at most $O(\sqrt{\log n})$ scales of §3. It is independent of the sampled bits. At each remaining scale search greedily for $k$ disjoint active blocks of length $\lfloor L^{4/5}\rfloor$ in $[L/16,L)$, starting the next search just after the preceding block. Under the count bound of §3 these searches must all succeed. Otherwise the complement of the selected blocks and the short final remainder consists of at most $k$ quiet intervals. Discard those of length below $L^{9/10}$ and extend the others to maximal quiet intervals, merging repetitions. Their total length in the convention $b_j-a_j$ is at least
$$
           15L/16-O(k L^{9/10})>.90L.
$$
This contradicts the choice of scale. Each selected block again costs $O(n^{-c_\eta})$ by (2). The number of requested blocks is now $\gg_\rho(\log n)\log\log n$. Section 2 gives (1) with $D_1$.


## 5. Combining the estimate with Columns

**Additional input.** Assume the proposed bound (1) of [Columns](../reciprocity/Columns.md). Then the exceptional scales of §4 number at most $O(k^8\log(2k))$, so (1) of this note and its smoothing consequence below hold also with
$$
                    D_2(n)=\frac{(\log n)^{17/8}}{(\log\log n)^{1/8}}.
$$
This uses the argument inspired by Paper VII through that input. It does not rely on the conclusions of Paper VII.

Indeed, take the nondegenerate zero sum with terms
$$
                x_*=-2^L C_1,\qquad x_j=2^L Y_j\quad(1\le j\le t).
$$
Every proper nonempty vanishing subsum would give one among the $Y_j$ by complementation if needed. Use divisors
$$
  U_*=2^{L-a_1},\qquad
  U_j=2^{L-a_{j+1}}3^{m+R_{b_j}}\ (j<t),\qquad U_t=2^{L-a_t}.
$$
They divide by the valuation and congruence bounds above. Write $z_i=x_i/U_i$. All terms have magnitude at most $2^{2L}$ for large $L$ by the real bounds. The excess for $*,t$ in Columns at height parameter $2L$ is
$$
 \begin{aligned}
  \log_2\frac{|x_*|}{\gcd(U_*,U_t)}-\sum_{i=*,1,\ldots,t}\log_2|z_i|
    &=a_t-a_1-\sum_{j=1}^t\log_2|z_j|\\
    &\ge\sum_j(b_j-a_j)-\gamma(m+R_{b_t})>.07L .
 \end{aligned}
$$
Indeed for $j<t$ the two-constant difference estimate gives $\log_2|z_j|\le a_{j+1}-b_j$, and at $t$ the bound is $a_t-b_t+\gamma(m+R_{b_t})$. Thus Columns applies with $\delta=.03$ and dimension bound $k+1$ (increased by an absolute constant if necessary). Now set $k=\lfloor c_1(\log n/\log\log n)^{1/8}\rfloor$ with $c_1$ sufficiently small depending on $\rho$. At least half the scales remain and the same selection as in §4 proves the claim.


**Aligned version.** If the [Aligned](../reciprocity/Aligned.md) sharpening of Columns is used, in this application the number of exceptional scales is $O(k^7\log(2k))$. We restrict to $|p-1/2|\le 1/(k+1)$, which holds throughout the conditional range for the $k$ below and all sufficiently large $n$. In the notation $U_j=2^{t_j}3^{e_j}$ take $e_*=m+L/2$ as the reference level (not the exponent of $U_*$). Then
$$
 \sum_{j<t}|e_j+t_j/2-e_*|
 \le\frac12\sum_{j<t}(a_{j+1}-b_j)
             +kL^{2/3}+kL|p-1/2|=O(L).
$$
The term $j=t$ is also $O(L)$, and the marked term $x_*$ has ternary divisor exponent zero since $U_*=2^{L-a_1}$. This is the required alignment for the terms other than $x_*$. The discarded range $L\le C(k+1)^{10}$ still costs only $O(1+\log k)$ scales. Using $k=\lfloor c_1(\log n/\log\log n)^{1/7}\rfloor$ in the same selection then yields the further conditional rate
$$
                    D_3(n)=\frac{(\log n)^{15/7}}{(\log\log n)^{1/7}}.
$$

## 6. Signed ordinary launches

Here is a self-contained passage to the needed estimate, following [TritMix §§2–3][mix]. Write $Sx=(3x+1)/2^{v_2(3x+1)}$ for the map on positive odd starts and $B_n(x)$ for its total gap in $n$ steps. For an arbitrary interval $J\subset[X,2X)$, put $n=\lfloor(\log_2 X)/10\rfloor$. For $1\le m\le(\log X)^{1-\rho}$ and any residue $r$ modulo $3^m$, we obtain
$$
 \sum_{s,y}\left|
     \sum_{\substack{x\in J,\ x\ {\rm odd}\\B_n(x)=s,\ S^n x=y}}
      \frac{1_{x\equiv r\bmod 3^m}-3^{-m}}{x}\right|
    \ll_\rho 3^{-m}\exp(-c_\rho D_i(n)).                        \tag{5}
$$
In particular the basic fixed-trit input in [Clock §5](Clock.md) needs no external theorem, using $i=0$.

**Smoothing.** Put $M=3^{n+m}$ and take the joint probability $P(s,z)$ of $(S_n,Z_n\bmod M)$. Let $U$ average in $z$ among lifts of the same class modulo $3^n$, preserving $s$. We claim
$$
              \|P-UP\|_1\ll_\rho\exp(-c_\rho D_i(n)).
$$
Cut at $d=\lfloor .9n\rfloor$ gaps. Drop prefixes with $u=S_d<1.7n$ or real $Z_d>\exp(\epsilon D_i(n))$ and discard final totals $s>8n$. These cost $O(\exp(-c_\epsilon D_i(n)))$ in sum norm, before or after averaging. Use the geometric moment bound and $\sup_d\mathbb E\sqrt{Z_d}<\infty$, the latter by subadditivity and $\sqrt3/(2^{3/2}-1)<1$.

For each retained $u$, the integers $2^u Z_d$ are distinct on different words. After cancelling equal terms from the low end, the first unmatched binary position has odd coefficient. Counting integers in a progression gives an upper bound
$$
          2^{-u}+\exp(\epsilon D_i(n))/M
             \ll \exp(\epsilon D_i(n))/M
$$
on each residue mass of the retained prefix, using $m=o(n)$. Hence the sum of squares of its unnormalized Fourier coefficients is $O(\exp(\epsilon D_i(n)))$. Convolve with the tail at total $s-u$, scaled by $3^d2^{-u}$. The frequencies remaining after $1-U$ have reduced denominator in this tail of the form $3^{n-d+j}$ with $1\le j\le m$. Apply (1) with $\rho/2$ and the indicator of the prescribed total. Parseval and Cauchy–Schwarz bound the sum norm for each $(u,s)$ by
$$
          O_\rho\big(\exp(\epsilon D_i(n)/2-c'_\rho D_i(n))\big).
$$
Choose $\epsilon$ small and sum the $O(n^2)$ pairs.

**Passage to integers.** Dropping launches with $B_n(x)>4n$ costs exponentially little in $n$. The $4n$ shortcut parities then have at most $n$ ones, and the words are in bijection with residues modulo $2^{4n}$ by lifting one input bit at a time. For each reversed gap word of total $s\le4n$, the odd endpoint $y$ gives source
$$
                 x=2^s3^{-n}(y-Z_n).
$$
Legality is $y\equiv Z_n\bmod3^n$ since the final divisibility supplies all intermediate ones. Positive odd inputs to the inverse branches remain positive odd whenever integral. The finer condition $x\equiv r\bmod3^m$ asks for $Z_n\equiv y-3^n2^{-s}r\bmod M$.

Replace $y\in3^n2^{-s}J+Z_n$ by $y\in3^n2^{-s}J$. Since $Z_n=O((3/2)^n)$ in real size this moves $O(1)$ points per word on the coarse progression of step $2\cdot3^n$. The cost is $O(2^{4n}/X)$ since each weight is $O(1/X)$ and there are at most $2^{4n}$ words. Replace $1/x$ by $3^n2^{-s}/y$ throughout. The relative cost is $O(2^{3n}/X)$ by the same shift estimate, and total unsigned mass is bounded. All these errors are exponentially small.

At each $(s,y)$ the resulting centered count before weighting is $2^s(P-UP)(s,y-3^n2^{-s}r)$. For a fixed argument modulo $M$ there are $O(1+X2^{-s}3^{-m})$ odd $y$ in the range. Multiplying by $O(2^s/X)$ costs $O(3^{-m})$, giving (5).

The signed row in Clock uses the difference of the two centered trit indicators for residues 2 and 0. At a later date the label $(S^n x,B_n(x))$ determines the later clock, so (5) still bounds its sum norm. For dyadic $X>1$ and odd $x\in[X,2X)$, the cutoff $x\le2^{s+1}$ in that row is exactly $s\ge\log_2 X$. Summing over octaves from $X$ onwards costs at most $O(\exp(-c D_i(\log X)))$ after decreasing $c$, uniformly over dates in the low region of Clock. Even the stronger estimate is much larger than $1/X$ as $X\to\infty$. It cannot by itself eliminate the atom at a least failure of size $X$.


## 7. Sharp linear threshold for the primitive characters

Set $\beta=2/\log_2 3-1=0.261859\ldots$. With the interval theorem in §4, for any fixed $0<\epsilon<\beta$ and $A>0$ the left side of (1) is
$$
                   O_{\epsilon,A}(n^{-A})\qquad
                         (0\le m\le(\beta-\epsilon)n).            \tag{6}
$$
This includes the conditional version in the introduction with constants also depending on $\eta$. The exponent $\beta$ is sharp for such a uniform statement. This threshold concerns **characters**. The argument gives a smaller linear range for the sum norm.

**Proof.** Work on the full bit length $L=s=2n+O(n^{1-\eta})$, searching in $[1,L)$ with blocks of length $\lfloor L^{4/5}\rfloor$. Fix any $k$. If the search fails to find $k$ blocks on a typical word, the argument at the end of §4 gives at most $k$ maximal quiet intervals of length at least $L^{9/10}$ covering $L-o_k(L)$ indices. Since $pL=n+O(1)$,
$$
             \gamma(m+p b_t)\le 2n-\gamma\epsilon n+O(1).
$$
The same constants $C_j$ and table therefore give total at most $-c_\epsilon L$ before the $O_k(L^{2/3})$ errors. The construction needs no restriction on $m$ other than this budget and $m=O(L)$. All entries are $O(L)$. For clarity, repeat the rounding with $B$ the smallest power of two at least $L$. Divide by $B$ and round upward to a fixed mesh below $c_\epsilon/(16k)$, giving finitely many arrays with total $\le-c_\epsilon/4$. Center the columns and divide by a sufficiently large fixed $K$ as in §4. Use $Q=2^{KB}$ and $\delta=c_\epsilon/(8Kt)$. The same twisted height inequality holds for all sufficiently large $B$. Thus at fixed $k$ only finitely many $B$ are possible, which excludes the failed search for large $n$.

By (2) each successful block costs $O(n^{-\min(\eta,2/5)})$. Take $k$ large enough to cover $n^{-A}$ and the conditioning cost. This proves (6).

**Sharpness.** For $m\ge\beta n-O(1)$ set $s_*=2n-\lfloor\sqrt n\rfloor$, $h=2^{s_*}$ and $w=1_{S_n=s_*}$. This slice has probability $\asymp n^{-1/2}$ by the binomial formula and Stirling's bounds. On it the modular phase is exactly the real phase
$$
                e\big(2^{s_*}Z_n/3^{n+m}\big)
$$
since every denominator divides $2^{s_*}$. The conditional expectation tends to one. Indeed $\mathbb E\sqrt{Z_n}=O(1)$ in real size, so $\Pr(Z_n>n^2\mid S_n=s_*)=O(n^{-1/2})$, and below that cutoff the phase tends to one uniformly. This gives a marked lower bound $\gg n^{-1/2}$. If $m\ge(\beta+\epsilon)n$, instead take $s_*=\lceil2n+n^{3/4}\rceil$, $h=2^{s_*}$ and no mark. With probability tending to one $S_n\le s_*$ and $Z_n\le n^2$, giving an expectation tending to one.

**A linear range for the sum norm.** For fixed
$$
                0<\lambda<\frac{\beta^2}{1+2\beta}
$$
the smoothing estimate of §6 holds with $O_{\lambda,A}(n^{-A})$ for $m\le\lambda n$, and (5) holds with $O_{\lambda,A}(3^{-m}n^{-A})$ in that range. To see this choose
$$
             \frac{1+\lambda}{1+\beta}<v<1-\lambda/\beta,\qquad d=\lfloor vn\rfloor.
$$
The retained prefix can impose $u\ge\gamma(1+\lambda)n$ at exponentially small cost since $2v>\gamma(1+\lambda)$. Use a large fixed power of $n$ for the real cutoff on $Z_d$, then (6) with a sufficiently large saving on the tail since $\lambda<\beta(1-v)$. The remaining proof is unchanged. In the launch argument $3^m\le 2^{.1n}$, so even the parity tail at $4n$ leaves an exponential margin after this factor. For example the binomial lower tail at one quarter is at most $e^{-n/2}$ by Hoeffding's inequality.

## 8. Bounded checks

Run `python3 -B check_towers.py` here. This tests the exact dyadic formula for the sign bit, the recovery of a dyadic tower from a quiet interval, the rational tower formula on small compositions, and the arithmetic of the constants on quiet runs. The asymptotic bounds are proved above and do not follow from these tests.

[towers]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TOWERS.md
[rate]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/algebra/ColourRate.md
[scales]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/algebra/ColourScales.md
[window]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/algebra/WindowScales.md
[mix]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/TritMix.md
[ef]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf

