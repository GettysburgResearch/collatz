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

We prove the following stronger tilted estimate. Use absolute
constants $K,\epsilon>0$ and assume also $D/\sqrt t\to\infty$.
If **all** $t$ parities of $X$ are independently odd with
probability $p=(1+\lambda)/2$, $\lambda=K D/t$, then
$$
             \Pr_{\rm tilt}\{A(X)\ge D/8\}\to1.             \tag{1a}
$$
In particular the change of law depends only on the final
count $Q_t(X)$.

## 2. A biased tape for the anchor

Fix $K\ge1$ large enough in §3.
Use the tilted law of (1a). For large $t$ we have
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

On the first $m=\lfloor t/(16K)\rfloor$ steps the signed gap
has drift of absolute value at most $\lambda$ at each step.
Subtract the predictable drift to get a martingale with increments
bounded by two. Total drift has magnitude at most $D/16$.
By the maximal bounded-increment inequality the martingale
displacement stays within $D/4$ with probability
$1-O(e^{-cD^2/t})$. Then the gap stays positive and ends with
$1\le k\le2D$. Also the expected $J_m$ restricted
to this event is bounded by $\chi^m\sqrt M+1/(1-\chi)=O(1)$,
on choosing $\epsilon$ small enough. Indeed (3) can be iterated
with killing at the first zero. The probability lost is $o(1)$.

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

Let $J_0=\lceil 4t/K\rceil$. From $k_0\le2D$ the embedded
walk hits zero by $J_0$ jumps with probability $1-o(1)$.
Indeed continue it independently after hitting, and apply the
bounded-increment inequality at time $J_0$, since the drift has
size at least $4D\gg\sqrt t$ with ratio tending to infinity.

Here are details showing that the waiting through those jumps
takes at most $t/2$ physical steps with probability $1-o(1)$,
for one **fixed** large $K$. Write $Y_j$ for the extended walk
at jump date $j$ and put $v(k)=v_2(k)$ for $k\ne0$, $v(0)=0$.
Uniformly over the allowed starts and biases,
$$
           \Pr\left(\sum_{j<J_0}v(Y_j)>2J_0\right)=o(1).        \tag{4}
$$
For fixed $R$ the sum through divisibility by $2^R$, including
zero, is a sum of a bounded periodic function of the walk. Its
average converges in probability to the uniform mean
$\sum_{r=1}^R2^{-r}$. To see this expand in characters modulo
$2^R$. The parity character alternates deterministically.
Every other nonconstant character has increment expectation of
modulus bounded by some $\beta_R<1$, since both jump probabilities
are at least $1/3$. Therefore its average has second moment
$O_R(1/J_0)$ by summing over lags. For $j\ge1$ the law of $Y_j$
on its parity progression is unimodal with maximum $O(j^{-1/2})$
by the binomial formula. Its probability on any one residue
modulo $2^r$ is at most $2^{1-r}+O(j^{-1/2})$, by comparison
with the average over consecutive blocks in that progression.
For nonzero positions only $O(\log t)$ values of $r$ can occur.
The expected average from $r>R$ is thus
$O(2^{-R}+\log(t)/\sqrt t)$, including the initial position.
Markov's inequality and then $R\to\infty$ give (4).

Each waiting time through a jump, set to zero after the tie,
has conditional mean at most $C(1+v(Y_j))$ and conditional
second moment $O((1+\log t)^2)$ given the history up to it,
by the geometric bound above. The sum of the differences from
these conditional means is $o(t)$ in probability by the
martingale second moment. Thus the total waiting through the
earlier of $J_0$ jumps and the tie is at most $3C J_0+o(t)$
in probability. Choose $K$ large enough for the assertion.

The residual at that tie is tight. Here are details, adapting
[Pair §1][pair]. Expected visits to $k$ are at most $2k$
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

For any fixed $\delta>0$, once the gap is zero and the integer
offset bounded, a fixed number of **fair** steps suffices for agreement with probability
at least $1-\delta$, uniformly in that bounded set. We recall the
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
$\delta$ to make its offset bounded. For any fixed tape length
the biased and fair continuations have total variation distance
$o(1)$ since $\lambda\to0$. There is ample remaining time after
$m+t/2$. Thus each input agrees by $t$ with probability at least
$1-2\delta-o(1)$ on the biased tape. Let $\delta\to0$.
The estimates are uniform in $i,j$ in the stated ranges.

## 5. Returning to the fair law

For every $i$ exactly two thirds of the offsets satisfy $3\nmid j$.
The maximum possible
$A_{\max}=\frac23(\lfloor D/2\rfloor+1)$ is at least $D/3$.
The tilted expectation of $A_{\max}-A$ is at most
$o(A_{\max})$. Since $A<D/8$ forces a deficit of at least
$5A_{\max}/8$, Markov's inequality proves (1a).
No independence between
the inputs was used. Consequently for some absolute $C_0$ and
all large $t$ the tilted probability is at least $1/2$ whenever
$C_0\sqrt t\le D\le t^{3/5}$, since otherwise we could take
a violating sequence with $D/\sqrt t\to\infty$.
If $L$ is the likelihood ratio of the biased to the fair law on the first $t$ anchor bits, then
$\mathbb E_{\rm fair} L^2=(1+\lambda^2)^t\le\exp(K^2D^2/t)$.
Cauchy–Schwarz now proves (1).

The finite checks in [check_gauge.py](check_gauge.py) include
the matched-bit valuation rule, reversal of the orientation at
a tie and the explicit fusion procedure. The tail bounds and
the limiting arguments are written mathematics.

[pair]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[mixed]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
