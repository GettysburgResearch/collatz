# A positive fraction of nearby affine inputs can merge beyond the diffusive scale

**PROPOSED written theorem, elementary.** Use the shortcut
$T(2x)=x,T(2x+1)=3x+2$ and write $Q_t$ for the number of odd
departures through $t$ steps. This is a change-of-probability
argument using the counted-pair chain of [Pair][pair]. It concerns
aggregate agreement across a family. For comparison, [mixed
families][mixed] proves agreement of the *whole* family when
the spread of its grades and the logarithm of the offset range
are both much smaller than $\sqrt t$. The estimate below allows
a logarithmic offset range of order $t$. Its use for a limit
measure is in [Gauge](GAUGE.md).

## 1. The estimate

Take $X$ Haar on the binary integers (equivalently its first $t$
bits are uniform). There are absolute positive constants
$C_0,c,C,\epsilon$ such that the following holds for large $t$
and positive integers $D,M$ satisfying
$$
     C_0\sqrt t\le D\le t^{3/5},\qquad M\le e^{\epsilon t}.
$$
For each $\lceil D/2\rceil\le i\le D$ and $0\le j<M3^i$ say
the input $Y=3^i X+j$ agrees if
$$
                T^tY=T^tX,\qquad Q_t(Y)+i=Q_t(X).
$$
This is an event of $X\bmod2^t$: on a common cylinder the
two slopes in the unread bits are equal if the counts agree.
Define
$$
   A(X)=\sum_{i=\lceil D/2\rceil}^D\frac1{M3^i}
          \#\{0\le j<M3^i:3\nmid j,\ Y\text{ agrees}\}.
$$
Then
$$
                   \Pr\{A(X)\ge D/8\}
                         \ge c\exp(-C D^2/t).                      \tag{1}
$$
A uniform ordinary interval incurs at most $2^t$ divided by
its length as an additive sampling error. No conclusion holds
here about a specified individual anchor.

## 2. A biased tape for the anchor

Prescribe the first $m=\lfloor t/16\rfloor$ parities of $X$ to
be independent and fair, then use independent bits of probability
$p=(1+\lambda)/2$ of being odd, where
$\lambda=K D/t$ with large fixed $K$. For large $t$ we have
$0<\lambda<1/100$. We may extend this tape indefinitely.
It defines a law on $X$ by the parity bijection. For any one
input $Y$ the parity of $T^rY$ at date $r$ is a predictable
permutation of the next parity of $T^rX$ since the slopes on
the unread binary variable are odd.

