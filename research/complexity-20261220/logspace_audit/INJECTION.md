# A sharp count through both binary clocks

**PROPOSED.** The [full-clock argument](../growth/FULL_CLOCKS.md) gives polynomial loss by following decreasing chains. Choosing a different link in each chain makes the successor function injective. The ballot estimates and a compactness argument then give a lower bound **within a constant factor of all strict-growth starts**.

Use $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$. Put
$$
 \lambda=\log_2 3,\quad p=1/\lambda,\quad \rho=(1-p)/p,\quad
 h=h_2(p),\qquad M_n=2^{hn}(1+n)^{-3/2}.
$$
For all sufficiently large $n$, the number of integers $1\le x<2^n$ satisfying
$$
 \begin{split}
   T^i(x)&>x &&(1\le i\le n),\\
   T^i(x)&\ne T^j(m) &&(0<m<x,\ 0\le i,j\le n)
 \end{split}                                                        \tag{1}
$$
is $\asymp M_n$. The same holds on restricting $2^{n-r}\le x<2^n$ for a suitable **fixed** integer $r$. The constants are absolute. This is a cumulative estimate. It does not force $x$ to lie in the very top octave.

## 1. Early-safe starts with high or low final score

Write $Q_i(x)$ for the count of odd departures and $S_i(x)=\lambda Q_i(x)-i$. As in [Full clocks](../growth/FULL_CLOCKS.md), let $B_n$ be the set of $1\le x<2^n$ satisfying only the meeting prohibition in (1) for $j\le i$. Every such $x$ satisfies $T^i(x)\ge x$ for $0\le i\le n$, by considering $j=0$. For $x\ge 2^{0.9n}$, the additive bound $(3/2)^n$ and the [fixed logarithm estimate](CRITICAL.md#2-ordinary-clocks-and-compatible-words) imply $S_i(x)>0$ and hence $T^i(x)>x$ at every positive clock $i\le n$. In particular these starts have positive parity words.

By [Sharp §1, §5](SHARP.md),
$$
                  |B_n|\asymp M_n.
$$
The upper bound applies even to the first line of (1) alone. We need the following strengthening of the lower bound. For every fixed $A\ge0$,
$$
 \#\{x\in B_n:\ x\ge2^{0.9n},\ S_n(x)>A\}\gg_A M_n.            \tag{2}
$$


Here are details of the change to [Sharp §3–4](SHARP.md). First fix $J$ with $(\lambda-1)J>A$, then take a large fixed $k$ depending on $J$. Write $L=n+k$ and form $w=1^{k+J}a$, where $a$ has length $n-J$ and is a positive bridge of count $\lceil p(n-J)\rceil$ with bounded $R(a)$ as in Sharp §2. Its mass over all such $w$ is $\gg p^{k+J}(1+n-J)^{-3/2}$. The common score $S_*$ now lies between $(k+J)(\lambda-1)$ and $(k+J)(\lambda-1)+\lambda$. As there, coarsen by $r_*=\lfloor pk\rfloor$ ternary digits and remove competitors of lengths at most $n$, so $d=L-|v|\ge k$. The spacing of the possible suffix values $R(u)$ in Sharp (5) is unchanged since it only uses $d\ge k$. The same mass bounds apply using $z=1^k z'$ with $z'$ positive, since an initial string of $J$ ones followed by a positive word is positive. The total removal costs
$$
 \ll (1+k+J)\rho^{(1-p)k}p^{k}(1+n)^{-3/2},
$$
which is smaller than half the initial mass for large enough $k$. The transfer in Sharp §4 then provides universally preferred words of length in $(n,n+k]$ with score between $S_*$ and a fixed upper bound, with probability $\gg_{k,J}(1+n)^{-3/2}$ at some common length. Their length-$n$ prefixes lose at most $(\lambda-1)k$ score, so they have score $>A$. The bounded upper score and Sharp §5 yield (2).

## 2. Disjoint chains

Call $x\in B_n$ terminal if it has no smaller partner anywhere in the square of times in (1). For each nonterminal $x$, some smaller partner also belongs to $B_n$. Indeed take the least positive smaller partner $m$ with $T^i(x)=T^j(m)$, $j>i$. If $T^a(m)=T^b(u)$ for $0<u<m$ and $b\le a\le n$, then for $a\le j$ advance $u$ by $j-a$ to meet $x$ by clock $j$ of $u$. For $a>j$ the meeting already occurs at clock $i+a-j$ of $x$. Both violate minimality. This is the least-partner argument of Full clocks §3.

Now set $f(x)$ equal to the **largest** smaller partner belonging to $B_n$. Choose any witnessing times and let $d=j-i\in[1,n]$. Advancing the meeting to clock $n$ of $m=f(x)$ gives
$$
                   T^{n-d}(x)=T^n(m).                             \tag{3}
$$
If two different sources mapped to $m$, (3) would give a meeting between them with both clocks at most $n$. The smaller of the two would be an eligible partner in $B_n$ for the larger, strictly exceeding $m$, a contradiction. Thus $f$ is injective. Its edges form vertex-disjoint decreasing chains, including chains of one vertex. Write $Z_n$ for the set of their terminals. Summing along all chains gives
$$
 \sum_{x\in B_n\setminus Z_n}\log_2\frac{x}{f(x)}
        \le \sum_{z\in Z_n}(n-\log_2 z).                            \tag{4}
$$

## 3. Tail bounds

The size deficit $n-\log_2 x$ on $B_n$ has uniformly integrable tails under uniform counting. Indeed on $[2^{l-1},2^l)$, $l\le n$, these starts belong to $B_l$ and so number $O(M_l)$ by §1, increasing the constant for bounded $l$. Since
$$
 M_l/M_n\le (1+n-l)^{3/2}2^{-h(n-l)},
$$
the assertion follows even after weighting each octave by $n-l+1$.

Call an edge large if both ends are at least $2^{0.9n}$. All but $o(M_n)$ edges are large, by injectivity and $0.9<h$. On a large edge (3) and the additive bound give
$$
 \log_2(x/m)= S_n(m)-S_{n-d}(x)+o(1)
              = \lambda b-d+o(1),\qquad b\in\mathbb Z,               \tag{5}
$$
uniformly, since the common endpoint is at least $x$.

**The distance $\min(d,n-d)$ of the delay from the two extremes is tight.** To see this, use the positive-word ballot bound [Sharp (4)](SHARP.md) and the counting weight $2^{hn}\rho^{S_n/\lambda}$. For $H\ge0$, the number of large starts in $B_n$ with $S_n\ge H$ is at most
$$
                C M_n (1+H)\rho^{H/\lambda}.                       \tag{6}
$$
Also the number of large starts in $B_n$ with $S_i\le H$ is at most
$$
      C M_n(1+H)^3(1+\min(i,n-i))^{-3/2}.                          \tag{7}
$$
Indeed, for $S_i$ in the unit band starting at integer $a\ge0$ and $S_n$ in the band starting at integer $u\ge0$, apply the ballot bound at the cut and then from height $S_i$. The probability under the $p$-law is at most
$$
 C(1+a)^2(1+u)(1+i)^{-3/2}(1+n-i)^{-3/2}.
$$
Sum with weight $2^{hn}\rho^{u/\lambda}$ for $0\le a\le H$ and $u\ge0$.

For a given delay $d$, write $r=\min(d,n-d)$. Take $H=C_0\log(2+r)$ so large that $\rho^{H/\lambda}\le(2+r)^{-2}$. Either $S_n(m)\ge H$, or by (5) $S_{n-d}(x)\le H+1$. Use (6) on the first alternative by injectivity, and (7) on the second. The number of large edges with delay $d$ is
$$
             \ll M_n (1+\log(2+r))^3(1+r)^{-3/2}.
$$
Summing this bound, with at most two delays per $r$, proves the asserted tightness.

## 4. Concentration at a single long delay is impossible

Suppose along a subsequence that $|Z_n|=o(M_n)$. The integrable size deficit and (4) imply that the left hand side of (4) is $o(M_n)$. There are $\asymp M_n$ edges. Thus for all but $o(M_n)$ edges, $\log_2(x/m)=o(1)$ uniformly, by taking a threshold tending sufficiently slowly to zero. Keep only these edges with large ends.

By (5) a fixed positive bounded delay is now impossible since $\lambda$ is irrational. By tightness, after taking a further subsequence there is a fixed $l\ge0$ and at least one retained edge at delay $d=n-l$ for every $n$ on that subsequence. No other fixed $l'\ne l$ can occur at $d'=n-l'$ for infinitely many of these $n$. Otherwise subtracting the two equations (5) would give nonzero integer $l'-l$ approximated to $o(1)$ by elements of the discrete set $\lambda\mathbb Z$, impossible. Tightness again shows that **all but $o(M_n)$ edges have delay $n-l$**. Indeed outside an arbitrarily large fixed cutoff on $\min(d,n-d)$ the fraction is arbitrarily small, and inside only $n-l$ remains eventually.

Since $f$ is injective, all but $o(M_n)$ vertices of $B_n$ are images of such retained edges. At each such image $m$, (5) gives
$$
                 S_n(m)=S_l(x)+o(1)\le(\lambda-1)l+o(1).
$$
This contradicts (2) with $A=(\lambda-1)l+1$. Consequently $|Z_n|\gg M_n$ for all sufficiently large $n$. Discarding the lower octaves with $n-\log_2 z>r$ costs arbitrarily little relative to $M_n$ by §3 if $r$ is a sufficiently large fixed constant. All remaining terminals satisfy strict growth by §1. This proves (1) and its stated count.

The argument permits a different source at each horizon. It gives no infinite strict-growth orbit. Its implication for finite testing is that even the full pair of clocks misses a positive proportion of all cumulative growth survivors, despite admitting every smaller positive integer as a possible partner.
