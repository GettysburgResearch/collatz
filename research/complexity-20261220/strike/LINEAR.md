# The sharp linear denominator threshold for the paired phase

**PROPOSED.** Use the pair cancellation and the two exit margins of [Bands §§1–2](BANDS.md). We add a count of long black stretches at their starting times and an application of the [p-adic Subspace Theorem, Theorem 9.2][st] to the changes of the dyadic approximants. The signed-list idea is related to [PR 246, Interaction §6][int]. Here the largest initial approximant may have arbitrarily large height. It disappears in an exact divisibility identity.

Let $w_i$ be independent fair bits, $q_i=\sum_{v<i}w_v$ and
$$
 R_n=\sum_{i<n} w_i 2^i 3^{-q_{i+1}},\qquad
       \theta=\log_3 2-\tfrac12,\qquad e(x)=\exp(2\pi\mathrm i x).
$$
For **every** $0<\epsilon<\theta$ and $F>0$,
$$
 \boxed{\displaystyle
  \left|\mathbb E\big[\mathbf1_{\{q_n=q\}} e(m3^{-j}R_n)\big]\right|
                        \ll_{\epsilon,F} n^{-F}}                 \tag{1}
$$
uniformly in integers $q,m,j$ with $3\nmid m$ and $0\le j\le(\theta-\epsilon)n$. The fraction is independent of F. The proof gives no practical threshold. Section 5 shows that the limiting fraction $\theta$ is sharp for (1).

## 1. Pairs and regularity

Take $n=2h$. For odd n, condition on the last bit and impose the preceding count. The extra phase is then fixed, and (1) on the even part with $\epsilon/2$ suffices for large n. Put
$$
 \alpha=m3^{-j},\quad Q_i=q_{2i},\quad b_i=Q_{i+1}-Q_i,\quad
 \lambda=\log_2 3,\quad d_i=2i-\lambda Q_i,\quad
 z_i=\alpha 2^{2i}3^{-1-Q_i}.
$$
As in Bands, call date $0\le i<h$ white if $\|z_i\|_{\mathbb R/\mathbb Z}>1/100$, black otherwise. Given the pair sums, each white mixed pair costs a factor at most $\kappa=\cos(\pi/100)$ by the independent fair swap. For totals W of white dates and M of white mixed dates,
$$
 \left|\mathbb E\big[\mathbf1_{\{q_n=q\}}e(\alpha R_n)\big]\right|
              \le\mathbb E\kappa^M,\qquad
 \mathbb E\big[\kappa^M ((1+\kappa)/2)^{-W}\big]=1 .
$$
The second identity uses predictability of the color before the fresh pair sum. Thus $W>B\log h$ contributes $O_F(h^{-F})$ on choosing B sufficiently large. Unmarked logarithms are natural in this note.

Call counts regular if the Q increment on every interval of length $l\ge L_0=\lceil(\log h)^3\rceil$ lies between $(1-\epsilon/8)l$ and $(1+\epsilon/8)l$. Failure costs $O(h^2e^{-c_\epsilon L_0})$. In particular the Q increment on such intervals is at least $.9l$ and the d increment at least $l/5$. The sharper constants are used only at the final cut.

Each maximal black stretch has one dyadic rational u, with
$$
 2^{2i}u\in\mathbb Z,\qquad v_3(u)\ge1+Q_i,\qquad
                |\alpha-u|\le (3/100)2^{-d_i}                   \tag{2}
$$
throughout. Indeed $u=3^{1+Q_i}2^{-2i}k_i$ for the nearest integer $k_i$ to $z_i$, and consecutive black dates have $3^{b_i}k_{i+1}=4k_i$ by rounding. The conditions are sufficient as well. We allow $u=0$ with $v_3(0)=+\infty$. Always $u\ne\alpha$ by the valuation of $\alpha$.

## 2. There are boundedly many long stretches outside a small event

