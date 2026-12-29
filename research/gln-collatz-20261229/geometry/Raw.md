# The raw total clock and a trit in two adjacent columns

**Explore · PROPOSED · written proof for review.** We keep the
ordinary total number of halvings, with no endpoint and no
exponential weight in the statistic. This uses the same trit
mixing input for ordinary size order as [Average](Average.md).
The Abel version again uses elementary arguments. The independent
upper is open. The records argument was also found independently
in the parent pass. Here we use a supermartingale to bound
crossings of the record set.

## 1. Statement

On the positive odd integers use $Sx=(3x+1)/2^{g(x)}$ and
$B_n(x)=\sum_{i<n}g(S^i x)$. For $r=1,2$ let
$$
 d_{r,n}(b)=\sum_{\substack{x\le2^n,\ x\ {\rm odd}\\B_n(x)=b}}
              \frac{\mathbf1_{x\equiv r\ (3)}-1/3}{x} .
$$
Consider
$$
 P_n=\sum_{b\le7n/4}
         \left[d_{2,n}(b)+\tfrac12 d_{1,n}(b-1)\right]_+ ,
           \qquad [v]_+=\max(v,0).                              \tag{69}
$$
If every start converges then $P_n\to0$. Otherwise, with $M$
the smallest odd failure,
$$
              \liminf_{N\to\infty}\frac1N\sum_{n=1}^N P_n
                                  >\frac{.001}{M}.              \tag{70}
$$
In particular the unweighted sum of the **two column norms**
would also detect failure. The trit is used once at the start,
and the same cutoff applies at every level. The lower bound
concerns a time average. No individual lower bound at every time
is claimed here.

One can first replace $1/x$ by $x^{-\sigma}$ with $\sigma>1$
and $1/2$ by $2^{-\sigma}$ in (69), then take lower limits in
(70) first in $N$ and then as $\sigma\downarrow1$. This Abel
assertion needs no equidistribution input.

## 2. Exact clock recursion

Let $F$ be the set of odd failures and suppose it is nonempty.
We have $M\ge2^{26}$ by [check_records.cpp](check_records.cpp)
using first drop and strong induction. All sums in this section
are over $x\in F$ with $B_n(x)=b$, without a size cutoff.
For $1<\sigma<1.01$ define
$$
 m_n(b)=\sum x^{-\sigma},\qquad
 f_n(b)=\sum\big(x^{-\sigma}-(x+1/3)^{-\sigma}\big),\qquad
 D_{r,n}(b)=\sum (\mathbf1_{x\equiv r\ (3)}-1/3)x^{-\sigma}.
$$
These are summable in $b$ at each date. In fact
$$
                 \|f_n\|_1<.028/M.                              \tag{71}
$$
Use the survival estimate in [Average §1](Average.md) with
22 shortcut steps. The quantity $h$ there has
$\mathbb E h<.158$, $\mathbb E h^2<.091$ for odd starts.
With $c=1.001>(1+1/(3M))^{22}$ the resulting bound after
multiplying by $M$ is
$$
    (1.01/3)(2^{21}c^2\cdot.091/M+c\cdot.158/2)<.028.
$$
The exact checks are in [check_records.py](check_records.py).

Let $Q,T$ denote measures on the integers, with
$$
 Q(a)=3^{\sigma-1}2^{-\sigma a}\quad(a\ge1),\qquad
 T(a)=3^\sigma 2^{-\sigma a}\quad(a\ge1\ {\rm odd}),
$$
and zero elsewhere. Write
$$
                        e_n(b)=D_{2,n}(b)+2^{-\sigma}D_{1,n}(b-1).
$$
The recursion is
$$
             m_{n+1}=Q*m_n+f_{n+1}+T*e_n.                       \tag{72}
$$
Indeed $B_{n+1}(x)=g(x)+B_n(Sx)$. Reindex
$(x+1/3)^{-\sigma}$ using all odd predecessors
$x=(2^a y-1)/3$ of $y\in F$, for which $y$ is 2 modulo 3
when $a$ is odd and 1 when $a$ is even. Each coefficient
is $3^\sigma2^{-\sigma a}y^{-\sigma}$. The one-third terms
give $Q$ and pairing $a$ odd with $a+1$ even gives $T*e_n$.

For $\sigma>1$ near 1, $\|Q\|_1=3^{\sigma-1}/(2^\sigma-1)<1$
by differentiation at 1, and $\|T\|_1\to2$. Normalize $Q$
to probability, denoted by $q$. This is geometric on the
positive integers with success probability $1-2^{-\sigma}$.
All terms in the following upper bound are nonnegative:
$$
  m_n\le q^{*n}*m_0+\sum_{j=1}^n q^{*(n-j)}
                         *(f_j+T*[e_{j-1}]_+).                  \tag{73}
