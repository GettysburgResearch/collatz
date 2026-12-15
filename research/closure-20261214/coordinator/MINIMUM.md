# One observation of the running minimum at the drift time

**PROPOSED written theorem with a single analytic input.** The height of the largest individual atom of the running minimum detects Collatz. Giving each atom its integer coordinate as weight distinguishes subpower and polylogarithmic convergence. The measurement uses no individual first-arrival time, no enumeration of competing inverse histories and no decisions about the infinite future. We obtain an exact local asymptotic in the subpower case. A simultaneous binary and ternary construction forces at least **two** powers of a logarithm in the weighted test.

We use [PR 231, RECORD_CONES (1)–(3)][r] with its dependencies. To pass from bounds on the first strict drop to bounds on the total time we also use a finite irrationality exponent, for example the explicit [LOG lemma][l]. All results in this note are conditional on the indicated research inputs. The ordinary conjecture is **OPEN**. Compare [PEAKS](PEAKS.md) for a terminal observation at one grade, and [SURVIVAL](SURVIVAL.md) for the upper tail at logarithmic deadlines.

[r]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[l]: https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sorted/LOG.md

## 1. The finite statistic

On positive integers use $T(2x)=x,\ T(2x+1)=3x+2$. Set $\nu=\ln2-\tfrac12\ln3$, $a_0=1024$ and
$$
 X=(4/3)^N,\qquad w(v)=(1-|v|)_+,\qquad
 G_N(a)=\frac1{\ln3}\sum_{\min_{0\le i\le2N} T^i x=a}
                  \frac{w(\log_3(x/X))}{x}.
$$
Thus $X/3<x<3X$ and the total mass tends to one by Riemann summation. The triangular weight removes a grade oscillation. Define
$$
          U_N=\max_{a_0\le a\le N} G_N(a),\qquad
          J_N=\sqrt N\max_{a_0\le a\le N} aG_N(a).
$$
Both maxima include nonunits. Write $d_a=\min\{i\ge1:T^i a<a\}$ and $\tau(x)=\min\{i\ge0:T^ix=1\}$ with $\infty$ for either missing visit. Let $L(a)$ be the natural density of $x>a$ first entering $[1,a]$ exactly at $a$.

**Theorem.** With the empty supremum taken as zero,
$$
            U_N\longrightarrow\tfrac12
               \sup_{a\ge a_0:\ d_a=\infty}L(a).                  \tag{1}
$$
This limit vanishes exactly when all positive integers reach one. Moreover
$$
 \begin{aligned}
       J_N=N^{o(1)}
           &\quad\Longleftrightarrow\quad \tau(x)\le x^{o(1)},\\
       J_N\le(\ln N)^{O(1)}
           &\quad\Longleftrightarrow\quad \tau(x)\le(\ln x)^{O(1)}.
 \end{aligned}                                                     \tag{2}
$$
Upper bounds on $\tau$ are required for all sufficiently large integers and imply finiteness everywhere by even lifting. When either right side holds, uniformly over all $a_0\le a\le N$ coprime to three,
$$
           \boxed{\displaystyle
       \sqrt N G_N(a)=(1+o(1))\frac{\nu}{\sqrt\pi\ln3}\,d_a L(a) .} \tag{3}
$$
The contribution to $J_N$ from nonunits is then $o(1)$. Without either rate hypothesis,
$$
                             J_N\gg(\ln N)^2                       \tag{4}
$$
for every sufficiently large $N$. Thus even a bound $J_N=O(\ln N)$ would be false. The lower bound is compatible with the ordinary logarithmic total-time conjecture.

## 2. An exact partition before the last step

Use $\beta=22/35$, $\gamma=\log_2 3$, and define the strict record cone $A_u$ by cutting at a strict final maximum of $D_i=22i-35Q_i$, including length zero. Here $Q_i$ counts odd steps. For $u\ge a_0$ every earlier state of such a path is strictly greater than $u$. Indeed at any positive distance $l$ before $u$ it is $2^l3^{-k}(u-B)$, with $k<\beta l$ and $0\le B\le1/(2(1-2^{\gamma\beta-1}))<200$ by summing the slopes of shorter suffixes. Thus every preceding state exceeds 200. Applying the bound $(3+1/200)^{\beta l}/2^l<1$ to the actual $l$ forward updates proves strict decrease over that suffix.

Use $\mathcal B_a$ for the set of $u>a$ reaching $2a$ at time $h=h(u)\ge0$, staying above $a$ up to that time, and satisfying $Q_i(u)\ge\beta i$ for $1\le i\le h$. The first entry to $a$ occurs at $h+1$. Exactly as in [LANDINGS (10)](LANDINGS.md), all $x>a$ first landing at $a$ are partitioned into the full cones $A_u$ with $u\in\mathcal B_a$. Cut at the first maximum of $D$ up to and including the visit to $2a$. A record prefix and a remainder never gaining above zero characterize this cut.

