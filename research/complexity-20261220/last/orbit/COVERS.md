# How many consecutive odd pairs must evade a phase cover?

**PROPOSED.** This strengthens the escape conclusion of [freelan_lab, rStation 205, Theorem B](https://rstation.ai/problems/collatz/papers/205). In that result a fixed finite union of arcs of total length at most $c=\log_2(4/3)$ cannot contain the binary phases of every consecutive odd pair on an escaping tail. Here each long prefix of one orbit requires a **power** of its length in uncovered pairs, uniformly over covers chosen in hindsight. We can even penalize a cover by its excess length above c. One arc at the critical length has a square-root bound on every prefix. Unlike the deterministic machines of [Phase](PHASE.md), a cover allows arbitrarily many choices of parity and arbitrarily many extra divisions.

## 1. Finite theorem

Let $z_0,z_1,\ldots$ be positive odd states, with
$$
    g_i=v_2(3z_i+1),\qquad z_{i+1}=(3z_i+1)/2^{g_i}.
$$
Thus $g_i=1$ means that $z_i$ is immediately followed by an odd state in the shortcut dynamics. Such a departure is called a pair start. All logs below are binary, and the phase is $\phi_i=\{\log z_i\}$. For any union A of at most k half-open arcs of the unit circle, $k\ge1$, set
$$
 \Delta=(|A|-c)_+,\qquad
 B_N(A)=\#\{i<N:g_i=1,\ \phi_i\notin A\}+N\Delta,
 \qquad H=1+\log z_0+B_N(A).
$$
The estimates below hold for **every** such A. Assume $z_0,\ldots,z_{N-1}$ distinct. No lower bound on $z_N$ beyond positivity is needed.

* For all sufficiently large N depending only on k, for **every** convergent denominator q of $\alpha=\log 3-1$ with $(\log N)^{100}\le q\le N$,
$$
                       H\gg_k\min(q,N/q).                      \tag{1}
$$
* Consequently $H\gg_k N^{1/8.616}$ for all sufficiently large N. At $N=q^2$ for any sufficiently large convergent denominator, $H\gg_k\sqrt N$.
* For a **single arc** of length at most c we have $H\gg\sqrt N$ for every sufficiently large N. This last strengthening uses the length hypothesis.

In particular for a fixed escaping orbit the initial log term may be dropped for large N. Even if all pair starts are covered, the length of the covering set must then exceed c by $\gg_k N^{-7.616/8.616}$, and by $\gg_k N^{-1/2}$ at the specified squares. For covers of length at most c the lower bounds count actual uncovered pair starts. They concern N odd departures. The analogous all-prefix powers in shortcut time follow since the time to complete N odd departures from $z_0$ is at most $2N+\log z_0$, by $3z+1\le4z$.

There is also a cycle consequence. Start at the odd minimum of a positive integer cycle of least odd period N. Then $\log z_0=O(\log N)$, as verified below, so for every sufficiently long such cycle the same all-prefix powers hold for $B_N$ over the period. A lower bound on the length of any counterexample cycle alone does not ensure that these asymptotic statements apply to it.

## 2. Ingredients

We use the irrationality estimate
$$
                      \|n\alpha\|\gg n^{-D},\qquad D=7.616.       \tag{2}
$$
Indeed [Waldschmidt, *Linear independence of logarithms of algebraic numbers*, p. 12-4](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/LIL.pdf#page=106) quotes Rhin's bound on integer linear forms in $1,\ln 2,\ln 3$ with exponent 7.616 at sufficiently large heights. Apply this to $n\ln3-p\ln2$, p nearest to $n\log 3$. In particular consecutive denominators obey $q_{\mathrm{next}}\ll q^D$ by $\|q\alpha\|<1/q_{\mathrm{next}}$. All constants here are asymptotic. No bound for the irrationality of $\ln3$ alone would suffice for this deduction.

For any arc union A as above define
$$
 D_k(q)=\sup_{A,\theta,0\le j\le q}
    \left|\sum_{i<j}(1_A(\{\theta+i\alpha\})-|A|)\right|.
$$
At j equal to any convergent denominator r the discrepancy is $O(k)$, since the r points are within $1/r$ of a translate of the uniform r-grid, position by position after a permutation. The same count holds if each point is changed by at most another $1/r$, and these changes can alter at most $O(k)$ labels. For partial sums of length at most q, splitting at multiples of a fixed denominator r gives $D_k(q)\ll kq/r+r$. Thus
$$
                             D_k(q)=o_k(q).                      \tag{3}
$$
This limit is uniform over all endpoints.

The comparison with the true orbit uses
$$
 \log z_{i+1}-\log z_i
   =\log 3-g_i+\epsilon_i,\quad
 \epsilon_i=\log(1+1/(3z_i))<1/z_i.
$$
In particular the phase follows rotation by $\alpha$ up to accumulated $\epsilon_i$. Let $a_i=1_A(\phi_i)$, $b_i=1_{\{g_i=1,\ \phi_i\notin A\}}$ and
$$
 e_i=g_i-(2-a_i-b_i)\ge0.
$$
Then
$$
        \log(z_{i+1}/z_i)=a_i-c+b_i-e_i+\epsilon_i.              \tag{4}
$$
On a complete cycle the first log-increment formula gives $0<\sum g_i-N\log 3=\sum\epsilon_i<N/z_0$ when started at the minimum. Estimate (2) proves the cycle assertion on $\log z_0$.

## 3. Repeating a denominator block

We give the local estimate with indices restarted at zero. Write $M=mq$ for any positive integer m and any convergent denominator q. Assume the M starting states are distinct and $\sum_{i<M}\epsilon_i\le1/q$. Put $h=1+\log z_0+B_M(A)$, with only the local cost included. We claim
$$
              mq\ll (h+km)\big(h+km+D_k(q)\big).                \tag{5}
$$
For the ideal rotation $u_i=\{\phi_0+i\alpha\}$, the labels $a_i$ and $1_A(u_i)$ disagree at most $O(km)$ times, by applying the grid comparison to each q-block. On every prefix the sum of $a_i-c$ is bounded above by $M\Delta+O(km)+D_k(q)$, and on the full length the last discrepancy term is omitted. Thus (4) bounds the maximum log of a starting state by $h+O(km)+D_k(q)$. The full-length bound and $\log z_M\ge0$ give $\sum e_i\le h+O(km)$. The gap list differs from $2-1_A(u_i)$ in at most $O(h+km)$ positions.

Take r one more than the integer part of the maximum starting log. All available length-r gap windows are distinct. Indeed equality implies the same first r shortcut parities, hence congruence of the two odd starts modulo $2^r$ by binary lifting. Both are below $2^r$. But the ideal gap list has at most $4kr+1$ different length-r windows by cutting the circle at the translates of the endpoints at offsets $0,\ldots,r-1$. Each changed gap adds at most r more windows. Allowing for the last $r-1$ starts yields (5), including when $r>M$.

This uses the one-block idea of [paper 205, §5](https://rstation.ai/problems/collatz/papers/205). The important choice here is to take **many** blocks at one denominator. Only the unfinished block pays $D_k(q)$ in the height estimate, and the full-length error estimate avoids that cost entirely.

In particular there is a $C_k>1$ such that whenever an interval of length $\ell$ has distinct starts, total phase error at most $1/q$, local cost including initial log $h=1+\log z_0+B_\ell(A)$ and
$$
                              q\ge C_k h,
$$
we have
$$
                              \ell<\lceil h\rceil q.              \tag{6}
$$
Otherwise use $m=\lceil h\rceil$ in (5) with the first $mq$ steps, whose cost is at most h. Division by m gives $q\ll_k h+D_k(q)$, impossible by (3) if $C_k$ is large enough. The same contradiction applies whenever the first $mq$ steps meet the phase condition and have local cost at most m, with $q\ge C_k m$.

## 4. Controlling visits to small states

Put $R=N^{12}$, and call any start $z_i<R$ low. We may assume $H\le\sqrt N$, since otherwise (1) and the single-arc assertion already hold. Then $\Delta\le N^{-1/2}$. Let $q_0$ be the first denominator at least $(\log N)^2$, so $q_0\ll(\log N)^{2D}$. Take
$$
          m_0=\lceil 20\log N\rceil,\qquad W=m_0 q_0,\qquad
          U=W q_0.
$$
Each low start lies within W dates before either the end, an uncovered pair start, or a date with $z_j<U$. Indeed if none occurs in the next W departures, including the current one, then their phase error is at most $W/U=1/q_0$. Their local cost is at most $1+\log R+W\Delta\le m_0$. For large N, $q_0\ge C_k m_0$, contradicting the last observation of §3. There are at most U dates with $z_j<U$ by distinctness. Consequently the number S of low starts satisfies
$$
                S\le (W+1)(1+B_N+U)\ll (1+B_N)(\log N)^{49}.    \tag{7}
$$
Here $W\ll(\log N)^{1+2D}$ and $U\ll(\log N)^{1+4D}$, and $2+6D<49$.

## 5. Paying for high intervals

Cut the remaining starts into maximal contiguous high intervals. Each has total phase error at most $N/R\le1/q$ for every $q\le N$. Let $h_i$ be the local cost for interval i, including $1+\log$ of its first state. Except for a possible interval starting at the original date zero, that first state is below $2R$, because a single odd transition at most doubles its input.

Call a high interval small if $h_i\le20\log N$. Apply (6) with $q_0$ to each small interval. By (7), their total length together with S is
$$
       \ll_k (1+B_N)(\log N)^{66}=o_k(N)                        \tag{8}
$$
since $H\le\sqrt N$. Here $49+1+2D<66$. On every other interval after a low start the local $B$-cost pays a constant proportion of $h_i$. The first interval at date zero may also use $1+\log z_0$. Thus
$$
                       \sum_{\text{other }i}h_i\ll H.
$$
If $q<C_k H$ then (1) already holds. Otherwise (6) applies to each remaining interval since $h_i\le H$ for the interval at date zero, and for the others $h_i\le O(H)$, increasing $C_k$ by an absolute factor in this comparison if necessary. Summing gives $N\ll_k q H$ by (8). This proves (1).

Choose the first denominator $q\ge N^{1/(D+1)}$. By (2), $q\ll N^{D/(D+1)}$, so (1) proves the all-prefix power. At squares use the denominator itself.

## 6. A single critical arc

Enlarge any shorter arc to length c, which can only decrease its uncovered count. The interval $[0,c)$ satisfies
$$
                   1_{[0,c)}(u)-c=\{u+\alpha\}-u
                  \qquad(0\le u<1),
$$
so every translate has discrepancy at most one on every ideal prefix. On a high interval the accumulated phase error is at most $N^{-11}$. By (2) distinct ideal points among its at most N dates have separation $\gg N^{-D}$. Hence at most one point per endpoint could change its label for large N. The argument for (5), now on the entire high interval, gives its length $\ll h_i^2$ without a restriction to multiples of a denominator. The low and small intervals still satisfy (8). The total remaining length is $\ll\sum_i h_i^2\ll H^2$, proving the square-root bound.

The same proof works for a fixed k and any family of sets of length at most c with uniformly bounded discrepancy for the ideal rotation, with the implicit constant depending also on that bound. It does not establish square-root growth for arbitrary k-arc covers on every prefix. None of the bounds here forces a positive limiting fraction of uncovered pairs.


## 7. One-sided schedules and two other clocks

There is a useful extension in which the allowed drift can be specified at each phase. In particular it gives a bound for **odd locations themselves** in ternary bands. Use any one row of the following table. States and gaps in the first row are as above. In the second row $x_i=T^i x_0$ with $T$ the shortcut map. In the last row $y_i$ lists the successive **even** states in the shortcut orbit and $t_i$ is the number of intervening odd states before $y_{i+1}$. The even clock is always defined, since a run of odds maps $u+1$ to $3(u+1)/2$ at each step and is finite.

| Dates | $z_i$ | $b$ | $\lambda$ | $g_i$ |
|---|---|---|---|---|
| Odd departures | odd state | $2$ | $\log_2 3$ | $v_2(3z_i+1)$ |
| Every step | $x_i$ | $3$ | $-\log_3 2$ | $-(x_i\bmod 2)$ |
| Even departures | $y_i+1$ | $3/2$ | $-\log_{3/2}2$ | $-t_i$ |

Let U be any integer step function on the circle with at most k endpoints and $|U|\le k$. Put $\psi_i=\{\log_b z_i\}$. Replace the cost by
$$
 B_N(U)=\sum_{i<N}(U(\psi_i)-g_i)_+
           +N\left(\lambda-\int_0^1 U\right)_+ .
$$
Under the same distinctness assumption **(1) and its power consequences hold** for $H=1+\log_b z_0+B_N(U)$, taking denominators of $\{\lambda\}$. If the sums of $U-\int U$ along ideal rotation prefixes are uniformly bounded over all starting angles and lengths, the conclusion is $H\gg\sqrt N$ for every sufficiently large N, with constants depending also on the discrepancy bound.

Here are three readings of this assertion. For each take a half-open arc union A, with the endpoints counted in k.

* On odd dates $U=2-1_A$ recovers exactly the earlier cost. More generally one can require three or more divisions on selected phases and relax the schedule elsewhere. Only shortfalls contribute to the sum.
* In shortcut time take $U=-1_A$. For a single arc of length $\log_3 2$ the square-root result forces $\gg\sqrt N$ odd starts **outside** A on every long prefix of a fixed escaping orbit. Equivalently for every $\beta>0$, at least this many odd starts are in $\bigcup_{j\in\mathbb Z}[2\beta3^j,3\beta3^j)$. The bound is uniform in $\beta$.
* At even departures take $U=-1-1_A$. For a single arc of length $\log_{3/2}2-1$ the total $\sum_{i<N}(t_i-1-1_A(\psi_i))_+$ must be $\gg\sqrt N$ on such an orbit. This counts **excess odd steps**, allowing many to come from one long run.

For these single-arc applications the length is $1-\{\lambda\}$, so §6 gives the discrepancy bound.

**Verification of the transfer.** In each row
$$
 \log_b(z_{i+1}/z_i)=\lambda-g_i+\epsilon_i,\qquad
                  0\le\epsilon_i\le3/z_i.
$$
The last row follows from $z_{i+1}=(3/2)^{t_i}(z_i+1)/2$. Estimate (2) for $\lambda$ follows from the same linear forms after multiplying by $\ln b$. Equal length-r gap lists still force the starting states congruent modulo $2^r$, because the underlying shortcut parity blocks agree on at least r dates. In the last row both underlying starts are translated by one. Thus $r=1+\lfloor\max \log_2 z_i\rfloor\ll 1+\max\log_b z_i$ suffices for the distinctness count.

In (4) use $\lambda-U$ in place of $a_i-c$, with the nonnegative terms $(U-g_i)_+$ and $(g_i-U)_+$ in place of $b_i,e_i$. The grid discrepancy and number of changed ideal labels remain $O_k(m)$ by bounded variation and the count of endpoints. The centered prefix discrepancy is still $o_k(q)$ by the same block splitting. The resulting (5) holds with constants depending on k, and (6) follows unchanged. In §4 take $m_0=\lceil100\log N\rceil$ and the tiny-state cutoff $3Wq_0$ to absorb the error constant. In §5 the first high state after a low one satisfies $\log_b z_i<40\log N$ for large N, since in the last row $t_{i-1}\le\log_2(z_{i-1}+1)-1$ and the other two rows at most double. Use $100\log N$ as the small-interval cutoff. These changes preserve (7)–(8) and the summation proof. For bounded discrepancy §6 applies directly. This proves the extension.

[Exact finite checks](check_covers.py) exercise the three clocks, gap signs, congruences and discrepancy identity on short orbits. The asymptotic estimates do not follow from the checks.

