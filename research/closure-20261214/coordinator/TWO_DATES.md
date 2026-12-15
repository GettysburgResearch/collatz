# A single failure forces positive signed bias on two scales

**Proposed elementary proof.** The first signed response of [RESPONSE](../independent/RESPONSE.md) admits a sufficient test without importing any analytic claims from other branches. Our version uses two dates. The negative part could in principle cancel the witness of a single nonterminating integer. We show that such cancellation forces large growth of the reciprocal mass reaching its orbit, and that two successive cancellations are impossible. The second response needs only one date. **The upper bounds needed for convergence remain open.**

## 1. Statement

Use $T(2z)=z,\ T(2z+1)=3z+2$ on positive integers. Write $Q_i(x)$ for odd departures and $b_i(x)=2Q_i(x)-i$. For $y\ge3$ set
$$
  c_n(y)=\sum_{T^nx=y}\frac1x,\qquad
  F_n(y)=\sum_{T^nx=y}\frac{b_n(x)}{n x},\qquad
  G_n(y)=\sum_{T^nx=y}\frac{b_n(x)^2-n}{n^2x}.
$$
Take $f_n=\max_{3\le y\le4^n} F_n(y)$ and $g_n$ analogously. Each sum is finite and one can restrict to $x\le 2^n y$. If v never reaches 1, set $y_n=T^nv$. For $m=\lfloor n/32\rfloor$,
$$
 \boxed{\begin{split}
    \liminf_n\max\{F_n(y_n),F_m(y_m)\}&\ge \frac1{16v},\\
    \liminf_n G_n(y_n)&\ge\frac1{64v}.
 \end{split}}                                                       \tag{1}
$$
Since $y_n\le(3/2)^n(v+1)$, a zero lower limit of either $\max(f_n,f_m)$ or $g_n$ suffices for Collatz. The reverse implications and the stronger one-date result for $f_n$ follow if one accepts the research inputs of RESPONSE. Neither direction of that stronger result is needed in the proof below.

All three rows can be generated without grade tables. For instance initialize $c_0(y)=1/y$, $d_0(y)=0$, and define
$$
       U h(y)=h(2y),\qquad
       V h(y)={\bf1}_{y\equiv2\bmod3}\,h((2y-1)/3)
$$
omitting the argument when the indicator vanishes. On $y\ge3$,
$$
       c_{n+1}=(U+V)c_n,\qquad
       d_{n+1}=(U+V)d_n+(V-U)c_n,\qquad F_n=d_n/n .
$$
This is the last-step recursion.

## 2. An elementary bound for all negative excursions above the standard pair

Let $\gamma=\log_2 3,\ \mu=1-\gamma/2$ and $D=\lceil\sqrt n\log(2+n)\rceil$. For every fixed A we have
$$
 \sum_{\substack{x\le 4^n,\ T^nx\ge3\\
                 \min_{i\le n} b_i(x)\le-D}}\frac1x
                            \ll_A n^{-A}.                          \tag{2}
$$
We give details because counting only the first $\log_2 x$ parity bits would leave most of the time interval uncontrolled.

Take the first date t of $b_t=-D$. Every suffix through t has at most half its departures odd. If the odd positions read backwards have indices $l_1<l_2<\cdots$ starting from one, then $l_i\ge2i$. Hence
$$
 T^t x=3^{Q_t}2^{-t}x+\sum_{i=1}^{Q_t}3^{i-1}2^{-l_i}
                   \le 3^{Q_t}2^{-t}x+1 .
$$
The orbit stayed above the standard pair, so
$x\ge 2\,2^{\mu t+\gamma D/2}$. Fix an octave $[X,2X)$ with X a power of two containing such an x. In particular $X\ge2^{\mu t+\gamma D/2}$.

For intermediate dates i use records of $H_i=i-\gamma Q_i(x)$, meaning $H_i\ge H_j$ for all $0\le j\le i$. Include date zero. At such a record every suffix multiplier through i is at most one. Writing $R_i=2^{H_i}\ge1$ gives
$$
                     T^i x=x/R_i+B_i,\qquad 0\le B_i\le i/2 .
$$
If $i<t$ and $Q_i=k$ then $X/R_i\ge 2^{\mu(t-i)}$ by the first passage property. Consequently for fixed i and k with this property, the next states $z=T^i x$ lie in an interval of length at most $X/R_i+n+1$, with at most $1+n R_i$ possible original x per z. This last bound follows from the displayed formula, including when $i=0$.

Put $r=t-i$. When $r\ge(\log(2+n))^3$ take $l=\lfloor r/10\rfloor$. Under uniform z modulo $2^l$ the first l parities are independent fair bits. Indeed each parity removes one binary digit and the multiplier on the unread integer is odd. The fraction of residues for which some $j\le l$ satisfies
$$
                |b_j(z)|>\sqrt l\,(\log(2+n))^{3/4}
$$
is at most $2l\exp(-(\log(2+n))^{3/2}/2)$ by the binomial exponential bound and a union. Since $1/10<\mu$, the containing interval can be covered by $O(X/(R_i2^l))$ whole periods, enlarging it if needed. Applying the multiplicity bound, the fraction of the original octave giving such a bad record is rapidly small, even after summing over all i and k. We have not assumed independence conditional on a record. Only the unconditional counts on the containing interval were used.

On any remaining candidate, start at the record zero. At a current record i with r as above, the largest H through $i+l$ is attained at a record in $(i+l/2,i+l]$. In fact
$$
    H_{i+j}-H_i=\mu j-(\gamma/2)b_j(T^ix),
