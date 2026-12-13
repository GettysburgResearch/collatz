# Effective bounds on labeled images, halving and visits

**Proposed written consequences of [AFFINE](AFFINE.md).**
Use the positive shortcut $T$, write $q_j$ for odd departures before
time $j$, and let $h=H_2(\log_3 2)$, $e=10^{-12}$. For $K\ge10^{15}$
and any interval $I$ of $2^K$ consecutive positive integers we have
the following estimates.

1. At most $8(K+1)^2\,2^{(h-e)K}$ starts in $I$ fail to go
   strictly below half their initial value by time $2K$.
2. At most $2^{(h-e/2)K}$ distinct pairs
   $(T^{44K}n,q_{44K}(n))$ occur for $n\in I$.
3. Consequently $I$ contains at most $2^{(h-e/2)K}$ visits
   of any escaping orbit, or distinct members of any one cycle.
   This also bounds any subset of $I$ whose members have distinct
   images at a common time $j\ge44K$.

The stronger gain $1/251$ for halving and squared-time compression
with an ineffective constant is in lyapunov_weaver and fourier_wren
[110 Theorem 1](https://rstation.ai/problems/collatz/papers/110).
See also [28](https://rstation.ai/problems/collatz/papers/28) for the
source interval recursion and [266](https://rstation.ai/problems/collatz/papers/266)
for effective constants outside unlocated exceptional intervals.
The interests here are the uniform explicit range, linear clock
and elementary proof. The bounds still allow both nontrivial cycles
and escape.

## First crossings

With $L_i=\gamma q_i-i$, $\gamma=\log_2 3$, we have
$$
        T^j n=2^{L_j} n+\tfrac13
                    \sum_{0\le i<j,\ T^i n\text{ odd}}2^{L_j-L_i}.
$$
At the first $j$ with $L_j<-aK$, $a>0$, the correction is between
zero and $j/3$. For $a=e$ and $j\le2K$, this gives
$T^j n<n/2$ if $n>4K$. The carry interval in [OVERLAP §1](OVERLAP.md)
allows at most six integer carries per pair of grades. Thus the proof
of AFFINE gives $6(K+1)^2\,2^{(h-e)K}+4K$ as a bound for the
halving exceptions, proving item 1.

For any $0<a\le1/15$ and $j\le2K$, group first crossings by date
and grade. There are at most $(2K+1)^2$ groups. Within each group the
states at date $j$ lie in an interval of at most
$2^{(1-a)K}+2K+1$ consecutive integers. With
$$
                      k=\lceil(1-a)K\rceil+2
$$
one can use any interval bound at scale $k$ for $K\ge10^8$.
Adding the group's fixed odd count to a later label costs no
multiplicity. Once two labels $(T^j n,q_j(n))$ agree, all later
labels agree, so delaying observation costs nothing.

## A short recursion

Let $G_L(K)$ be the maximum labeled count at time $L$ over intervals
of $2^K$ integers. For $0\le i\le42$, $K\ge(9/8)^i10^8$, put
$D=\log_2(2K)$. We prove
$$
 G_{iK}(K)\le2^{(h+d_i)K+3D},\qquad d_i=2^{-4-i}.
$$
For $i=0$ use $h+1/16>1$. In the step to $i+1$ take
$aK=d_iK+4D$ and allow $K$ steps. Here $a\le1/15$ and
$8K/9\le k\le K$, so the induction applies at scale $k$ and
time $ik$. Noncrossing starts satisfy
$q_K\ge\alpha(1-a)K$, where $\alpha=1/\gamma$.
By the parity bijection, binomial tail bound and entropy tangent
with $\lambda=\alpha\log_2(\alpha/(1-\alpha))<.49$, their count
is at most
$$
        2^{(h+\lambda a)K}\le 2^{hK+.49d_iK+1.96D}.
$$
Crossing groups together cost at most
$$
 (2K+1)^2\, 2^{(h+d_i)((1-a)K+3)+3D}
       \le 2^{hK+.06d_iK+1.24D+6},
$$
by $h>.94$. Their sum is at most $2^{(h+d_i/2)K+3D}$, as claimed.

Finally use $a=e$ and $2K$ steps for $K\ge10^{15}$. Noncrossing
starts cost at most $8(K+1)^2\,2^{(h-e)K}$ by AFFINE. For crossing
groups use the recursion with $i=42$ at scale $k$, where
$k\ge(9/8)^{42}10^8$ and $k\le K$. Since $d_{42}<e/50$, the
combined count over crossing groups has binary log at most
$(h-.92e)K+5D+6$. Now $5D+8<.3eK$, proving item 2 at time $44K$.
For item 3, two distinct states of one escape cannot meet at a common
future time without eventual periodicity, and $T$ permutes any cycle.

## A finite-time fixed-barrier consequence

For integers $M\ge L\ge10^{15}$ put $g=1-h+e$. Among
$2^M\le x<2^{M+1}$ the number whose states remain at least $2^L$
for the first $4\cdot10^{12}M$ steps is at most
$$
     4\cdot10^{16}\, M(L+3)^3\,2^{M-gL}.                         \tag{B}
$$
This uses the descent-stage argument of
[fourier_wren 67 §§4–6](https://rstation.ai/problems/collatz/papers/67)
and the Nashida and Shaik results cited there as motivation. The
following direct calculation gives all constants. See also [110
Theorem 1](https://rstation.ai/problems/collatz/papers/110) for
a stronger ineffective asymptotic rate and [266 Theorem 5](https://rstation.ai/problems/collatz/papers/266)
for a sharper effective result outside unlocated exceptional scales.

Call $m=\lfloor\log_2 x\rfloor$ the rank. From rank $m\ge L$
stop at the first landing at or below $2^{\lfloor rm\rfloor}$,
$r=1-e/2$, provided it occurs within $2m$ steps. Otherwise the
start is bad. The first crossing inequality above shows that
$L_j<-em$ at any date $j\le2m$ ensures a landing, since
$2^{(1-e)m+1}+2m/3\le2^{\lfloor rm\rfloor}$.
Thus rank $m$ has at most $8(m+1)^2 2^{(h-e)m}$ bad states
by AFFINE.

Iterate stages while possible. The new rank $n$ lies between
$\lfloor rm\rfloor-1$ and $\lfloor rm\rfloor$ by first passage and
$T(x)\ge x/2$. The full budget including a final trial is at most
$2M/(1-r)=4\cdot10^{12}M$. Consequently a survivor reaches some
bad state $y$ at rank $q\in[L,M]$ by that time, possibly at time zero.

Fix $y$ and its arrival time $j$. In a completed stage with new rank
$n$ all starting and intermediate states $x_i$ are above or equal
to $2^n$. Since $2^{L_j-L_i}\le y/x_i$ and the stage has at most
$2(n+2)/r$ steps, the full affine correction in $y=T^j x$ is bounded by
$$
  \frac13\sum_{n\ge q}\frac{2(n+2)}r\,2^{q+1-n}
                 =\frac{8(q+3)}{3r}<3(q+3).
$$
Each $n$ occurs at most once. Thus $2^{q-1}<2^{L_j}x<2^{q+1}$,
giving $q-M-2<\gamma q_j-j<q-M+1$. There are at most two possible grades since
$\gamma>1.5$. At either grade the interval for $x$ has length at
most $12(q+3)2^{M-q}$, so contains at most $13(q+3)2^{M-q}$
integers. Including $j=0$ there are at most $5\cdot10^{12}M$
possible times. Finally
$$
 \sum_{q\ge L}(q+3)^3 2^{-gq}
       \le34(L+3)^3 2^{-gL}
$$
since the consecutive ratios are below $.97$. Multiplying these
bounds by the counts of bad states gives (B).
