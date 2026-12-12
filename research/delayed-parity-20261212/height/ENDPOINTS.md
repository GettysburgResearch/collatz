# Lower bounds for actual Collatz endpoints

**PROPOSED written theorem.** The asymptotic statements here use
the **classical** rational Subspace Theorem and require no recent
preprint. Computability of the constants uses the additional
assumption in [Joint cancellation](PLACES.md). We use the
shortcut, words and odd steps of [Parity periods](PERIODS.md).
Write $\operatorname{odd}(z)=|z|/2^{v_2(z)}$ for a nonzero integer z.
All logarithms are binary.

Fix K and a rational $\eta>0$. The constants C below depend
only on these. We make two applications of the carry bound.
In both, arbitrarily long stretches of extra halvings require
no additional height budget.

## 1. A prefix version of the carry bound

Suppose $b,m_j,M,a_j$ are nonnegative integers, $a_j\le b$,
and $Y,Z,c_j$ are nonzero signed integers with
$$
       3^b Y+\sum_{j=1}^k c_j2^{m_j}3^{b-a_j}=2^M Z,\qquad k\le K.
$$
For each $0\le i<b$ require that the initial term plus all terms
with $a_j\le i$ has nonzero sum. Then
$$
 \log\operatorname{odd}(Z)\ge
            b\log3-\eta(b+\log|Y|)-C(1+\max_j\log|c_j|).            \tag{1}
$$
Take an empty maximum as zero. Indeed the proof of
[the carry theorem](CARRIES.md) uses the actual recurrence
only to establish the equation and coverage. Here the marked
endpoint has exponent $M+v_2(Z)$ and coefficient
$-2^{-v_2(Z)}Z$. The coefficient at the initial term after
including $3^b$ and the ordinary coefficients after including
$3^{b-a_j}$ all have log size at most three times
$1+b+\log|Y|+\max_j\log|c_j|$. The marked coefficient can be
assumed smaller in absolute value than $3^b$. Thus the same
exponent splitting works even with unbounded M. The prefix
condition gives interval coverage exactly as there. Use the
classical version in [PLACES](PLACES.md), bounding the outside
log products and all 3-orders of the ordinary coefficients by
$O_K(\max_j\log |c_j|)$. This gives (1). The argument also
works for $b=0$ by the trivial lower bound.

## 2. Repeated words

For a positive start x with actual parity prefix
$w_1^{h_1}\cdots w_k^{h_k}$ of total length n, let
$1\le k\le K$, $P=\sum_i|w_i|$ and b be the total odd count.
Use the rational fixed points $c_i$ and common odd denominator
D in [Parity periods §2](PERIODS.md). Unless some block returns
to its starting state after one copy, we have
$$
 \boxed{\displaystyle
     \log\operatorname{odd}\!\left(D(T^n x-c_k)\right)
      \ge b\log3-\eta(b+\log(x+1))-C(1+P).}                         \tag{2}
$$
Indeed clear $3^b$ in (3) there. The initial coefficient is
$D(x-c_1)$ and the remaining coefficients are
$D(c_{i-1}-c_i)$, deleting zeros. Each prefix is nonzero by
the first-copy loop test, including the final value. The
coefficients have magnitude at most $3^P(x+1)$ for the initial
term and $2\cdot3^P$ for the rest. Apply (1) in order of the
cumulative odd counts, allowing equal dates.

In particular if $b\to\infty$, $\log(x+1)=O(b)$ and
$P=o(b)$ with no such loop, then
$$
                          T^n x\ge 3^{b-o(b)}.
$$
Indeed $|D(T^n x-c_k)|\le3^P(T^n x+1)$. The exponent is attained
asymptotically by the all-odd prefix of $2^b-1$, which ends at
$3^b-1$. This is an endpoint constraint even for starts at or
above the full binary precision of the prefix.

## 3. Interruptions of odd growth

Let $x=X_0$ be odd positive, $2^{1+u_i}X_{i+1}=3X_i+1$
with $X_{i+1}$ odd, and $p=n+\sum_{i<n}u_i$. Suppose at most K
of the first n odd departures have $u_i>0$. Then
$$
 \boxed{\displaystyle
   \log\operatorname{odd}(X_n+1)
              \ge n\log3-\eta(n+\log(x+1))-C.}                    \tag{3}
$$
In (4) of [Parity periods](PERIODS.md) multiply through by
$3^n$ and use (1) above with $b=n$, $M=p$, $Y=x+1$ and
at most $2K$ coefficients $\pm1$. The completed brackets are
positive. Every prefix needed in (1) is therefore nonzero.

In fact
$$
     p+v_2(X_n+1)\le\log(x+1)+\eta(n+\log(x+1))+C'.                 \tag{4}
$$
To see this, split the first n odd departures into at most
$K+1$ runs, breaking just after each interruption. For a run of
length h from A to B with e extra halvings at its last departure,
$2^{h+e}B=3^h(A+1)-2^h\le 2\cdot3^h A$. Multiplying gives
$2^p(X_n+1)\le 2^{K+2}3^n x$. Now use (3).
The last valuation in (4) is precisely the number of immediate
odd shortcut steps available at $X_n$ before the next even
departure. Thus boundedly many interruptions cannot buy a
positive fraction of extra binary precision, even if the
interruption sizes are unrestricted. This does not bound an
orbit with a growing number of interruptions.
