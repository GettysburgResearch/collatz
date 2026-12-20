# A single ballot layer measures the entire missing density

**PROPOSED, SOURCE-QUALIFIED.** The shortcut is $T(2v)=v$, $T(2v+1)=3v+2$. Use the strict score records and incoming harmonic weights of [Flux](FLUX.md), the Gaussian bound of [Concentration](CONCENTRATION.md) and the additive local estimate [Octaves (3)](OCTAVES.md). The principal outside input is the translated comparison [PR 248, Renewal §7][renew]. The argument uses neither a conjectured rate of ascent on escaping paths nor any assertion that a particular positive integer eventually descends.

## 1. Statement in binary arithmetic

Give 1 height $+1$ and 0 height $-1$. Take words of length t which reach height h **for the first time on the final letter**. We always take $0<h\le t$ and $t\equiv h\bmod2$. Equivalently there are $(t+h)/2$ ones and every nonempty suffix has more ones than zeros. For the positions $0\le i_1<\cdots<i_{(t+h)/2}<t$ of the ones put
$$
     x(w)=\left[-\sum_{j=1}^{(t+h)/2}2^{i_j}3^{-j}\right]_{2^t},
                  \qquad B(t,h)=\sum_w\frac1{x(w)}.              \tag{1}
$$
Use modular inverses and least nonnegative residues. None of these x vanish. There is no endpoint, size window, mean subtraction or further normalization in this sum.

Write p for the natural density of positive inputs reaching 1. Then
$$
       \boxed{\displaystyle
           \lim_{m\to\infty}B(m^3,m^2)=(1-p)\log(4/3).}           \tag{2}
$$
In particular, any sequence $m\to\infty$ on which this sum tends to zero would prove Collatz under the stated inputs. A failed input costs a strictly positive amount by Flux §5. The limit includes both nontrivial cycles and escape. A comparison with [PR 248, Bridge][bridge] is that the sum here measures the **complement** in a single layer without a terminal congruence. It remains open to prove the limit is zero.

There is also a linear version. For constants $c_1,c_2>0$,
$$
 c_1(1-p)\le\liminf_m B(5m,m)\le\limsup_m B(5m,m)\le c_2(1-p).
                                                                    \tag{3}
$$
The first-passage restriction allows the last upper bound at individual m, whereas [Five](FIVE.md) gives an averaged upper bound with no restriction. For any $0<\beta\le1$,
$$
   B(5m,m)\le e^{-\Omega(m^\beta)}
    \quad\Longleftrightarrow\quad
   \tau(x)=O((1+\log x)^{1/\beta})\quad\text{on all positive }x.  \tag{4}
$$
Here $\tau$ is the first time at 1. See §5 for a quantitative version.

## 2. How the terminal supplies one path per height

By the parity bijection, (1) sums $1/x$ for the starts $0<x<2^t$ whose centered count $b_i(x)=2Q_i(x)-i$ first hits h at t. Here $Q_i$ is the odd count through i shortcut steps. The score used to define the auxiliary records is different from this centered count.

For (2) take the default $11/20,L=2$ of Flux. Every start above 2 has a last strict record above 2 at a date J with state y in the countable terminal set $\mathcal T$. Put
$$
            M(y)=\sup_{s\ge0} b_s(y),\qquad
            s_k(y)=\inf\{s\ge0:b_s(y)=k\}\quad (k\ge1).
$$
A failed terminal has $M=\infty$ because it never crosses to positive score and $b_s\ge s/10$. A successful terminal has finite M by the alternating cycle. For every attained k,
$$
                         k\le s_k(y)\le10k+2.                     \tag{5}
$$
Indeed if the first positive score takes longer than $10k$, then by that date $b_{10k}\ge k$. Otherwise the terminal reaches at most 2 on that crossing, then 1 within one more step. The maximum of the centered count is attained within at most one further step. The increments of b are exactly $1,-1$, hence attained positive levels form an initial interval.

Suppose $J<t$. To be counted, the remaining s steps starting at y must end at the **first** visit to level $k=h-b_J(x)>0$. Consequently for each y and each $1\le k\le M(y)$ there is just one candidate incoming row,
$$
       J=t-s_k(y),\qquad j=(J+h-k)/2 .                            \tag{6}
$$
The parity is automatic since $s_k\equiv k\bmod 2$. Keep $J\ge0$ and feasible grades. Conversely every incoming strict record at this date and grade is counted provided the launch is below $2^t$ and the prefix through J never reached h. This concatenation is disjoint. The final record y and its time are unique, and k is then fixed. This is the reason for imposing the ballot condition. Without it, the same level could contribute at arbitrarily many tail dates.

## 3. A quantitative formula before taking the limit

For $t=m^3,h=m^2$, let $\Phi$ be the standard normal distribution function with $\Phi(+\infty)=1$. Then
$$
       B(t,h)=2\sum_{y\in\mathcal T}H(y)
                 \Phi\left(\frac{M(y)-h}{\sqrt t}\right)
                         +O(1/m).                                \tag{7}
$$
Here $H(y)$ is the harmonic incoming weight of Flux. This is a smoothing of the actual maximum on the terminal, including its atom at infinity. The error in (7) does **not** give a rate to the limiting value (2).