A long stretch has length at least $H=\lceil h^{4/5}\rceil$. Set $D=\lceil h^{1/10}\rceil$. Consider a long stretch $[t,s]$ followed by at least D more dates in the range, and put
$$
       V=v_3(u)-1,\qquad P=\log_2\frac{3}{100|\alpha-u|}.
$$
Either $[s+1,s+D]$ contains at least $(\log h)/1000$ whites, or on a regular path
$$
                 0\le V-Q_s\le4D,\qquad 0\le P-d_s\le4D.        \tag{3}
$$
This is the exit argument in Bands §2. To recall its scope, if a margin exceeds $4D$ its constraint in (2) persists for D more dates. A later black stretch $[a,b]$ there, truncated if needed, has a rational v. If $v=u$, the valuation cannot recover after a violation, and a real violation at $s+1$ rules out $b\ge s+1+L_0$ by regularity. If $v\ne u$ and $b-s\ge L_0$, the common denominator $2^{2a}$ gives spacing at least $3^{1+Q_b}2^{-2a}$ under a persistent valuation, or $3^{1+Q_s}2^{-2a}$ under persistent real precision. The respective upper bounds from (2) are $.06\,2^{-d_s}$ and $.06\,2^{-d_b}$. In both cases $b-s\le10(a-s)$. Hence the full D dates cannot be covered by w whites and at most $w+1$ such black stretches unless $D\le20^{2w+1}(1+L_0)$, by successively extending the covered length. This proves the alternative even for the initial rational zero.

On $W\le B\log h$ only $O_B(1)$ long stretches can use the white alternative because their following D-date windows are disjoint. At most one long stretch ends too late for the test.

For (3), expose a black stretch at its **start** t, including a possible start at zero. This is a stopping time in the pair sums seen strictly before t. The rational u and both targets V and P are known. Infinite V precludes (3). Otherwise (3) puts s in a known interval of length $O(D)$ by $2s=d_s+\lambda Q_s$, and puts $Q_s$ in a known interval of length $O(D)$. Intersect the date interval with $s\ge t+H-1$ and the allowed range. At the first possible integer date in this intersection the count must lie in an interval of length $O(D)$, since counts change by at most two per date. Given the history, the increment to that date is binomial with at least $2(H-1)$ trials. Thus the conditional probability of the long stretch satisfying (3) is
$$
                          O(D/\sqrt H)=O(h^{-3/10}).              \tag{4}
$$
No regularity or color condition is imposed on the fresh bits in calculating this upper bound.

There are at most $1+\lfloor B\log h\rfloor$ starts on the event of interest. For any fixed k chosen start indices the probability that all exist and give long stretches satisfying (3) is at most $(C h^{-3/10})^k$ by successive conditioning. Each earlier test is known at the next chosen start. Taking the union over those index choices, and k large in terms of F, shows that outside probability $O_{B,F}(h^{-F})$ the regular paths with $W\le B\log h$ have at most $K(B,F)$ long stretches. All other dates together have length $O_B(H\log h)=o(h)$.

## 3. Eliminate the initial rational

Suppose regular paths with $W\le B\log h$ and this bounded number of long stretches exist for arbitrarily large h, allowing $m,j$ to vary. Pass to a sequence with the number fixed and all start and end dates divided by h convergent. Order the long stretches $[t_i,s_i]$ chronologically and write $u_i$ for their rationals. We have
$$
            t_1=o(h),\qquad t_i-s_{i-1}=o(h)\quad(i\ge2).
$$
The limiting intervals cover $[0,1]$. Take k to be the **last** interval of positive limiting length. Then $s_k/h\to1$, $s_k-t_k\gg h$, and
$$
        d_{s_k}-\lambda j
           \ge (2-\lambda-\lambda\epsilon/8)s_k
                    -(2-\lambda-2\lambda\epsilon)h
           \ge\lambda\epsilon h                                 \tag{5}
$$
for large h. Ignore later intervals.