$$
Use (72) and induction, with $q^{*0}$ the point mass at zero.

## 3. Counting repeated visits to records

Put $a=7/4$ in this section. Let $R$ consist of the positive
dates at which $a n-B_n(M)$ strictly exceeds every earlier
value, including the initial value zero. The cumulative clock
satisfies
$$
      B_n(M)\le n\log_2(3+1/M)<1.586n,
$$
since every odd state from $M$ is at least $M$. New record
increments are at most $a-1$. Consequently
$$
   |R\cap[1,N]|\ge \frac{a-1.586}{a-1}N>.218N,
    \qquad B_n(M)-B_j(M)\le a(n-j)\quad(j<n,\ n\in R).          \tag{74}
$$

A walk starting at **any** integer clock $s$ and date $t\ge0$
and taking independent steps with law $q$ satisfies
$$
       \sum_{n\ge t,\ n\in R}q^{*(n-t)}(B_n(M)-s)
                                                  \le1/.14 .    \tag{75}
$$
This sum counts expected hits of the indicated records.
After a hit, the future record points are below the line of
slope $a$ through that hit by (74). With $z=18/25$ and a walk
step $Y$ we have $\mathbb E z^{Y-a}<1$ for $\sigma$ close to
1. Indeed at 1 the expectation is $z^{-3/4}/(2-z)<1$.
Thus $z$ raised to the height above the line is a nonnegative
supermartingale. From height $v>0$, the probability of ever
being on or below the line is at most $z^v$, by stopping at the
first such date or a fixed horizon and then increasing the
horizon. Immediately after any hit the probability of no further
hit is therefore at least
$$
        \sum_{j\ge2} q(j)(1-z^{j-a})>.14.
$$
At $\sigma=1$ this is $1/2-z^{1/4}/(4-2z)>.14$ by the
script. Continuity suffices. Apply this after successive
hits and sum the geometric bound, proving (75).

## 4. Summing over time

Evaluate (73) at $B_n(M)$ and sum on $n\in R\cap[1,N]$.
Each left side is at least $M^{-\sigma}$.
For each term on the right keep the injection date and clock
fixed and use (75) on the remaining walk. This gives
$$
   .14\cdot .218\,N M^{-\sigma}
        \le \|m_0\|_1+.028N/M+
                   \|T\|_1\sum_{n=0}^{N-1}\|[e_n]_+\|_1 .       \tag{76}
$$
The initial mass is finite for fixed $\sigma>1$. For each
fixed $x$, membership in $F$ agrees eventually with the
clock and size cutoffs in (69), for both shifts. On failures
$B_n(x)\le1.586n+\log_2 x$ and on successes
$B_n(x)=2n+O_x(1)$. Hence by domination by $x^{-\sigma}$
the expression $\|[e_n]_+\|_1$ differs by $o_\sigma(1)$ from
the Abel version of (69). Divide by $N$ in (76) and take
lower limits first in $N$ then as $\sigma\downarrow1$.
The constant obtained is at least
$(.14\cdot.218-.028)/2>.001$. The Abel zero conclusion for
an empty $F$ is immediate by domination.

Finally the passage to $\sigma=1$ in the **finite** statistic
is uniform in $n$ by the octave argument in
[Average §4](Average.md). In a contributing octave $[X,2X)$
one has $X\le2^n$ and the total clock $B_n$ is determined by
the earlier retained endpoint and clock at
$\lfloor(\log_2 X)/10\rfloor$. Hence the fixed-trit retained-pair
bound [Green (59)](Green.md) applies before grouping to $B_n$.
The two signed column norms have uniformly small tails for both
weights, also after the one-step translation. On every bounded
initial interval the weights and the coefficient $2^{-\sigma}$
converge uniformly. This proves (69)–(70).

## 5. Finite checks

Run the following in this directory, with assertions enabled.

```sh
python3 -B check_records.py
g++ -std=c++17 -O3 -Wall -Wextra -pedantic check_records.cpp -o /tmp/collatz-raw-records
/tmp/collatz-raw-records
```

The C++ run checks all smaller odd starts by shortcuts until
first drop, with unsigned overflow guards. The longest first
drop segment observed was 376 shortcuts. The Python run uses
only integers and rational arithmetic. Neither checks the
mixing input or the asymptotic deductions.