To prove it, first discard $J\ge t$. Also discard $k<h/2$ or $k>2h$ in (6). Each case requires some $|b_i(x)|\ge h/2$ through J, costing $O(t\exp(-c_3 h^2/t))$ in harmonic weight by Concentration (1) on each octave below $2^t$. Fixed starts at the bottom do not affect this assertion, since their maximum up to the last record is bounded. For the retained k we may drop the prefix exclusion at the same cost, as an earlier hit of h also requires a large prefix deviation. Each launch used in this comparison still has only one y, J and k. For $y\le 2^{h/3}$, $x\le2^J y<2^t$ is automatic since $s_k\ge h/2$. For larger y summing even the crude bound $C/y$ for each row over $O(h)$ values of k costs $O(h\exp(-c_4 h))$ by Flux (3). Thus we may use the whole incoming rows, with these negligible errors.

On the retained range (5) implies $J=t-O(h)$. For each fixed y sum Octaves (3) at (6),
$$
   H_{J,j}(y)=H(y)K_J(j)+O(1/(ty)),\qquad K_J(j)=2^{-J}\binom Jj.
$$
The total additive error is $O(h/t)$ by summability of $1/y$ on $\mathcal T$. Uniformly in integral eligible j,
$$
             K_J(j)=\sqrt{\frac2{\pi J}}
                           \exp(-(h-k)^2/(2J))+O(1/J).
$$
For example Stirling on $|h-k|\le 4\sqrt{J\log J}$ gives this absolute error by Taylor expansion, and outside use the fair binomial tail. Replacing J by t inside the Gaussian costs $O(h/t)$ after summation over k. Its derivative in the time variable at size comparable to t is bounded by
$$
            C t^{-3/2}\left(1+\frac{(h-k)^2}{t}\right)
                      \exp(-c_5(h-k)^2/t),
$$
whose sum is $O(1/t)$. Extending the k range back to all positive attained levels costs exponentially little. The resulting sum differs from $2\Phi((M(y)-h)/\sqrt t)$ by $O(1/\sqrt t+\exp(-c_6 h^2/t))$, uniformly in M, by comparison with the integral of the unimodal density. This proves (7). The factor two arises because the grade uses half the displacement while **every** integer level k is available with its own correct date parity.

Now use dominated convergence, Flux (2) and $2\log(2/\sqrt3)=\log(4/3)$ to obtain (2). The same proof gives the limit whenever $h/t\to0$ and $h^2/(t\log t)\to\infty$ at compatible parities.

## 4. The fixed layer with three fifths ones

For (3) and (4) take $5/8,L=64$ as in Five §2. This choice ensures the lower bound on $b_s$ up to the first crossing is $s/4$. With the checked bound 71 for time to 1 through 64, (5) is replaced by
$$
                       k\le s_k\le4k+72.                         \tag{8}
$$
The same reasoning applies. Take $t=5m,h=m$. Restrict in (6) to $|k-m|\le m/10$. The cost of all the discarded cases is $O(e^{-c_7m})$ by the same maximal estimate. The small octaves through 127 cause no issue, since launches at or below 64 have bounded centered count and for the others J is bounded independently of m by Flux (5). For retained levels $J\asymp m$ by (8). The accumulated incoming mass per y is at most $C/y$ by the integrable profile in Octaves (3), summed over the possible k. Nonunits actually cost $O(m e^{-c_8m}/y)$ per y since they have only the all-even inverse path of length J.

For a unit $y\le2^{m/2}$ with $\tau(y)>5m+71$, all levels $|k-m|\le\sqrt m$ are attained by $4k$ for large m, and $x<2^{5m}$ automatically. Each of the resulting rows contributes at least $c_9/(y\sqrt m)$ by Octaves (3) and the positive unit minimum of $yH(y)$. After summing, subtract the large-prefix error. Conversely a successful terminal with $\tau(y)\le m/2$ cannot attain the retained levels since $M(y)\le\tau(y)+1$. Thus, with
$$
         U(v)=\sum_{\substack{y\in\mathcal T,\ 3\nmid y\\ \tau(y)>v}}1/y,
$$
we obtain, absorbing the tail above $2^{m/2}$ by Flux (3),
$$
  c_{10}U(5m+71)-C e^{-c_{11}m}
       \ \le\ B(5m,m)\ \le\
                 C U(m/2)+C e^{-c_{11}m}.                       \tag{9}
$$
This proves (3) by Flux (2) and the unit bounds on H. The threshold $1/10$ here is a fixed trimming fraction of m. It plays no role in the limiting constant in the different regime (2).

## 5. Time and arithmetic

The proof of Five §6 now applies verbatim to (9) and proves (4), also with the corresponding inverse-polynomial and subpower quantifiers. By the elementary ballot count the number of words in (1) is $(h/t)\binom t{(t+h)/2}$. For instance at $t=5m,h=m$ the predicate uses just one fifth of that Hamming layer. This count follows by reversing and removing the first positive step, then reflecting the paths that go negative. The remaining difficulty is the correlation with **small positive representatives** in (1). Counting words alone bounds neither the harmonic contribution of that part nor its decay.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
