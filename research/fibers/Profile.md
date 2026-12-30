# The time profile of exact mergers within one grade

**Explore · PROPOSED, source-qualified.** Use the shortcut and
binary logs of [Coalescence](Coalescence.md), and its inputs
through Height. For the bound on the initial multiplicities
we also use the proposed [Pressure](Pressure.md) formula.

Take the **whole** first $m$ steps as the free interval.
Fix any integer $B\ge0$ and sample uniformly among ordinary $X$
in $[2^m B,2^m(B+1))$ having $Q_m=k$, with $k/m\to p\in(0,1)$.
Let $N=\binom mk$, $\gamma=\log_2 3$, $\nu=1-\gamma/2$.
For each integer $0\le t\le\gamma k/\nu$, put
$$
 A_t(X)=\#\{Y\text{ in the same box and grade}:
       (Q_{m+t}(Y),T^{m+t}Y)=(Q_{m+t}(X),T^{m+t}X)\}.
$$
These are ordinary forward mergers and persist at every later
date. They include $X$ itself.

## 1. Linear profile on one side of the entropy threshold

If $H_2(p)\ge\gamma p$, equivalently $p\le\tau=0.60908976\ldots$,
then
$$
 \boxed{\quad
       \log A_t(X)=\log N-\gamma k+\nu t+o(m).
 \quad}                                                         \tag{1}
$$
The error is simultaneous at all these dates in probability,
uniformly in the translation. For each fixed positive
accuracy times $m$, the exceptional proportion is exponentially
small in $m$. More generally at every $p$ we have
$$
 \max(0,\log N-\gamma k+\nu t)-o(m)\ \le\ \log A_t(X)\
 \le\ \min(\log N,(\log N-\gamma k)_++\nu t)+o(m) .             \tag{2}
$$
Thus at zero drift there is still room of about
$(1-H_2(\log_3 2))m$ bits between the bounds in the middle.
We identify the missing quantity in §3.

## 2. Proof of (2)

Write $Y=T^m X=3^kB+z_X$ with $0\le z_X<3^k$. Fix a small
$\delta>0$. Outside an exponentially small fraction we have
$$
             \log A_0(X)\le (\log N-\gamma k)_++\delta m.
$$
Indeed $A_0$ is exactly the full multiplicity in this box.
Its order-$b$ moment has binary log rate
$P_p(1+b)/\log_e 2-H_2(p)$ with $P_p$ in nats. The right
derivative at zero in $b$ is $(H_2(p)-\gamma p)_+$
by [Pressure §3](Pressure.md). Use a sufficiently small
fixed $b>0$ and Markov.

By [Height §3](../escape-obstruction/Height.md), again outside
an exponentially small fraction, the additional grade
$j=Q_{m+t}-k$ differs from $t/2$ by at most $\delta m$
throughout. For all these words at all these times,
$$
 T^{m+t}X=3^j2^{-t}Y+E_t,\qquad
 0\le E_t\le O(2^{2\gamma\delta m}),\qquad
 3^j2^{-t}=2^{-\nu t+O(\delta m)} .
$$
This is the suffix estimate of [Coalescence §2](Coalescence.md).
Consequently at each $t$, the number of observed pairs of
grade and endpoint on the good set is at most
$2^{\gamma k-\nu t+O(\delta m+\log m)}$ by the range of $z_X$.
Discard groups smaller than
$N2^{-(\gamma k-\nu t)-\epsilon m}$. Their total proportion
is exponentially small for small enough $\delta$, proving
the lower bound.

For the upper bound fix one observed pair. The possible $Y$
on the good set lie in an interval of length at most
$2^{\nu t+O(\delta m+1)}$. Each $Y$ contributes at most
$2^{(\log N-\gamma k)_++\delta m}$ good words by the initial
estimate. At each date discard all groups in which the bad
members outnumber the good ones. They contain at most twice
the total number of bad members. In every other group the
whole count is at most twice the good count. Sum the errors
over $O(m)$ dates and take $\delta$ small relative to the
desired accuracy. This proves (2), hence (1).

## 3. A high-bit formulation on the critical line