Let $\lambda_u$ be the mass in [RECORD_CONES][r], so $\lambda_u\asymp{\bf1}_{3\nmid u}$. For $a\le N$,
$$
     L(a)=\frac1\nu\sum_{u\in\mathcal B_a}\frac{\lambda_u}u,
       \qquad \sum_{u\in\mathcal B_a}\frac1u\ll a^{-\epsilon_0},
       \qquad \sum_{u\in\mathcal B_a,\ u>N^{60}}\frac1u\ll N^{-2.8} .\tag{5}
$$
Here $\epsilon_0>0$ is absolute. To see the two bounds, $2a\ge 2^{-(1-\gamma\beta)h}u$, so for $u\ge a^2$ the first $\lfloor\log_2 u\rfloor$ parities pass the biased prefix test. This gives the claimed tail beyond $N^{60}$ by $60(1-H_2(\beta))>2.8$. For $a<u<a^2$ with $h\ge\tfrac14\log_2 a$ use those first $\lfloor(\log_2 a)/4\rfloor$ parities on each octave, gaining $O(a^{-(1-H_2(\beta))/4})$ per octave in reciprocal weight. For shorter $h$ use the at most $2^h$ possible predecessors and $1/u<1/a$. This proves the bounds and justifies passage from the finite counts to (5) by [RECORD_CONES (3)][r], which also gives $G_N(a)\ll\sum_{\mathcal B_a}1/u$ once $X/3>N$.

When $a$ is a unit we have $L(a)\gg1/a$ by $2a\in\mathcal B_a$. Also $\sum_{\mathcal B_a}1/u\ll L(a)$ by the nonunit charging argument of [LANDINGS §3](LANDINGS.md). Explicitly, a nonunit $u$ has $h\ge1$, is odd, and maps injectively to the unit $z=Tu\le2u$. Its entire cone at $z$ first lands at $a$. On each path the occurrence of $z$ is a strict record of $D$ within 13 of the highest value up to $2a$. Thus a source has at most 14 such charges. If $3\mid a$, the only ancestors are even doublings and $L(a)=0$.

## 3. Persistent atoms

For each fixed $u$ the weighted mass of members of $A_u$ arriving by $2N-c$ tends to $\lambda_u/(2\nu u)$ for any fixed integer $c$. Indeed for a uniform source through $vX$ with fixed $1/3\le v\le3$, the mean clock in [RECORD_CONES (3)][r] is $\ln(vX/u)/\nu=2N+O_{v,u}(1)$. The standardized cutoff tends to zero. Pass to the displayed weight by ordinary interval approximation with the continuous function $w(\log_3 v)/(v\ln3)$.

A first visit to $a$ from above at date $n$ gives running minimum $a$ at date $2N$ precisely when
$$
                            n\le2N<n+d_a .                         \tag{6}
$$
For fixed $u$ the visit is at the cone length plus $h(u)+1$. If $d_a$ is finite, subtracting two identical half-limits gives zero. If infinite, take just the half-limit. Sum by domination in (5) and then discard large $a$ by its uniform inverse-power bound. This proves (1).

Every start through $1024$ reaches one by the finite check [minimum_check.py](minimum_check.py). An extra cycle has a minimum larger than this, with $d_a=\infty$, prime to three since an odd update is a unit and even updates preserve units. An escaping trajectory consists of distinct integers and tends to infinity. Taking future minima after its first odd departure gives arbitrarily large unit $a$ with $d_a=\infty$. Such an $a$ has positive $L(a)$, proving the equivalence.

## 4. The local clock estimate

At a fixed $u$ and fixed length $t$ let $V_u(t,k;g)$ be the strict-cone sum of $u/x$ times $g(x/(u2^t3^{-k}))$ at odd count $k$. From [RECORD_CONES (1)–(2)][r],
$$
       V_u(t,k;g)=K(t,k)\eta_u(g)+O((1+t)^{-1}),\qquad
       K(t,k)=2^{-t}\binom tk,\qquad \eta_u(1)=\lambda_u
$$
uniformly on bounded Lipschitz tests on a common compact subinterval of $(0,1]$ containing the marks. Take
$$
        g_k(v)=w(\log_3(vu2^t/X)-k).
$$
These have uniformly bounded norms. Only a bounded number of $k$ can contribute, and $\sum_{k\in\mathbb Z}g_k(v)=1$. For $u\le N^{60}$ and $|t-2N|\le\sqrt N$, all contributing grades are within $O(\sqrt N)$ of $t/2$. For $|t-2N|=o(\sqrt N)$ their displacement is $o(\sqrt N)$. In this latter range the mass in our source law of **one** length-$t$ cone row is
$$
                    \frac{\lambda_u+o(1)}{u\ln3\sqrt{\pi N}} .    \tag{7}