Set $k=i+Q_r(Y)-Q_r(X)$ and write $T^rY=3^k T^r X+c_r$
while $k\ge0$. Here $c_r$ is an ordinary integer known from
the previous bits, as follows by cancellation on the cylinder.
If the current bits are $b$ for $X$ and $e$ for $Y$, then
$$
             k'=k+e-b,\qquad 2c'=3^e c+e-3^{k'}b.               \tag{2}
$$
As long as the new gap stays nonnegative, $J=(|c|/3^k)^{1/2}$
satisfies
$$
           J'\le (3^b/2)^{1/2}J+1,\qquad
           \mathbb E(J'\mid\text{past})\le\chi J+1               \tag{3}
$$
at positive gap with an absolute $\chi<1$, since
$((1-p)+p\sqrt3)/\sqrt2<1$ uniformly in the range used here.
The choice of $b$ is fresh at every step.

On the first $m$ steps the signed gap is a martingale with
increments bounded by one. Thus with probability $1-O(e^{-cD^2/t})$
it stays positive and ends with $1\le k\le2D$ by the maximal
bounded-increment inequality. Also the expected $J_m$ restricted
to this event is bounded by $\chi^m\sqrt M+1/(1-\chi)=O(1)$,
on choosing $\epsilon$ small enough. Indeed (3) can be iterated
with killing at the first zero. Enlarge $C_0$ so the probability
lost is at most $1/100$.

## 3. Reaching zero count gap

At positive gap $k$ a mismatch is predictable exactly when $c$
is odd. At each such step the gap decreases with probability $p$
and increases otherwise. In particular the embedded walk has
independent jumps with drift $-\lambda$ until first reaching
zero. The expected holding time at $k$, including the jump, is
at most $C(1+v_2(k))$. To verify this put $v=v_2(3^k-1)$.
The difference-of-squares identity gives $v\le2+v_2(k)$.
On a match $2c'=3^b c+b(1-3^k)$. For $0<v_2(c)<v$ the
valuation drops by one. For $v_2(c)\ge v$, including $c=0$,
at least one choice makes $v_2(c')=v-1$. Its probability
is at least $1/3$. Thus the claimed bound follows by a geometric
waiting time. The choice of the mismatch bit remains independent
of this wait.

From $k_0\le2D$, expected visits at $k\ge1$ before hitting zero
are at most
$$
             \lambda^{-1}
             \left(\frac{1-\lambda}{1+\lambda}\right)^{(k-k_0)_+}.
$$
For the unrestricted walk the probability of returning to its
current site is $1-\lambda$ and that of ever moving $l$ sites
up is $((1-\lambda)/(1+\lambda))^l$ by gambler's ruin, or
by first putting a finite lower barrier and sending it to
minus infinity. Killing at zero can only reduce visits.
Since $\sum_{k\le R}(1+v_2(k))\le2R$, the expected physical
time after $m$ to the first tie is at most
$$
              C (D/\lambda+1/\lambda^2)\ll t/K .
$$
For example sum to $2D$ and then on intervals ending at
$2D+\lceil j/\lambda\rceil$ with exponentially decreasing
weights. Choose $K$ so the probability of needing more than
$t/2$ steps is at most $1/100$.

The residual at that tie is tight. Here are details, adapting
[Pair §1][pair]. Expected visits to $k$ are also at most $2k$
since each visit has probability at least $1/(2k)$ to step
down and hit zero before returning, by comparison with the fair
walk. Choose $\chi<r<1$. By (3), the conditional expectation of
$r^{k'}J'$ is at most $(\chi/r)r^k J+r^{k-1}$. The expected
sum of the additive terms until the tie is bounded by
$C\sum_{k\ge1} k(1+v_2(k))r^{k-1}<\infty$.
Stop at the tie or a deterministic cutoff, discard the negative
drift and take Fatou. Thus the expected $J$ at the tie on the
retained initial event is bounded, by §2.

## 4. Agreement after a tie

Once the gap is zero and the integer offset bounded, a fixed
number of **fair** steps suffices for agreement with probability
at least $99/100$, uniformly in that bounded set. We recall the
elementary argument to avoid assuming a quantitative merger
theorem. Order states by their effective counts and orient the
offset accordingly. On a fair tape after reordering, the current
lower-count state still has a fresh fair parity by the common
odd-slope property. The positive gap hits zero almost surely by
recurrence of the embedded fair walk and the holding-time bound.
The $2k$ visit bound and the proof using $r^kJ$ still apply.

At a zero gap let either state be first. If the gap would become
negative in (2), interchange the two updated states. This gives
$|c'|/3^{|k'|}=|1-3c|/6$ in the reversing case and (3) still
holds. The chain of $J$ sampled at zero gaps, counting consecutive
zeros separately, therefore has conditional expectation at the
next visit at most $\chi J+C$. It reaches a fixed bounded set
almost surely, by stopping the negative drift outside a large
enough set. From any bounded integer offset a finite tape fuses
the pair. Indeed orient it to a positive separation $c$. At even
separation choose both parities even to halve it. At odd
separation choose the first parity even. This gives gap one and
offset $(3c+1)/2$. Choose both even until the new offset $u$
is odd, then choose the first parity odd and the other even.
The separation at the tie is $(u-1)/2<c$. Iterate to zero.
There is a uniform positive chance of success in boundedly many
steps on the finite set. After any failed trial the chain returns
almost surely. This proves almost sure fusion, hence the asserted
fixed-time statement by finiteness of the set.

Apply this to the tie of §3, discarding probability at most
$1/100$ to make its offset bounded. For any fixed tape length
the biased and fair continuations have total variation distance
$o(1)$ since $\lambda\to0$. There is ample remaining time after
$m+t/2$. Thus each input agrees by $t$ with probability at least
$9/10$ on the biased tape. The estimates are uniform in $i,j$
in the stated ranges.

## 5. Returning to the fair law

For every $i$ exactly two thirds of the offsets satisfy $3\nmid j$.
The biased expectation of $A$ is at least $3D/10$. Since
$A\le D$, the biased probability of $A\ge D/8$ is bounded
below by a positive absolute constant. No independence between
the inputs was used. If $L$ is the likelihood ratio of the
biased to the fair law on the first $t$ anchor bits, then
$\mathbb E_{\rm fair} L^2=(1+\lambda^2)^{t-m}\le\exp(K^2D^2/t)$.
Cauchy–Schwarz now proves (1).

The finite checks in [check_gauge.py](check_gauge.py) include
the matched-bit valuation rule, reversal of the orientation at
a tie and the explicit fusion procedure. The tail bounds and
the limiting arguments are written mathematics.

[pair]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[mixed]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
