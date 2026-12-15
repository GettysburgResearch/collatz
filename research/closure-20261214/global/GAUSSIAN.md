# Subgaussian estimates through the contraction time of any interval

**Proposed written result conditional on the strict record estimates
below.** Take a uniform x among $2^L$ consecutive positive integers
at an arbitrary location. Here $L\ge1$ is integral. Use the shortcut
$T(2v)=v$, $T(2v+1)=3v+2$, and write $e_i=T^i x\bmod 2$,
$Q_j=\sum_{0\le i<j}e_i$. Put
$$
  \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad N=\lfloor L/\mu\rfloor.
$$
For every fixed binary pattern w of length $d\ge1$,
$$
 \Pr\left\{\max_{0\le j\le N}
  \left|\sum_{0\le i<j}
    ({\bf1}_{(e_i,\ldots,e_{i+d-1})=w}-2^{-d})\right|>H\right\}
            \le C_d\exp(-c_d H^2/L).                              \tag{1}
$$
The constants are independent of the translation and $H\ge0$.
In particular this bounds $\max_{j\le N}|Q_j-j/2|$.
The time $N$ uses the logarithm of the **length** of the interval.
The location can far exceed any function of L.

Compare [PR 237, ARBITRARY §2][A] for typicality at first order
and on large subsets, [PR 230, JOINT][J] for joint convergence
in distribution, and [PR 237, TUBES][T] for exponential rates at
prescribed profiles. Our quantitative input is the mass bound
on strict record cells from [PR 231, TERNARY_TRACE][R].
[INFORMATION](INFORMATION.md) uses its additional trit continuity
to study the distribution of the entire delayed word, including
after N.

## 1. Returning to fair bits at a record

Let
$$
  D_i=22i-35Q_i,\qquad h(i,k)=i-\gamma k .
$$
Call date s strict if $D_s>D_i$ for $0\le i<s$, including $s=0$.
For each s and k, all strict arrivals at any positive integer y have
$$
   y=2^{-h(s,k)}x+\beta,\qquad 0\le\beta\le C_0 .
$$
The bound is geometric since all nonempty suffixes have odd
proportion below $22/35<1/\gamma$. We use
$$
  \#\{x\ge1:T^s x=y,\ Q_s=k,\ s\ {\rm strict}\}
       \le 2^{h(s,k)}u(s,k),\qquad
             \sup_s\sum_k u(s,k)<\infty.                        \tag{2}
$$
For completeness use the trit cylinder masses
$U_y(s,k)$ of [TERNARY_TRACE §1][R], evaluated on the constant
one. Each legal strict word weighs $2^{-h(s,k)}$, and every
such word inverts uniquely at a positive representative.
The signed error $J_y(s,k)$ of (3) there gives
$$
   U_y=K*J_y,\qquad K(i,k)=2^{-i}\binom ik
$$
in the two clocks, zero outside the natural ranges. The bound
$\sup_y\sum_{i,k}(1+i)^4|J_y(i,k)|<\infty$ implies
$\sum_{i,k}\sup_y|J_y(i,k)|<\infty$ since there are at most
$i+1$ entries at date i. Convolution and $\sum_k K(i,k)=1$
now give (2) for $u(s,k)=\sup_y U_y(s,k)$.

Let $E$ be any event on m bits. Write $P_0(E)$ for its fair
probability. Uniformly in s and m,
$$
 \Pr\{s\ {\rm strict},\ L-h(s,Q_s)\ge m,\
                   E\text{ on bits starting at }s\}
                        \le C P_0(E).                            \tag{3}
$$
Indeed at each eligible k, y lies in an interval of length at
most $2^{L-h(s,k)}+C_0$. Its next m bits are periodic in y
with period $2^m$, with each word occurring once per period by
the parity bijection. Covering with full periods and applying
(2), the contribution after division by $2^L$ is at most
$C u(s,k)P_0(E)$.

Here is a useful version at deterministic j. Set $r=L-\mu j$.
If $r\ge8$ and $m\le r/2$, then
$$
 \Pr\left\{\max_{i\le j}|Q_i-i/2|\le r/(4\gamma),\
             E\text{ on bits starting at }j\right\}
                     \le C P_0(E)+C e^{-c r}.                     \tag{4}
$$
Choose the **last** strict date s at or before j and put $l=j-s$.
On the event in (4),
$$
            L-h(s,Q_s)\ \ge\ 3r/4+\mu l .