$$
This follows by summing the tests and applying Stirling uniformly. In the full $\sqrt N$ range the mass is bounded below by $c/(u\sqrt N)$ at every unit, by the same argument with a Gaussian lower bound. In particular taking just $u=2a$ and using (6) gives
$$
      \sqrt N\,aG_N(a)\gg\min(d_a,\sqrt N)
                          \quad(a_0\le a\le N,\ 3\nmid a).        \tag{8}
$$
The lengths counted are $t=2N-j-1$ with $0\le j<\min(d_a,\lfloor\sqrt N\rfloor)$.

## 5. Both rates

Suppose first $\tau(x)\le x^{o(1)}$. Then $d_a$ and $h(u)+1$ for $u\le N^{60}$ are uniformly at most $N^{o(1)}$ by the total-time bound, with the finite initial range absorbed. Sum (7) through the $d_a$ dates of (6). The uniform errors are negligible relative to the main term by the 14-charge comparison. Larger roots contribute $O(N^{-2.8})$ even without a time restriction by (5). This proves (3). For a nonunit $a$ an ancestor in the source range has form $x=2^j a$ with $j=2N\log_2(2/\sqrt3)+O(\log N)$, far too early to qualify by (6).

To estimate $aL(a)$ under this hypothesis, restrict to $u\le N^{60}$. For $h\ge1$ put $k=Q_h(u)$ and $B=2^h3^{-k}$. As in LANDINGS §4 all suffixes leading to $2a$ have slope at most two, giving
$$
                       (2a-h)B\le u\le2aB .
$$
If $h\le a/4$, then $B>1/2$, and for each $(h,k)$ the possible integers cost $O((1+h)/a)$ in reciprocal sum by the enclosing interval. To apply this uniformly take (5) with $N=a$, discarding $u>a^{60}$ at that scale. Now $h\le a^{o(1)}$, which is at most $a/4$ eventually. Thus $aL(a)\le a^{o(1)}$. The same proof under $\tau(x)\le(\ln x)^{O(1)}$ gives $aL(a)\le(\ln a)^{O(1)}$. This proves the needed upper bounds on $J_N$.

Conversely (8) at $N=a$ gives the corresponding bounds on $d_a$ for all large units. No unit can have $d_a=\infty$, by (8) for larger $N$ and the small check. The following elementary conversion uses the [LOG lemma][l]. If $d_u=k$ then
$$
     T^k u=(3^q/2^k)u+B,\qquad 3^q<2^k,\qquad
              1-3^q2^{-k}\gg k^{-52} .
$$
The last estimate holds directly for $q=0$ or $k>2q$, and otherwise follows from the cited lemma by inversion. Before this first drop all departures are from states at least $u$, so the multiplicative correction over the $k$ steps is at most $\exp(k/(3u))$. If $k\le u^{o(1)}$ this gives $\ln(u/T^k u)\gg k^{-52}$ eventually. Unit starts stay units. For a large launch $x$, all first-drop lengths at units through $x$ are bounded by a common $K=x^{o(1)}$, or $K=(\ln x)^{O(1)}$ in the second case. Thus $O(1+K^{52}\ln x)$ drops suffice to enter a fixed bounded range, at cost at most $K$ per drop. For any other launch strip the initial even steps and take one odd step, costing $O(1+\ln x)$ and entering a unit at most $2x$. This proves (2).

## 6. A forced squared logarithm

Choose $n=j=\lfloor(\log_2 N)/5\rfloor$. Use the prescribed reverse word of [RARE_CLOCK §3](RARE_CLOCK.md) with counts $q_i=\lfloor i/\gamma\rfloor$ and trit address $z_*$. By coprimality we can take $N/2\le a\le N$ with
$$
                   a\equiv-1\pmod{2^j},\qquad
                   2a\equiv z_*\pmod{3^{n+1}},
$$
since $2^j3^{n+1}=o(N)$. The first $j$ departures at $a$ are odd, so $d_a>j$. Starting backwards at $2a$, the first $n$ inverse states are units and stay in $(a,6a]$ by the multiplier in $[1,3)$ and the $O((3/2)^n)=o(a)$ affine correction at the terminal. At least $c n$ prefix lengths through $n$ are weak upper records of $q_i-\beta i$, by positive linear final score and upward jumps of size at most one. These lengths give distinct members $u$ of $\mathcal B_a$. For each take all $j$ cone lengths $t=2N-i-h(u)-1$, $0\le i<j$. Each produces mass $\gg1/(a\sqrt N)$ by (7), and (6) holds. The cones are disjoint. Multiplying by $\sqrt N a$ proves (4).

The two logarithms have different origins. One counts guaranteed incoming roots and the other counts the time the new minimum remains visible. The conjectural step is an **upper** estimate for the total exposure of such minima, including any exceptionally long histories.
