# Marked holds and displacements supported on fixed primes

**Proposed consequence of [Holds](HOLDS.md) and
[Clearing](CLEARING.md).** Let $S$ be a fixed finite set of primes
containing $2$ and $3$. For a nonzero integer $D$ put
$$
     a=v_2(D),\qquad
     L_{\rm out}=\log_2\left(|D|\prod_{p\in S}p^{-v_p(D)}\right).
$$
Use the same shortcut, $X\in\mathbb Z_2$ and clocks $b_t,l_t$ as
in Holds. A marked interval has distinct states and the same
parities throughout, with counts equal at entry.

## 1. The support bound

Fix $C\ge1$, $0<\eta<1$ and $k\ge1$. Outside at most
$\exp(O_{C,\eta,S}(k))$ dyadic bins of lengths $n$, for **every**
$X$ and all $D$ with $\log_2 |D|\le Cn$, each list of at most $k$
disjoint marked intervals $[s_i,e_i)$ in $[a,n)$ satisfies
$$
 \boxed{\qquad
      \sum_i(e_i-s_i)\le L_{\rm out}
                  +\sum_i(b_{s_i}-l_{s_i})+\eta n .
 \qquad}                                                         \tag{1}
$$
The initial $a$ shared steps cost nothing in this inequality. They
are followed by a departure at date $a$.

To prove (1), take a violation, combine subintervals of the same
hold and discard those of length $\le\eta n/(2k)$ as in Holds §2.
The remaining list still violates the inequality with $\eta/2$.
Take the rational row of that proof and augment it by a first entry:
$$
       w_0=D,\qquad
       w_i=2^{s_i}3^{-q_i}\big(T^{s_i}(X+D)-T^{s_i}X\big)
                      \qquad(1\le i\le r\le k)
$$
where $q_i$ is the common count. The binary order of entry zero is
$a$. The other orders are actual hold ends, with all consecutive
gaps now greater than $\eta n/(2k)$, including the first gap.

Use coordinate forms at each prime in $S$, and use $w_0$ and the
successive differences $w_i-w_{i-1}$ at infinity. In the base-two
log bounds the total contribution from coordinate zero is exactly
$$
                  \log_2|D|-\sum_{p\in S}v_p(D)\log_2 p
                               =L_{\rm out}.
$$
For $i\ge1$ the bounds at $2$ and $3$ are $-e_i$ and
$q_i\log_2 3$. At all other primes in $S$ use zero. At infinity
the bound on **every** successive difference, including $w_1-D$,
is $b_{s_i}+\log_2(4n+4)$ by the normalized affine offsets.
Thus the sum of all log bounds is at most
$$
       L_{\rm out}-\sum_i(e_i-s_i)
          +\sum_i(b_{s_i}-l_{s_i})+k\log_2(4n+4)<-\eta n/4
$$
when $n\ge C'_\eta k^3$.

All denominators divide $3^n$, and the log heights and magnitudes
of the binary orders are $O_C(n)$ by the upper bound on $D$.
Each extra list of local log bounds consists of one term of size
$O_C(n)$ followed by zeros. Thus the total variation estimates
of Holds §3 are unchanged up to constants depending on $S,C$.
At infinity switch to the corresponding coordinate form when
the bound reaches the local norm as there. The forms still have
determinant and coefficient height one. For dimension $r+1$ round
the normalized logs with mesh $\eta n/(8(|S|+1)(r+1))$, so total
loss is at most $\eta n/8$. The same
[Evertse–Ferretti argument](HOLDS.md) gives
$\exp(O_{C,\eta,S}(k))$ subspaces and exceptional bins, using the
binary gaps for the determinant in exactly the same way. This
proves (1).

## 2. Consequences for the random pair

Put $L=\log_2|D|$, $\lambda=1-(\log_2 3)/2$ and $N=L/\lambda$.
For Haar $X$, as $|D|\to\infty$, any fixed number of intervals of
inactivity after $a$ and before $\lfloor N\rfloor$ have total
length at most
$$
                       L_{\rm out}+o_{\Pr}(N).                  \tag{2}
$$
Here inactivity means tied counts and equal parities, and the
intervals are disjoint. This follows from (1) by the same binomial
clock and first-merger estimates as in Holds §1. In particular if
$D$ is supported on $S$, the longest such interval is $o_{\Pr}(N)$.
For instance, among displacements $2^a3^b5^c$ the only interval
that can be macroscopic with nonvanishing probability on this
scale is the initial hold or a portion of it.

The same conclusion (2) applies at displacement $D+E$ with integer
$E$ satisfying $\log(2+|E|)=o(L)$, retaining $a,L_{\rm out},N$
from $D$. Indeed the arms from $X+D$ and $X+D+E$ agree in counts
and values by a date $o_{\Pr}(N)$ by [Clearing (1)](CLEARING.md)
and translation invariance of Haar measure. Trimming off that
initial segment makes the two comparisons identical.

This restriction on large holds allows many smaller ones. A bound
uniform in a growing number of intervals at **all** large lengths
would require more than the exceptional-bin argument above.