Put $D_t=\max(0,\lfloor m-\gamma k+\nu t\rfloor)$ and let
$C_t(X)$ be the number of inputs in this box and grade with
the same value of $\lfloor X/2^{D_t}\rfloor$ as $X$. If
$p\le\log_3 2$, then with the same error conventions,
$$
         \boxed{\quad \log A_t(X)=\log C_t(X)+o(m). \quad}       \tag{3}
$$
For larger biases this holds over the dates with
$\nu t\ge\gamma k-m$. In particular at zero drift this
reduces the **whole** profile to an ordinary leading-digit
count for parity-restricted inputs. That count within the
box is independent of $B$.

In fact the initial $m$ letters have every prefix grade
within $\delta m$ of its linear interpolation except on an
exponentially small fraction. Use independent bits of bias
$k/m$, Hoeffding and conditioning on the binomial mode.
Bounding the additive terms by suffix multipliers as before,
$$
      Y=3^k2^{-m}X+
          O\left(m\,2^{(\gamma k-m)_++O(\delta m)}\right).
$$
Use the good conditions on the additional segment in §2.
Then throughout the specified dates,
$$
     T^{m+t}X=3^{k+j}2^{-m-t}X+O(2^{O(\delta m)+o(m)}),
 \qquad 3^{k+j}2^{-m-t}=2^{-D_t+O(\delta m)+o(m)} .
$$

Thus on the good set each class of either partition meets
at most $2^{O(\delta m)+o(m)}$ classes of the other, allowing
the $O(m)$ grades in the forward direction. In a fixed class
of one partition, the good members whose opposite class has
total size at most $2^{-\epsilon m}$ times the size of this
class occupy a proportion at most
$2^{-\epsilon m+O(\delta m)+o(m)}$. This argument uses **full**
class sizes in both partitions. Sum and reverse the roles.
Together with the exceptional fraction and a union over
dates this proves (3).

For $k=\lceil m/\gamma\rceil$ we can condition on every
initial prefix through $m$ having nonnegative log multiplier
and count partners only in that restricted family. Both
(2) and (3) remain true with its own size $N$, since this
costs at most a factor $m$ by rotation and changes the log
size by $O(\log m)$. The proof above still bounds the
initial multiplicity by its unrestricted value. In this
example even the **unrestricted** initial multiplicity has
uniformly bounded moments of each order less than
$1.1234383446\ldots$ by [Threshold (2)](Threshold.md).
Indeed under the critical product law the probability of
this grade and survival is $\gg m^{-3/2}$ by Stirling and
rotation. For any prefix of length $j\le m/2$, bound the
chance of completing it to that event by
$O((j+1)m^{-3/2})$ via [Ballot (3)][ballot], since the final
centered height is bounded by one. For $j>m/2$ the trivial
bound on the density ratio is $O(j^{3/2})$.
At the last date of the profile the surviving partners
through date $m$ already number $2^{mH_2(1/\gamma)+o(m)}$
with high probability. This conclusion about two very
different multiplicities uses the same sampled integers.

[ballot]: https://github.com/GettysburgResearch/collatz/blob/9effe1e0aacad5297cbeed8cc3c8c730f4c9a31f/research/ordinary-descent-20261212/path/BALLOT.md

## 4. Finite example, empirical only

[The census](sample_profile.py) takes $B=0$ and enumerates
all $108950$ inputs with $m=24$, $k=16$ and multiplier
survival through 24. Classes count **only** these inputs and
use both the grade and the state at the displayed date.
The median is the lower median over inputs, so a class of
size $s$ occurs $s$ times.

| Shortcut date | Classes | Singleton inputs | Median class size | Largest |
| ---: | ---: | ---: | ---: | ---: |
| 24 | 108950 | 108950 | 1 | 1 |
| 54 | 95747 | 86647 | 1 | 12 |
| 85 | 41667 | 32057 | 7 | 1702 |
| 115 | 16579 | 12072 | 243 | 4114 |
| 146 | 6441 | 4500 | 2844 | 4121 |

The census generates residues from parity words. A separate
forward scan of $1\le X<2^{24}$ reproduced all five rows.
The remaining 4500 singletons at the final date illustrate
why the estimate does not give a partner for every input.
Initial uniqueness in this example makes no universal claim.