$$
All prefixes of the l intervening bits have score D at most
zero. Under the fair law this costs at most $C e^{-cl}$,
by the binomial upper tail at $22/35$. For $l\le r/4$
apply (3) to these l bits followed by E. Independence in the
fair law gives the product $C e^{-cl}P_0(E)$. For $l>r/4$
use (3) only on the first $\lfloor\mu l\rfloor$ intervening
bits. This gives $C e^{-c' l}$. Sum over l to prove (4).

## 2. Controlling the whole time interval

It suffices first to get a threshold $C'_d H$ instead of H, for
$\sqrt L\le H\le L$. Smaller H are trivial, and larger ones are
also covered after enlarging constants since $N\le L/\mu$.
Choose a fixed large $A\ge 8\gamma+16$. Start at date $j=0$.
While $r=L-\mu j>AH$ use the next $m=\lfloor r/2\rfloor$
bits as one block and advance j by m. Successive values of r
decrease by at least a fixed fraction. Choose a sufficiently
small absolute $\delta>0$ so that the block thresholds
$$
                   H_r=\delta H (r/L)^{1/4}
$$
have sum at most H.

In each block impose the bounds $H_r$ on the maximum absolute
partial sums of centered bits and of centered occurrences of w
contained wholly in the block. Under independent fair bits the
failure probability is at most
$$
                     C_d \exp(-c_d H_r^2/r).
$$
For the second test group the starting positions modulo d, use
independence within each class and split the threshold among
the d classes. The first test and each class use the usual
maximal Hoeffding bound, obtained by stopping the exponential
supermartingale at the first violation in either direction.

Before the first failing block the hypothesis on the past
in (4) holds because $H<r/A$. Thus by (4) the sum of failure
probabilities is at most
$$
       C_d\sum_{r}\left[
         \exp\!\left(-c'_d (H^2/L)(L/r)^{1/2}\right)
                     +e^{-c r}\right]
                 \ll_d e^{-c''_d H^2/L}.
$$
The first sum uses geometric growth of $(L/r)^{1/2}$ from one
and $H^2/L\ge1$. For the second use geometric growth of r
in reverse order from $AH\ge AH^2/L$. On success the maximum
error through N is at most $H+O_d(\log(2+L))+AH/\mu+O_d(1)$.
This includes patterns crossing block boundaries and the
untested remainder. It is $O_d(H)$, proving (1).

## 3. Cost of departure from the linear inverse-count bound

Read inverse gaps $(a_1,\ldots,a_n)$ from a trit target y.
Use total $t$, $S_j=\sum_{i\le j}a_i-\gamma j$, and
$B_j=\tfrac13\sum_{i=1}^j2^{-S_i}$ as in
[TILT](../coordinator/TILT.md). Fix $K>0$, require $B_n\le K$
and $B_n\equiv y\bmod 3^n$. Suppose $t/n$ is in a compact
subinterval of $(\gamma,2)$ and write
$$
   L_0=t-\gamma n,\qquad
   r_0=n-\frac{L_0}{2-\gamma}.
$$
For $J\ge1$, outside at most $C_K 2^{L_0-J}$ words,
$$
  \left| S_j-(2-\gamma)(j-r_0)\right|
       \le C_K \sqrt{nJ}
   \quad\text{for all }r_0+C_K\sqrt{nJ}\le j\le n.               \tag{5}
$$
The constants may depend on the compact interval. Thus whenever
the count reaches $2^{L_0-J}$, one may increase J by a bounded
constant on the right to get (5) on at least half that family.
If $J=o(n)$ the cut at the left end of (5) gives an inverse
prefix of length $r_0+O_K(\sqrt{nJ})$ and $|S_j|=O_K(\sqrt{nJ})$.
This also holds for a moving positive odd integer target y without
a real ceiling, replacing $K$ by $y$ and $\sqrt{nJ}$ by
$\sqrt{(n+\log_2 y)(J+\log_2(2y))}$, with absolute dependence
on the compact interval only and the same exceptional count
$C 2^{L_0-J}$.

Indeed choose an odd positive representative z of y greater
than K. Each word gives a different positive odd source
$x=2^{L_0}(z-B_n)$ in an interval of length $K2^{L_0}$.
The gaps read backwards are its first n forward valuations.
Enclose these sources in $2^L$ consecutive positive integers
with $L=L_0+\log_2 K+O(1)$ for large n. By (1), except for
$O_K(2^{L_0-J})$ words, the entire parity profile to $L/\mu$
is within $C\sqrt{LJ}$ of fair. For every
$h\le L_0/(2-\gamma)-C_K\sqrt{nJ}$ the first h forward gaps
are completed by that date and their total is
$2h+O_K(\sqrt{nJ})$. Indeed the $(h+1)$-st odd state occurs
at date $2h+O_K(\sqrt{nJ})$, by inverting the two linear
bounds on $Q_i$. Taking $j=n-h$ proves (5).
For a moving positive target take $z=y$ itself since
$B_n<y$ is automatic, and use $J+\log_2(2y)$ in (1)
with $L=L_0+\log_2 y+O(1)$. If the asserted range of dates
is empty the bound is vacuous.

These estimates control the part of the path up to contraction.
They do not bound the duration of an individual delayed trajectory.

[A]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/ARBITRARY.md
[J]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/TUBES.md
[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