For each $2\le i\le k$ write
$$
       u_i-u_{i-1}=3^{1+Q_{s_{i-1}}}2^{-2t_i}V_i,\qquad
                      V_i\in\mathbb Z,\quad |V_i|\le 2^{o(h)}.   \tag{6}
$$
Integrality follows from (2) at $s_{i-1}$ and $t_i$. For the size, both rationals are within $2^{-d_{s_{i-1}}+o(h)}$ of $\alpha$ since the dates differ by $o(h)$. Multiplying by $2^{2t_i}3^{-1-Q_{s_{i-1}}}$ proves the bound.

Set
$$
 E=3^j 2^{2t_k}(\alpha-u_k),\qquad
 Y_i=3^j 2^{2t_k}(u_i-u_{i-1}).
$$
All are integers, $E\ne0$, and (2) gives $|E|\le(3/100)3^j2^{2t_k-d_{s_k}}$. Most importantly,
$$
      E+\sum_{i=2}^k Y_i
         =2^{2t_k}m-3^j2^{2t_k}u_1
                    \ \in\ 2^{2(t_k-t_1)}\mathbb Z .             \tag{7}
$$
There is no height cost for m or $u_1$ in this divisibility assertion.

## 4. Separated magnitudes

Group the $Y_i$ with equal limiting $t_i/h$. Omit groups whose sums vanish and pass to a subsequence on which the other groups are fixed. For a retained group let a be its first index and b its last index. Its sum has the form
$$
         Z=3^{j+1+Q_{s_{a-1}}} 2^{2(t_k-t_b)} V,
             \qquad V\in\mathbb Z,\quad 1\le |V|\le 2^{o(h)}.
$$
Indeed these are the common powers from (6) and the remaining exponents differ by $o(h)$. Consequently
$$
             \log_2|Z|=\lambda j+2t_k-d_{t_a}+o(h).
$$
Successive retained groups decrease by exponential factors by regularity. The last retained group exceeds $|E|$ by an exponential factor since $s_k-t_k\gg h$. If no group remains, (7) is already impossible by (5) and $t_1=o(h)$.

Use the integer vector of E and the retained group sums Z. At infinity and three take coordinate forms. At two replace the E coordinate by the sum of all coordinates. These fixed systems are independent at each place. The product of all the local absolute values is at most
$$
  2^{-2(t_k-t_1)} |E|\prod_{\rm groups}|V|
         \le 2^{\lambda j+2t_1-d_{s_k}+o(h)}
         \le 2^{-\lambda\epsilon h/2}.
$$
Here the powers of two and three in each Z cancel, and $|E|_3\le1$. The maximum coordinate size is at most $2^{O(h)}$, so the [p-adic Subspace Theorem][st] places the vectors in finitely many proper rational subspaces. A nonzero rational linear relation recurring infinitely often is impossible by the separated magnitudes, using its first nonzero coefficient in decreasing order of size. This contradiction proves that the remaining event of §2 is empty for large h. Together with §1 this proves (1).

## 5. Sharpness

Take $m=1$, $j=\lfloor\theta n\rfloor$ and $q=\lfloor n/2+\sqrt n\rfloor$. The count event has probability $\asymp n^{-1/2}$ by Stirling. Except for an event of probability smaller than every inverse power, all prefix counts differ from half their length by at most $n^{2/3}$, and all suffixes of length at most $n^{3/4}$ have deviations at most $n^{9/20}$, by binomial tails. For a prefix of length $l\le n-n^{3/4}$,
$$
         l\log_3 2-q_l\le\theta l+n^{2/3}
                                   \le\theta n-\tfrac12\sqrt n .
$$
For the other prefixes on the imposed count event use the suffix bound to get $l\log_3 2-q_l\le\theta l-\sqrt n+O(n^{9/20})$, with the same conclusion. Hence $3^{-j}R_n\ll n3^{-\sqrt n/2}$ there. The phase expectation is asymptotic to the count probability. This excludes the endpoint fraction in (1).

[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
[int]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/coordinator/INTERACTION.md