$$
and the allowed error is $o(l)$ uniformly for these l, so the endpoint beats every date through $i+\lfloor l/2\rfloor$. Use such a maximizing record next. The remaining distance decreases geometrically, so the sum of the square roots of the successive l is $O(\sqrt t)$. Adding all the allowed deviations, then the trivial bound on the final $(\log(2+n))^3$ steps, gives $|b_t|=o(D)$. This contradicts first passage. The discarded fraction controls the reciprocal mass on its octave. There are only $O(n^2)$ choices of octave and t, proving (2).

For each single y we can include all $x>4^n$ in the discard, at cost at most $2^{-n}$ since there are at most $2^n$ predecessors. In particular for all $y\ge3$, with $c=c_n(y)$,
$$
              \sum_{T^nx=y}\frac{(-b_n(x))_+}{n x}
                          \le \frac Dn c+O_A(n^{-A}).              \tag{3}
$$

## 3. Small signed response limits the total mass

We claim, uniformly for $y\ge3$,
$$
                    F_n(y)\le1\quad\Longrightarrow\quad
                           c_n(y)\ll D+n/D .                        \tag{4}
$$
Apart from the discard in §2, restrict first to $b_n\le 4D$. The sites before first repetition are distinct, hence the sum of their reciprocals is at most $1+\ln n$. If there is a repeat, write the path as a simple initial part followed by a number of whole laps ending at y. The initial part includes any incomplete lap and has distinct departures. On each whole lap of length l all odd steps multiply by at most $(10/3)/2$ because the input is at least three. Therefore its surplus is at least
$$
           \left(\frac{2\ln2}{\ln(10/3)}-1\right)l>l/8 .
$$
Since the surplus at the end of the initial part is at least $-D$, all whole laps together have length at most $40D$. Thus the exact identity
$$
 \log_2 x=\log_2 y+\mu n-\tfrac\gamma2 b_n(x)
        -\sum_{i<n:\ T^ix\ {\rm odd}}\log_2(1+1/(3T^ix))
$$
confines the indicated x to an interval of logarithmic width $O(D)$, costing $O(D)$ in reciprocal mass. This also covers a simple path with no laps.

For $b_n>4D$ use (3). The total positive weighted surplus divided by n is at most $1+Dc/n+O_A(n^{-A})$, so these x cost at most $n/(4D)+c/4+o(1)$ in reciprocal mass. Absorb the term $c/4$ to get (4).

## 4. Two cancellations cannot follow one another

At a fixed failure v let $s_n=c_n(y_n)$. The sets in its definition increase, since equality persists under T. Thus $s_n$ increases weakly from $1/v$ and $s_n\le1+n\ln2$ by the cardinality bound. Since all sites of v are at least three,
$$
       b_n(v)\ge\left(\frac{2\ln2}{\ln(10/3)}-1\right)n-O_v(1).
$$
For any x with $T^mx=y_m$ one has $b_n(x)\ge b_n(v)-2m$ because all departures from m onward coincide. In particular $b_n(x)\ge n/16$ for large n. By (3),
$$
           F_n(y_n)\ge s_m/16-(D/n)s_n-O_A(n^{-A}).                \tag{5}
$$
If $F_n(y_n)\le1$, (4) in (5) gives $s_m=O(\log^2(2+n))$. Then (5) at m gives
$$
                      F_m(y_m)\ge1/(16v)-o(1)
$$
because $D_m s_m/m=o(1)$ with $D_m=\lceil\sqrt m\log(2+m)\rceil$. If $F_n(y_n)>1$ there is nothing to prove. This proves the first part of (1).

For the second, $b_n(v)\ge n/8$ for large n. If $s_n$ is bounded then $G_n(y_n)\ge1/(64v)-s_n/n$. Otherwise $s_m\to\infty$ by monotonicity and $G_n(y_n)\ge s_m/256-s_n/n\to\infty$. This gives the second part. In both arguments concentration at a moving endpoint is allowed.

In fact there is a dichotomy. If $s_n\to\infty$ the larger of the two first responses tends to $+\infty$. To see this, on any subsequence with $F_n(y_n)\le B$ for a fixed $B>1$, replace 1 by B in the proof of (4) to get $s_m=O_B(\log^2(2+n))$. Apply (5) at m to conclude $F_m(y_m)\to\infty$. If instead $s_n\to s_\infty<\infty$, then
$$
                 F_n(y_n)=s_\infty\, b_n(v)/n+o(1).
$$
Indeed each fixed captured x has $b_n(x)-b_n(v)$ eventually constant. Use the bound 2 for the absolute difference of normalized surpluses and summability of the captured weights. Thus only one date is needed in this case, even for the first response.

## 5. A quantitative obstruction to sparsity of the signal

For any fixed $\epsilon>0$, the dates with $F_n(y_n)<1/(16v)-\epsilon$ have upper logarithmic density zero. By (5) and $s_m\ge1/v$ such a date satisfies $s_n/s_m\gg_{v,\epsilon} n/D$. In $[2^k,2^{k+1})$ it therefore forces an increase in $\log s$ of at least $c k$ between $2^{k-5}$ and $2^{k+1}$ for all large k. These intervals have bounded overlap and $\log s_{2^K}\ll_v K$. The sum of the indices of offending octaves through K is $O_{v,\epsilon}(K)$, hence only $O_{v,\epsilon}(\sqrt K)$ octaves can offend. Each costs $O(1)$ in the logarithmic average. In particular a small signed maximum on **any** set of dates of positive upper logarithmic density suffices. This uses only a single date per sample.

[two_dates_check.py](two_dates_check.py) compares the signed recursion with direct paths and checks the first deficit, record and lap bounds on finite itineraries. No finite check verifies the asymptotic concentration argument.

